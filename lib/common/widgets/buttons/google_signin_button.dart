import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/app_colors.dart';
import 'package:nexus/utils/constants/sizes.dart';

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({
    super.key,
    required this.onPressed,
    required this.child,
  });

  final VoidCallback onPressed;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: TSizes.oButtonHeight,
      width: MediaQuery.of(context).size.width * 0.8,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          textStyle: TextStyle(fontFamily: 'DMSans', fontSize: 13),
          foregroundColor: AppColors.whiteText,
          side: BorderSide(color: AppColors.defaultBorderColor),
        ),
        child: child,
      ),
    );
  }
}
