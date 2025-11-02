import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

SnackBarThemeData get snackBarThemeLight => SnackBarThemeData(
  backgroundColor: AppColors.lightColorScheme.inverseSurface,
  contentTextStyle: TextStyle(
    color: AppColors.lightColorScheme.onInverseSurface,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  ),
  actionTextColor: AppColors.lightColorScheme.inversePrimary,
  disabledActionTextColor: AppColors.lightColorScheme.onInverseSurface.withOpacity(0.5),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusSmall)),
  behavior: SnackBarBehavior.floating,
  elevation: 6.0,
  width: double.infinity,
  insetPadding: const EdgeInsets.symmetric(
    horizontal: AppDimensions.paddingMedium,
    vertical: AppDimensions.paddingSmall,
  ),
);

SnackBarThemeData get snackBarThemeDark => SnackBarThemeData(
  backgroundColor: AppColors.darkColorScheme.inverseSurface,
  contentTextStyle: TextStyle(
    color: AppColors.darkColorScheme.onInverseSurface,
    fontSize: 14,
    fontWeight: FontWeight.w400,
  ),
  actionTextColor: AppColors.darkColorScheme.inversePrimary,
  disabledActionTextColor: AppColors.darkColorScheme.onInverseSurface.withOpacity(0.5),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusSmall)),
  behavior: SnackBarBehavior.floating,
  elevation: 6.0,
  width: double.infinity,
  insetPadding: const EdgeInsets.symmetric(
    horizontal: AppDimensions.paddingMedium,
    vertical: AppDimensions.paddingSmall,
  ),
);
