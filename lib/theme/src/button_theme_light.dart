import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

ElevatedButtonThemeData get elevatedButtonThemeLight => ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.lightColorScheme.primary,
    foregroundColor: AppColors.lightColorScheme.onPrimary,
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);

TextButtonThemeData get textButtonThemeLight => TextButtonThemeData(
  style: TextButton.styleFrom(
    foregroundColor: AppColors.lightColorScheme.primary,
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);

OutlinedButtonThemeData get outlinedButtonThemeLight => OutlinedButtonThemeData(
  style: OutlinedButton.styleFrom(
    foregroundColor: AppColors.lightColorScheme.primary,
    side: BorderSide(color: AppColors.lightColorScheme.primary, width: 2.0),
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);

FilledButtonThemeData get filledButtonThemeLight => FilledButtonThemeData(
  style: FilledButton.styleFrom(
    backgroundColor: AppColors.lightColorScheme.primary,
    foregroundColor: AppColors.lightColorScheme.onPrimary,
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);
