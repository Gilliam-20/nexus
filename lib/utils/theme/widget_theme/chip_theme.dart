import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/app_colors.dart';

class TChipTheme {
  TChipTheme._();
  static ChipThemeData chip = ChipThemeData(
    backgroundColor: Colors.transparent,
    deleteIconColor: AppColors.error,
    disabledColor: AppColors.gold.withOpacity(0.4),
    selectedColor: AppColors.gold,
    labelStyle: TextStyle(color: AppColors.whiteText),
    checkmarkColor: AppColors.whiteText,
  );
}
