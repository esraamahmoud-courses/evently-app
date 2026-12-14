import 'package:flutter/material.dart';

abstract class AppColors {
  Color get primary;

  Color get onPrimary;

  Color get secondary;

  Color get onSecondary;

  Color get error;

  Color get onError;

  Color get surface;

  Color get onSurface;

  Brightness get brightness;

  Color get stroke;

  Color get inputs;

  Color get disable;
}

class LightColors extends AppColors {
  @override
  Color get primary => Color(0xFF0E3A99); //Main color
  @override
  Color get onPrimary => Color(0xFFFFFFFF);

  @override
  Color get secondary => Color(0xFF686868); //Sec text

  @override
  Color get onSecondary => Color(0xFFFFFFFF);

  @override
  Color get error => Color(0xFFFF3232); //Red

  @override
  Color get onError => Color(0xFFFFFFFF);

  @override
  Color get surface => Color(0xFFF4F7FF); //Background

  @override
  Color get onSurface => Color(0xFF1C1C1C); //Main text

  @override
  Brightness get brightness => Brightness.light;

  @override
  Color get stroke => Color(0xFFF0F0F0);

  @override
  Color get inputs => Color(0xFFFFFFFF);

  @override
  Color get disable => Color(0xFFB9B9B9);
}

class DarkColors extends AppColors {
  @override
  Color get primary => Color(0xFF457AED);

  @override
  Color get onPrimary => Color(0xFFFFFFFF);

  @override
  Color get secondary => Color(0xFFD6D6D6);

  @override
  Color get onSecondary => Color(0xFFFFFFFF);

  @override
  Color get error => Color(0xFFFF3232);

  @override
  Color get onError => Color(0xFFFFFFFF);

  @override
  Color get surface => Color(0xFF000F30);

  @override
  Color get onSurface => Color(0xFFFFFFFF);

  @override
  Brightness get brightness => Brightness.dark;

  @override
  Color get stroke => Color(0xFF002D8F);

  @override
  Color get inputs => Color(0xFF001440);

  @override
  Color get disable => Color(0xFFB9B9B9);
}
