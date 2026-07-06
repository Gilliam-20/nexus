import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:get/get.dart';
import 'package:nexus/common/widgets/buttons/elevated_button.dart';
import 'package:nexus/common/widgets/buttons/google_signin_button.dart';
import 'package:nexus/features/authentication/views/login/widgets/forgot_password_button.dart';
import 'package:nexus/features/authentication/views/register/register.dart';
import 'package:nexus/utils/constants/app_colors.dart';
import 'package:nexus/utils/constants/sizes.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});
  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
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
            keyboardType: TextInputType.text,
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
          ForgotPasswordButton(),
          SizedBox(height: 20),
          TElevatedButton(onPressed: () {}, child: Text('Sign in')),
          SizedBox(height: 16),
          Divider(thickness: 0.5),
          SizedBox(height: 16),
          GoogleSignInButton(
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(TablerIcons.brand_google, size: 18),
                SizedBox(width: TSizes.sm),
                Text('Continue with Google'),
              ],
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Don\'t have an account?',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.55),
                  letterSpacing: 0.2,
                ),
              ),
              SizedBox(width: 2),
              GestureDetector(
                onTap: () => Get.to(() => RegisterScreen()),
                child: Text(
                  'Sign up',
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
