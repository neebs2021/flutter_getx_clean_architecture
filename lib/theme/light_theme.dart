import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

import 'src/index.dart';

ThemeData get lightTheme => ThemeData(
  colorScheme: AppColors.lightColorScheme,
  useMaterial3: true,
  appBarTheme: appBarThemeLight,
  elevatedButtonTheme: elevatedButtonThemeLight,
  textButtonTheme: textButtonThemeLight,
  outlinedButtonTheme: outlinedButtonThemeLight,
  filledButtonTheme: filledButtonThemeLight,
  textTheme: textThemeLight,
  inputDecorationTheme: inputDecorationThemeLight,
  chipTheme: chipThemeLight,
  snackBarTheme: snackBarThemeLight,
  bottomSheetTheme: bottomSheetThemeLight,
);
