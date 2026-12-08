import 'package:course_app/core/env.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  static const String routeName = '/about';

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  late final Future<PackageInfo> _infoFuture = PackageInfo.fromPlatform();

  @override
  Widget build(BuildContext context) {
    const mode = kReleaseMode
        ? 'release'
        : (kProfileMode ? 'profile' : 'debug');
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: FutureBuilder<PackageInfo>(
        future: _infoFuture,
        builder: (context, snapshot) {
          final version = snapshot.hasData
              ? '${snapshot.data!.version} (${snapshot.data!.buildNumber})'
              : '1.0.1 (2)';
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ListTile(title: const Text('Version'), subtitle: Text(version)),
              const ListTile(title: Text('Build Mode'), subtitle: Text(mode)),
              const ListTile(
                title: Text('Environment'),
                subtitle: Text(Env.name),
              ),
              const ListTile(
                title: Text('Catalogue Host'),
                subtitle: Text(Env.catalogueHost),
              ),
              const ListTile(
                title: Text('Collection Host'),
                subtitle: Text(Env.collectionHost),
              ),
              ListTile(
                title: const Text('Open Source Licences'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showLicensePage(context: context),
              ),
            ],
          );
        },
      ),
    );
  }
}
