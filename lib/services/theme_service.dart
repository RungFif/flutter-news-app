import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _key = 'isDarkMode';
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static ThemeMode get themeMode {
    final isDark = _prefs.getBool(_key) ?? false;
    return isDark ? ThemeMode.dark : ThemeMode.light;
  }

  static bool get isDarkMode => _prefs.getBool(_key) ?? false;

  static Future<bool> toggleTheme() async {
    final newValue = !isDarkMode;
    await _prefs.setBool(_key, newValue);
    return newValue;
  }
}
