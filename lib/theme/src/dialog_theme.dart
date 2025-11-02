import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

DialogTheme get dialogThemeLight => DialogTheme(
  backgroundColor: AppColors.lightColorScheme.surface,
  elevation: 6.0,
  shadowColor: AppColors.lightColorScheme.shadow,
  surfaceTintColor: AppColors.lightColorScheme.surfaceTint,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusLarge)),
  titleTextStyle: TextStyle(
    color: AppColors.lightColorScheme.onSurface,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  ),
  contentTextStyle: TextStyle(color: AppColors.lightColorScheme.onSurface, fontSize: 16),
  actionsPadding: const EdgeInsets.all(AppDimensions.paddingLarge),
);

DialogTheme get dialogThemeDark => DialogTheme(
  backgroundColor: AppColors.darkColorScheme.surface,
  elevation: 6.0,
  shadowColor: AppColors.darkColorScheme.shadow,
  surfaceTintColor: AppColors.darkColorScheme.surfaceTint,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusLarge)),
  titleTextStyle: TextStyle(
    color: AppColors.darkColorScheme.onSurface,
    fontSize: 20,
    fontWeight: FontWeight.w600,
  ),
  contentTextStyle: TextStyle(color: AppColors.darkColorScheme.onSurface, fontSize: 16),
  actionsPadding: const EdgeInsets.all(AppDimensions.paddingLarge),
);
