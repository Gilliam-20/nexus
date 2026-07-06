import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/app_colors.dart';
import 'package:nexus/utils/theme/widget_theme/appbar_theme.dart';
import 'package:nexus/utils/theme/widget_theme/chip_theme.dart';
import 'package:nexus/utils/theme/widget_theme/elevated_button_theme.dart';
import 'package:nexus/utils/theme/widget_theme/outlined_button_theme.dart';
import 'package:nexus/utils/theme/widget_theme/text_button_theme.dart';
import 'package:nexus/utils/theme/widget_theme/text_field_theme.dart';
import 'package:nexus/utils/theme/widget_theme/text_theme.dart';

class AppTheme {
  AppTheme._();
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'GoogleFonts',
    scaffoldBackgroundColor: AppColors.navy,
    textTheme: TTextTheme.appText,
    brightness: Brightness.dark,
    primaryColor: AppColors.navy,
    colorScheme: ColorScheme.dark(
      background: Color(0xFF080F18),
      surface: Color(0xFF1A2E45),
      primary: Color(0xFFC9A84C),
      onPrimary: Color(0xFF0D1B2A),
      onSurface: Color(0xFFFFFFFF),
      onBackground: Color(0xFFFFFFFF),
      error: Color(0xFFE24B4A),
      onError: Color(0xFFFFFFFF),
    ),
    elevatedButtonTheme: TElevatedButtonTheme.eButtonTheme,
    outlinedButtonTheme: TOutlinedButtonTheme.oButtonTheme,
    textButtonTheme: TTextButtonTheme.tButtonTheme,
    appBarTheme: TAppBarTheme.barTheme,
    chipTheme: TChipTheme.chip,
    inputDecorationTheme: TTextFieldTheme.textFieldTheme,
  );
}
