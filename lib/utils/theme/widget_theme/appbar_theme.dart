import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/app_colors.dart';

class TAppBarTheme {
  TAppBarTheme._();
  static AppBarTheme barTheme = AppBarTheme(
    elevation: 1,
    centerTitle: false,
    scrolledUnderElevation: 0,
    surfaceTintColor: Colors.transparent,
    backgroundColor: AppColors.navy,
    foregroundColor: AppColors.whiteText,
    iconTheme: IconThemeData(color: AppColors.gold, size: 44),
    actionsIconTheme: IconThemeData(color: AppColors.gold, size: 44),
  );
}
