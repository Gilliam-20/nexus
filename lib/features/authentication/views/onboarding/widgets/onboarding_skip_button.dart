import 'package:flutter/material.dart';

class OnboardingSkipButton extends StatelessWidget {
  const OnboardingSkipButton({super.key});
  @override
  Widget build(BuildContext context) {
    return Positioned(
      child: TextButton(onPressed: () {}, child: Text('Skip')),
    );
  }
}
