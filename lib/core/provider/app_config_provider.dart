import 'package:flutter/material.dart';

class AppConfigProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  String locale = "en";

  bool get isDark => themeMode == ThemeMode.dark;

  bool get isEnglish => locale == "en";

  void changeTheme(ThemeMode theme) {
    themeMode = theme;
    notifyListeners();
  }

  void changeLanguage(String lang) {
    locale = lang;
    notifyListeners();
  }
}
