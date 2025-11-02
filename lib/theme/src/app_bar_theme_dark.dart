import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

AppBarTheme get appBarThemeDark => AppBarTheme(
  backgroundColor: AppColors.darkColorScheme.surface,
  elevation: 0,
  centerTitle: true,
  titleTextStyle: TextStyle(
    color: AppColors.darkColorScheme.onSurface,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
  iconTheme: IconThemeData(color: AppColors.darkColorScheme.onSurface),
  surfaceTintColor: Colors.transparent,
  shadowColor: Colors.transparent,
);
