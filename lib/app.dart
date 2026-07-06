import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus/features/authentication/views/login/login_screen.dart';
import 'package:nexus/features/authentication/views/splashview/splashscreen.dart';
import 'package:nexus/utils/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.dark,
      home: LoginScreen(),
    );
  }
}
