import 'package:calculator/utils/app_colors.dart';
import 'package:day_night_themed_switch/day_night_themed_switch.dart';
import 'package:flutter/material.dart';

final lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.white,
    colorScheme: ColorScheme.light(
      primary: AppColors.blue,
      secondary: AppColors.greyWhite,
      tertiary: AppColors.black,
    ),
    brightness: Brightness.light);

final darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.black,
    colorScheme: ColorScheme.dark(
      secondary: AppColors.black,
      primary: AppColors.yellow,
      tertiary: AppColors.white,
    ),
    brightness: Brightness.dark);

class ThemeProvider extends ChangeNotifier {
  ThemeData _currentTheme = lightTheme;
  ThemeData get currentTheme => _currentTheme;
  void toggleTheme() {
    _currentTheme = _currentTheme == lightTheme ? darkTheme : lightTheme;
    notifyListeners();
  }
}
