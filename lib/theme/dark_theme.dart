import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

import 'src/index.dart';

ThemeData get darkTheme => ThemeData(
  colorScheme: AppColors.darkColorScheme,
  useMaterial3: true,
  appBarTheme: appBarThemeDark,
  elevatedButtonTheme: elevatedButtonThemeDark,
  textButtonTheme: textButtonThemeDark,
  outlinedButtonTheme: outlinedButtonThemeDark,
  filledButtonTheme: filledButtonThemeDark,
  textTheme: textThemeDark,
  inputDecorationTheme: inputDecorationThemeDark,
  chipTheme: chipThemeDark,
  snackBarTheme: snackBarThemeDark,
  bottomSheetTheme: bottomSheetThemeDark,
);
