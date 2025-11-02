import 'package:flutter/material.dart';

class AppColors {
  static const primary = 0xFF6200EE;
  static const primaryVariant = 0xFF3700B3;
  static const secondary = 0xFF03DAC6;
  static const secondaryVariant = 0xFF018786;
  static const background = 0xFFFFFFFF;
  static const surface = 0xFFFFFFFF;
  static const error = 0xFFB00020;
  static const onPrimary = 0xFFFFFFFF;
  static const onSecondary = 0xFF000000;
  static const onBackground = 0xFF000000;
  static const onSurface = 0xFF000000;
  static const onError = 0xFFFFFFFF;

  static ColorScheme lightColorScheme = const ColorScheme(
    primary: Color(primary),
    primaryContainer: Color(primaryVariant),
    secondary: Color(secondary),
    secondaryContainer: Color(secondaryVariant),
    surface: Color(surface),
    error: Color(error),
    onPrimary: Color(onPrimary),
    onSecondary: Color(onSecondary),
    onSurface: Color(onSurface),
    onError: Color(onError),
    brightness: Brightness.light,
  );

  static ColorScheme darkColorScheme = const ColorScheme(
    primary: Color(primary),
    primaryContainer: Color(primaryVariant),
    secondary: Color(secondary),
    secondaryContainer: Color(secondaryVariant),
    surface: Color(0xFF121212),
    error: Color(error),
    onPrimary: Color(onPrimary),
    onSecondary: Color(onSecondary),
    onSurface: Color(onSurface),
    onError: Color(onError),
    brightness: Brightness.dark,
  );
}
