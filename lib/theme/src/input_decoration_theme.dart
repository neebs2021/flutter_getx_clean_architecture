import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

InputDecorationTheme get inputDecorationThemeLight => InputDecorationTheme(
  filled: true,
  fillColor: AppColors.lightColorScheme.surface,
  contentPadding: const EdgeInsets.symmetric(
    horizontal: AppDimensions.paddingMedium,
    vertical: AppDimensions.paddingMedium,
  ),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.lightColorScheme.outline, width: 1.0),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.lightColorScheme.outline, width: 1.0),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.lightColorScheme.primary, width: 2.0),
  ),
  errorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.lightColorScheme.error, width: 1.0),
  ),
  focusedErrorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.lightColorScheme.error, width: 2.0),
  ),
  labelStyle: TextStyle(color: AppColors.lightColorScheme.onSurfaceVariant),
  hintStyle: TextStyle(color: AppColors.lightColorScheme.onSurfaceVariant),
  errorStyle: TextStyle(color: AppColors.lightColorScheme.error),
  floatingLabelStyle: TextStyle(color: AppColors.lightColorScheme.primary),
  helperStyle: TextStyle(color: AppColors.lightColorScheme.onSurfaceVariant),
);

InputDecorationTheme get inputDecorationThemeDark => InputDecorationTheme(
  filled: true,
  fillColor: AppColors.darkColorScheme.surface,
  contentPadding: const EdgeInsets.symmetric(
    horizontal: AppDimensions.paddingMedium,
    vertical: AppDimensions.paddingMedium,
  ),
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.darkColorScheme.outline, width: 1.0),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.darkColorScheme.outline, width: 1.0),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.darkColorScheme.primary, width: 2.0),
  ),
  errorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.darkColorScheme.error, width: 1.0),
  ),
  focusedErrorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
    borderSide: BorderSide(color: AppColors.darkColorScheme.error, width: 2.0),
  ),
  labelStyle: TextStyle(color: AppColors.darkColorScheme.onSurfaceVariant),
  hintStyle: TextStyle(color: AppColors.darkColorScheme.onSurfaceVariant),
  errorStyle: TextStyle(color: AppColors.darkColorScheme.error),
  floatingLabelStyle: TextStyle(color: AppColors.darkColorScheme.primary),
  helperStyle: TextStyle(color: AppColors.darkColorScheme.onSurfaceVariant),
);
