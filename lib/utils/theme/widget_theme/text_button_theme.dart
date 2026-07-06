import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/app_colors.dart';

class TTextButtonTheme {
  TTextButtonTheme._();

  static TextButtonThemeData tButtonTheme = TextButtonThemeData(
    style: TextButton.styleFrom(
      elevation: 1,
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.gold,
      shape: RoundedRectangleBorder(side: BorderSide.none),
      textStyle: TextStyle(
        fontSize: 11,
        fontFamily: 'DMSans',
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
