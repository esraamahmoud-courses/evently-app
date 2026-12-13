import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppColors appColors;

  AppTheme(this.appColors);

  ThemeData get theme => ThemeData(
    colorScheme: ColorScheme(
      brightness: appColors.brightness,
      primary: appColors.primary,
      onPrimary: appColors.onPrimary,
      secondary: appColors.secondary,
      onSecondary: appColors.onSecondary,
      error: appColors.error,
      onError: appColors.onError,
      surface: appColors.surface,
      onSurface: appColors.onSurface,
    ),

    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        color: appColors.secondary,
        fontWeight: .bold,
      ),
      titleMedium: TextStyle(
        fontSize: 22,
        color: appColors.secondary,
        fontWeight: .bold,
      ),
      titleSmall: TextStyle(
        fontSize: 20,
        color: appColors.onSurface,
        fontWeight: .bold,
      ),

      labelLarge: TextStyle(fontSize: 22, color: appColors.secondary),
      labelMedium: TextStyle(fontSize: 20, color: appColors.secondary),
      labelSmall: TextStyle(fontSize: 18, color: appColors.primary),

      bodyLarge: TextStyle(fontSize: 16, color: appColors.secondary),
      bodyMedium: TextStyle(fontSize: 14, color: appColors.secondary),
      bodySmall: TextStyle(fontSize: 12, color: appColors.secondary),
    ),
  );
}
