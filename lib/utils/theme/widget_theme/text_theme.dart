import 'package:flutter/material.dart';
import 'package:nexus/common/styles/text_styles.dart';

class TTextTheme {
  TTextTheme._();
  static TextTheme appText = TextTheme(
    displayLarge: AppTextStyles.h1,
    displayMedium: AppTextStyles.h2,
    displaySmall: AppTextStyles.h3,
    headlineMedium: AppTextStyles.h3,
    titleLarge: AppTextStyles.bodyLarge,
    bodyLarge: AppTextStyles.body,
    bodyMedium: AppTextStyles.body,
    labelLarge: AppTextStyles.label,
    bodySmall: AppTextStyles.caption,
    labelSmall: AppTextStyles.eyebrow,
  );
}
