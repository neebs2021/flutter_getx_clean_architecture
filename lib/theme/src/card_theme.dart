import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

CardTheme get cardThemeLight => CardTheme(
  color: AppColors.lightColorScheme.surface,
  shadowColor: AppColors.lightColorScheme.shadow,
  elevation: 1.0,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  margin: const EdgeInsets.all(AppDimensions.paddingSmall),
  clipBehavior: Clip.antiAlias,
);

CardTheme get cardThemeDark => CardTheme(
  color: AppColors.darkColorScheme.surface,
  shadowColor: AppColors.darkColorScheme.shadow,
  elevation: 1.0,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  margin: const EdgeInsets.all(AppDimensions.paddingSmall),
  clipBehavior: Clip.antiAlias,
);
