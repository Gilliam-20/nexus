import 'package:flutter/material.dart';
import 'package:nexus/features/authentication/views/register/widgets/register_form.dart';
import 'package:nexus/features/authentication/views/register/widgets/register_header.dart';
import 'package:nexus/utils/constants/sizes.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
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
              RegisterHeader(),
              SizedBox(height: TSizes.sectionGap),
              RegisterForm(),
            ],
          ),
        ),
      ),
    );
  }
}
