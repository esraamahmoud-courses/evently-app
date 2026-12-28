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
        color: appColors.secondary,
        fontWeight: .bold,
      ),

      labelLarge: TextStyle(fontSize: 22, color: appColors.secondary),
      labelMedium: TextStyle(fontSize: 20, color: appColors.secondary),
      labelSmall: TextStyle(fontSize: 18, color: appColors.secondary),

      bodyLarge: TextStyle(fontSize: 16, color: appColors.secondary),
      bodyMedium: TextStyle(fontSize: 14, color: appColors.secondary),
      bodySmall: TextStyle(fontSize: 12, color: appColors.secondary),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: appColors.primary,
        foregroundColor: appColors.onPrimary,
        textStyle: TextStyle(fontWeight: .w500, fontSize: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.all(16),
        minimumSize: Size(double.infinity, 56),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: appColors.primary,
        textStyle: TextStyle(fontWeight: .w400, fontSize: 14),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: appColors.inputs,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.stroke, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.stroke, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.stroke, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: appColors.error, width: 1),
      ),
      prefixIconColor: appColors.disable,
      suffixIconColor: appColors.disable,
      hintStyle: TextStyle(color: appColors.secondary, fontSize: 16),
    ),

    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: appColors.primary),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: appColors.primary,
      foregroundColor: appColors.onPrimary,
      shape: CircleBorder(),
      // elevation: 0,
    ),

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: appColors.surface,
      selectedItemColor: appColors.primary,
      unselectedItemColor: appColors.disable,
      type: BottomNavigationBarType.fixed,
    ),
  );
}
