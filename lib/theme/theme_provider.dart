import 'package:flutter/material.dart';
import 'dark_mode.dart';
import 'light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  //light mode
  ThemeData _themeData = lightMode;

  //get curent theme
  ThemeData get themeData => _themeData;

  //is current theme is dark mode
  bool get isDarkMode => _themeData == darkMode;

  //set the theme
  set themeData(ThemeData theme) {
    _themeData = theme;
    notifyListeners();
  }

  //toggle the theme
  void toggleTheme() {
    if (_themeData == lightMode) {
      _themeData = darkMode;
    } else {
      _themeData = lightMode;
    }
    notifyListeners();
  }
}
