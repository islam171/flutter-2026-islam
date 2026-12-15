import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsModel extends ChangeNotifier {
  SettingsModel(this._prefs, {required bool initialDarkMode})
    : _darkMode = initialDarkMode;

  final SharedPreferences _prefs;
  bool _darkMode = false;

  bool get darkMode => _darkMode;

  static SettingsModel fromPrefs(SharedPreferences prefs) {
    return SettingsModel(
      prefs,
      initialDarkMode: prefs.getBool("dark") ?? false,
    );
  }

  Future<void> setDarkMode(bool value) async {
    _darkMode = value;
    notifyListeners();
    await _prefs.setBool("dark", value);
  }
}
