import 'package:flutter/material.dart';
import 'package:nexus/features/authentication/views/foget_password/widgets/forget_password_form.dart';
import 'package:nexus/features/authentication/views/foget_password/widgets/forget_password_header.dart';
import 'package:nexus/utils/constants/sizes.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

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
              ForgetPasswordHeader(),
              SizedBox(height: TSizes.sectionGap),
              ForgetPasswordForm(),
            ],
          ),
        ),
      ),
    );
  }
}
