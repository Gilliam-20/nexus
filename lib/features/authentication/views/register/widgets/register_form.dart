import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:nexus/common/widgets/buttons/elevated_button.dart';
import 'package:nexus/features/authentication/views/login/login_screen.dart';
import 'package:nexus/utils/constants/app_colors.dart';
import 'package:nexus/utils/constants/sizes.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          TextFormField(
            cursorColor: AppColors.primaryColor,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              prefixIcon: Icon(TablerIcons.user),
              labelText: 'Full name',
              hintText: 'Enter full name address',
            ),
            validator: (value) {
              throw 'Enter the required credentials';
            },
          ),
          SizedBox(height: TSizes.vPadding),
          TextFormField(
            cursorColor: AppColors.primaryColor,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              prefixIcon: Icon(TablerIcons.mail),
              labelText: 'Email Address',
              hintText: 'Enter email address',
            ),
            validator: (value) {
              throw 'Enter the required email';
            },
          ),
          SizedBox(height: TSizes.vPadding),
          TextFormField(
            cursorColor: AppColors.primaryColor,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              prefixIcon: Icon(TablerIcons.password),
              suffixIcon: Icon(TablerIcons.eye),
              labelText: 'Password',
              hintText: 'Enter password',
            ),
            validator: (value) {
              throw 'Enter password';
            },
          ),
          SizedBox(height: TSizes.vPadding),
          TextFormField(
            cursorColor: AppColors.primaryColor,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              prefixIcon: Icon(TablerIcons.password),
              suffixIcon: Icon(TablerIcons.eye),
              labelText: 'Confirm password',
              hintText: 'Re-enter password',
            ),
            validator: (value) {
              throw 'Enter password';
            },
          ),
          SizedBox(height: TSizes.vPadding),
          Text(
            'By creating an account mean that you agree with our terms and conditions',
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Colors.white.withOpacity(0.55),
              letterSpacing: 0.2,
            ),
          ),
          SizedBox(height: TSizes.vPadding),
          TElevatedButton(onPressed: () {}, child: Text('Create account')),
          SizedBox(height: TSizes.vPadding),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Already have an account?'),
              SizedBox(width: 2),
              GestureDetector(
                onTap: () => Get.to(() => LoginScreen()),
                child: Text(
                  'Sign in',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.gold.withOpacity(0.85),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
