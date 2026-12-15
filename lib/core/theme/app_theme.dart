import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.authBg,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.lime,
      secondary: AppColors.green,
      surface: AppColors.darkBg,
    ),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.tileFill,
      contentTextStyle: TextStyle(color: Colors.white),
    ),
  );
}
