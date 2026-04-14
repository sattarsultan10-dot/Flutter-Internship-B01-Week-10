import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _thememode;
  ThemeProvider(this._thememode);
  ThemeMode get themeMode => _thememode;
  void toggletheme() async {
    _thememode = _thememode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    final prefs = await SharedPreferences.getInstance();
    if (_thememode == ThemeMode.light) {
      await prefs.setString('theme', "light");
    } else {
      await prefs.setString('theme', 'dark');
    }
    notifyListeners();
  }

  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    String? savedtheme = prefs.getString("theme");
    if (savedtheme == 'light') {
      _thememode = ThemeMode.light;
    } else if (savedtheme == 'dark') {
      _thememode = ThemeMode.dark;
    }
    notifyListeners();
  }
}
