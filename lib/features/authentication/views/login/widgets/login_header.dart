import 'package:flutter/material.dart';
import 'package:nexus/utils/constants/sizes.dart';
import 'package:nexus/utils/constants/text.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            TTexts.loginTitle,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          SizedBox(height: TSizes.sSm),
          Text(
            TTexts.loginSubTitle,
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
