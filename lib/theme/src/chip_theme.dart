import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

ChipThemeData get chipThemeLight => ChipThemeData(
  backgroundColor: AppColors.lightColorScheme.surfaceVariant,
  disabledColor: AppColors.lightColorScheme.surfaceVariant.withOpacity(0.5),
  selectedColor: AppColors.lightColorScheme.secondaryContainer,
  secondarySelectedColor: AppColors.lightColorScheme.secondaryContainer,
  padding: const EdgeInsets.symmetric(
    horizontal: AppDimensions.paddingSmall,
    vertical: AppDimensions.paddingXSmall,
  ),
  labelStyle: TextStyle(
    color: AppColors.lightColorScheme.onSurfaceVariant,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  ),
  secondaryLabelStyle: TextStyle(
    color: AppColors.lightColorScheme.onSecondaryContainer,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  ),
  brightness: Brightness.light,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusLarge)),
  side: BorderSide(color: AppColors.lightColorScheme.outline, width: 1.0),
);

ChipThemeData get chipThemeDark => ChipThemeData(
  backgroundColor: AppColors.darkColorScheme.surfaceVariant,
  disabledColor: AppColors.darkColorScheme.surfaceVariant.withOpacity(0.5),
  selectedColor: AppColors.darkColorScheme.secondaryContainer,
  secondarySelectedColor: AppColors.darkColorScheme.secondaryContainer,
  padding: const EdgeInsets.symmetric(
    horizontal: AppDimensions.paddingSmall,
    vertical: AppDimensions.paddingXSmall,
  ),
  labelStyle: TextStyle(
    color: AppColors.darkColorScheme.onSurfaceVariant,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  ),
  secondaryLabelStyle: TextStyle(
    color: AppColors.darkColorScheme.onSecondaryContainer,
    fontSize: 14,
    fontWeight: FontWeight.w500,
  ),
  brightness: Brightness.dark,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusLarge)),
  side: BorderSide(color: AppColors.darkColorScheme.outline, width: 1.0),
);
