import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/sizes.dart';

class TElevatedButton extends StatelessWidget {
  const TElevatedButton({
    super.key,
    required this.onPressed,
    required this.child,
  });

  final VoidCallback onPressed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: TSizes.eButtonHeight,
      width: MediaQuery.of(context).size.width * 0.8,
      child: ElevatedButton(onPressed: onPressed, child: child),
    );
  }
}
