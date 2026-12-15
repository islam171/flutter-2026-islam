import 'package:course_app/features/auth/domain/entities/user_model.dart';
import 'package:course_app/features/settings/domain/entities/settings_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    bool light = false;
    final settings = context.watch<SettingsModel>();
    final user = context.watch<UserModel>().user;

    return Scaffold(
      appBar: AppBar(title: Text("Settings")),
      body: Column(
        children: [
          ListTile(
            leading: user != null
                ? Image.network(user.imageUrl)
                : Icon(Icons.eighteen_mp),
            title: Text(user != null ? user.username : ""),
            subtitle: Text(user != null ? user.email : ""),
            trailing: Icon(Icons.edit),
          ),
          ListTile(
            leading: Icon(Icons.format_paint),
            title: Text("Mode"),
            trailing: Switch(
              value: settings.darkMode,
              onChanged: (v) => context.read<SettingsModel>().setDarkMode(v)
            ),
          ),
        ],
      ),
    );
  }
}
