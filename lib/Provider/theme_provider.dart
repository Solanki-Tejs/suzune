import 'package:flutter/material.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  static const _themeModeKey = 'themeMode';
  static const _schemeKey = 'colorScheme';

  ThemeMode _themeMode = ThemeMode.system;
  FlexScheme _scheme = FlexScheme.mandyRed;

  ThemeMode get themeMode => _themeMode;
  FlexScheme get scheme => _scheme;

  ThemeProvider() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    final themeIndex = prefs.getInt(_themeModeKey);
    final schemeIndex = prefs.getInt(_schemeKey);
    ;

    if (themeIndex != null) {
      _themeMode = ThemeMode.values[themeIndex];
    }
    if (schemeIndex != null) {
      _scheme = FlexScheme.values[schemeIndex];
    }

    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeModeKey, mode.index);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    await setThemeMode(
      _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light,
    );
  }

  Future<void> setScheme(FlexScheme scheme) async {
    _scheme = scheme;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_schemeKey, scheme.index);
    notifyListeners();
  }
}
