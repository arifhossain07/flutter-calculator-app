import 'package:calculator/utils/app_colors.dart';
import 'package:flutter/material.dart';

final lightTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.lightBg,
  colorScheme: const ColorScheme.light(
    primary: AppColors.lightBlue,
    secondary: AppColors.lightBtn,
    tertiary: AppColors.lightText,
    onSecondary: Colors.black54,
  ),
  brightness: Brightness.light,
  useMaterial3: true,
);

final darkTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.darkBg,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.darkBlue,
    secondary: AppColors.darkBtn,
    tertiary: AppColors.darkText,
    onSecondary: Colors.white54,
  ),
  brightness: Brightness.dark,
  useMaterial3: true,
);

class ThemeProvider extends ChangeNotifier {
  ThemeData _currentTheme = lightTheme;
  ThemeData get currentTheme => _currentTheme;
  
  void toggleTheme() {
    _currentTheme = _currentTheme == lightTheme ? darkTheme : lightTheme;
    notifyListeners();
  }
}
