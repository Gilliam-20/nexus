import 'package:flutter/material.dart';
import 'package:nexus/features/authentication/views/login/widgets/login_form.dart';
import 'package:nexus/features/authentication/views/login/widgets/login_header.dart';
import 'package:nexus/utils/constants/sizes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: TSizes.screenPadding,
            bottom: TSizes.screenBottom,
            left: TSizes.screenPadding,
            right: TSizes.screenPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LoginHeader(),
              SizedBox(height: TSizes.sectionGap),
              LoginForm(),
            ],
          ),
        ),
      ),
    );
  }
}
