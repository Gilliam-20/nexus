import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/sizes.dart';
import 'package:nexus/utils/constants/text.dart';

class RegisterHeader extends StatelessWidget {
  const RegisterHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TTexts.registerTitle,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          SizedBox(height: TSizes.sSm),
          Text(
            TTexts.registerSubTitle,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.white.withOpacity(0.55),
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
