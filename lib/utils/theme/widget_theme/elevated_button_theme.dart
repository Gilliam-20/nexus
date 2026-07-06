import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/app_colors.dart';

class TElevatedButtonTheme {
  TElevatedButtonTheme._();

  static ElevatedButtonThemeData eButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      elevation: 1,
      backgroundColor: AppColors.gold,
      foregroundColor: AppColors.navy,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(99)),
      side: BorderSide.none,
      disabledBackgroundColor: AppColors.gold.withOpacity(0.35),
      disabledForegroundColor: AppColors.navy.withOpacity(0.35),
    ),
  );
}
