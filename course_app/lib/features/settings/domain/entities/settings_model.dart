import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {

  final SharedPreferences _prefs;
  bool _darkMode = false;

  Future<void> setDarkMode(bool value) async {
    _darkMode = value;
    await _prefs.setBool("dark", value);
    notifyListeners();
  }

}
