import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/app_colors.dart';
import 'package:nexus/utils/constants/sizes.dart';

class TTextFieldTheme {
  TTextFieldTheme._();

  static InputDecorationTheme textFieldTheme = InputDecorationTheme(
    iconColor: AppColors.primaryColor,
    fillColor: AppColors.navySoft,
    labelStyle: TextStyle(
      fontSize: TSizes.labelSize,
      color: AppColors.defaultLabel,
    ),
    hintStyle: TextStyle(
      fontSize: TSizes.hintSize,
      color: AppColors.defaultHint,
    ),
    errorMaxLines: 3,
    suffixIconColor: AppColors.defaultHint,
    prefixIconColor: AppColors.defaultHint,
    floatingLabelStyle: TextStyle(color: AppColors.defaultLabel),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSizes.md),
      borderSide: BorderSide(
        color: AppColors.defaultBorderColor,
        width: TSizes.borderWidthDefault,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSizes.md),
      borderSide: BorderSide(
        color: AppColors.defaultBorderColor,
        width: TSizes.borderWidthFocused,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSizes.md),
      borderSide: BorderSide(
        color: AppColors.gold,
        width: TSizes.borderWidthFocused,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSizes.md),
      borderSide: BorderSide(
        color: AppColors.error,
        width: TSizes.borderWidthFocused,
      ),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(TSizes.md),
      borderSide: BorderSide(
        color: AppColors.error,
        width: TSizes.borderWidthFocused,
      ),
    ),
  );
}
