import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsNotifier extends ChangeNotifier {
  SettingsNotifier(
    this._prefs, {
    required bool initialDarkMode,
    required String initialDefaultFilter,
    String? initialPhotoPath,
  })  : _darkMode = initialDarkMode,
        _defaultFilter = initialDefaultFilter,
        _photoPath = initialPhotoPath;

  static const _darkModeKey = 'settings_dark_mode';
  static const _filterKey = 'settings_default_filter';
  static const _photoKey = 'settings_photo_path';

  final SharedPreferences _prefs;
  bool _darkMode;
  String _defaultFilter;
  String? _photoPath;

  bool get darkMode => _darkMode;
  String get defaultFilter => _defaultFilter;
  String? get photoPath => _photoPath;

  static SettingsNotifier fromPrefs(SharedPreferences prefs) {
    return SettingsNotifier(
      prefs,
      initialDarkMode: prefs.getBool(_darkModeKey) ?? false,
      initialDefaultFilter: prefs.getString(_filterKey) ?? 'All',
      initialPhotoPath: prefs.getString(_photoKey),
    );
  }

  Future<void> setDarkMode(bool value) async {
    _darkMode = value;
    await _prefs.setBool(_darkModeKey, value);
    notifyListeners();
  }

  Future<void> setDefaultFilter(String value) async {
    _defaultFilter = value;
    await _prefs.setString(_filterKey, value);
    notifyListeners();
  }

  Future<void> setPhotoPath(String? path) async {
    _photoPath = path;
    if (path == null) {
      await _prefs.remove(_photoKey);
    } else {
      await _prefs.setString(_photoKey, path);
    }
    notifyListeners();
  }
}
