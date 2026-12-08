import 'dart:async';
import 'dart:io';

import 'package:course_app/features/auth_settings/about_screen.dart';
import 'package:course_app/features/auth_settings/auth_notifier.dart';
import 'package:course_app/features/auth_settings/settings_notifier.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _pickProfilePhoto(BuildContext context) async {
    final status = await Permission.camera.request();
    if (!context.mounted) return;

    if (status.isPermanentlyDenied) {
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Camera permission required'),
          content: const Text(
            'Enable camera access in system settings to take a profile photo.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                unawaited(openAppSettings());
              },
              child: const Text('Open Settings'),
            ),
          ],
        ),
      );
      return;
    }

    if (!status.isGranted) return;

    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked == null || !context.mounted) return;

    final docsDir = await getApplicationDocumentsDirectory();
    final savedFile = await File(picked.path).copy(
      '${docsDir.path}/profile_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
    if (!context.mounted) return;
    await context.read<SettingsNotifier>().setPhotoPath(savedFile.path);
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsNotifier>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: settings.photoPath != null
                      ? FileImage(File(settings.photoPath!))
                      : null,
                  child: settings.photoPath == null
                      ? const Icon(Icons.person, size: 40)
                      : null,
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () => unawaited(_pickProfilePhoto(context)),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Update Profile Photo'),
                ),
              ],
            ),
          ),
          const Divider(height: 32),
          SwitchListTile(
            title: const Text('Dark Mode'),
            value: settings.darkMode,
            onChanged: (v) =>
                unawaited(context.read<SettingsNotifier>().setDarkMode(v)),
          ),
          ListTile(
            title: const Text('About App'),
            trailing: const Icon(Icons.info_outline),
            onTap: () => Navigator.of(context).pushNamed(AboutScreen.routeName),
          ),
          const SizedBox(height: 24),
          FilledButton.tonalIcon(
            onPressed: () =>
                unawaited(context.read<AuthNotifier>().signOut()),
            icon: const Icon(Icons.logout),
            label: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
