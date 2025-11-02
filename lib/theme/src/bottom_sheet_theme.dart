import 'package:flutter/material.dart';
import 'package:getx_clean_arch_template/core/constants/app_dimensions.dart';
import 'package:getx_clean_arch_template/theme/colors.dart';

BottomSheetThemeData get bottomSheetThemeLight => BottomSheetThemeData(
  backgroundColor: AppColors.lightColorScheme.surface,
  surfaceTintColor: AppColors.lightColorScheme.surfaceTint,
  elevation: 2.0,
  shadowColor: AppColors.lightColorScheme.shadow,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusLarge)),
  ),
  clipBehavior: Clip.antiAlias,
  modalBackgroundColor: AppColors.lightColorScheme.surface,
  modalElevation: 8.0,
  modalBarrierColor: AppColors.lightColorScheme.scrim,
);

BottomSheetThemeData get bottomSheetThemeDark => BottomSheetThemeData(
  backgroundColor: AppColors.darkColorScheme.surface,
  surfaceTintColor: AppColors.darkColorScheme.surfaceTint,
  elevation: 2.0,
  shadowColor: AppColors.darkColorScheme.shadow,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppDimensions.radiusLarge)),
  ),
  clipBehavior: Clip.antiAlias,
  modalBackgroundColor: AppColors.darkColorScheme.surface,
  modalElevation: 8.0,
  modalBarrierColor: AppColors.darkColorScheme.scrim,
);
