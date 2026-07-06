import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:nexus/common/widgets/buttons/elevated_button.dart';
import 'package:nexus/common/widgets/buttons/google_signin_button.dart';
import 'package:nexus/utils/constants/app_colors.dart';

class ForgetPasswordForm extends StatelessWidget {
  const ForgetPasswordForm({super.key});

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
              labelText: 'Email address',
              hintText: 'Enter email address',
            ),
            validator: (value) {
              throw 'Enter email';
            },
          ),
          SizedBox(height: 20),
          TElevatedButton(onPressed: () {}, child: Text('Send reset link')),
          SizedBox(height: 10),
          GoogleSignInButton(onPressed: () {}, child: Text('Back to sign in')),
        ],
      ),
    );
  }
}
