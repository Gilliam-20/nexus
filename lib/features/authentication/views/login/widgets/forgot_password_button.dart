import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus/features/authentication/views/foget_password/forget_password_screen.dart';

class ForgotPasswordButton extends StatelessWidget {
  const ForgotPasswordButton({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Get.to(() => ForgetPasswordScreen()),
          child: Text('Forgot password?'),
        ),
      ],
    );
  }
}
