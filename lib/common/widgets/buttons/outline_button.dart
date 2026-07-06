import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/sizes.dart';

class TOutlineButton extends StatelessWidget {
  const TOutlineButton({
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
      child: OutlinedButton(onPressed: onPressed, child: child),
    );
  }
}
