import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

const _buttonPadding = EdgeInsets.symmetric(
  vertical: AppDimensions.paddingSmall,
  horizontal: AppDimensions.paddingMedium,
);

ElevatedButtonThemeData get elevatedButtonThemeLight => ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.lightColorScheme.primary,
    foregroundColor: AppColors.lightColorScheme.onPrimary,
    padding: _buttonPadding,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  ),
);

TextButtonThemeData get textButtonThemeLight => TextButtonThemeData(
  style: TextButton.styleFrom(
    foregroundColor: AppColors.lightColorScheme.primary,
    padding: _buttonPadding,
  ),
);

OutlinedButtonThemeData get outlinedButtonThemeLight => OutlinedButtonThemeData(
  style: OutlinedButton.styleFrom(
    foregroundColor: AppColors.lightColorScheme.primary,
    side: BorderSide(color: AppColors.lightColorScheme.primary, width: 2.0),
    padding: _buttonPadding,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  ),
);

FilledButtonThemeData get filledButtonThemeLight => FilledButtonThemeData(
  style: FilledButton.styleFrom(
    backgroundColor: AppColors.lightColorScheme.primary,
    foregroundColor: AppColors.lightColorScheme.onPrimary,
    padding: _buttonPadding,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  ),
);

ElevatedButtonThemeData get elevatedButtonThemeDark => ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.darkColorScheme.primary,
    foregroundColor: AppColors.darkColorScheme.onPrimary,
    padding: _buttonPadding,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  ),
);

TextButtonThemeData get textButtonThemeDark => TextButtonThemeData(
  style: TextButton.styleFrom(
    foregroundColor: AppColors.darkColorScheme.primary,
    padding: _buttonPadding,
  ),
);

OutlinedButtonThemeData get outlinedButtonThemeDark => OutlinedButtonThemeData(
  style: OutlinedButton.styleFrom(
    foregroundColor: AppColors.darkColorScheme.primary,
    side: BorderSide(color: AppColors.darkColorScheme.primary, width: 2.0),
    padding: _buttonPadding,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  ),
);

FilledButtonThemeData get filledButtonThemeDark => FilledButtonThemeData(
  style: FilledButton.styleFrom(
    backgroundColor: AppColors.darkColorScheme.primary,
    foregroundColor: AppColors.darkColorScheme.onPrimary,
    padding: _buttonPadding,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMedium)),
  ),
);
