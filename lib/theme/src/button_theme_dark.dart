import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

ElevatedButtonThemeData get elevatedButtonThemeDark => ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.darkColorScheme.primary,
    foregroundColor: AppColors.darkColorScheme.onPrimary,
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);

TextButtonThemeData get textButtonThemeDark => TextButtonThemeData(
  style: TextButton.styleFrom(
    foregroundColor: AppColors.darkColorScheme.primary,
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);

OutlinedButtonThemeData get outlinedButtonThemeDark => OutlinedButtonThemeData(
  style: OutlinedButton.styleFrom(
    foregroundColor: AppColors.darkColorScheme.primary,
    side: BorderSide(color: AppColors.darkColorScheme.primary, width: 2.0),
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);

FilledButtonThemeData get filledButtonThemeDark => FilledButtonThemeData(
  style: FilledButton.styleFrom(
    backgroundColor: AppColors.darkColorScheme.primary,
    foregroundColor: AppColors.darkColorScheme.onPrimary,
    padding: const EdgeInsets.symmetric(
      vertical: AppDimensions.paddingMedium,
      horizontal: AppDimensions.paddingLarge,
    ),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
    textStyle: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
    minimumSize: const Size(double.infinity, AppDimensions.buttonHeightMedium),
  ),
);
