import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus/features/authentication/views/login/login_screen.dart';

class SplashController extends GetxController
    with GetSingleTickerProviderStateMixin {
  // ── Animation controller
  late AnimationController animController;
  late Animation<double> fadeAnim;
  late Animation<double> scaleAnim;
  late Animation<double> barAnim;

  // ── Observable state
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    _initAnimations();
    _startSequence();
  }

  // ─────────────────────────────────────────────
  // ANIMATIONS
  // ─────────────────────────────────────────────

  void _initAnimations() {
    animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    fadeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    barAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: animController,
        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
      ),
    );

    animController.forward();
  }

  // ─────────────────────────────────────────────
  // NAVIGATION SEQUENCE
  // ─────────────────────────────────────────────

  Future<void> _startSequence() async {
    // Run animation + check session in parallel
    await Future.wait([
      Future.delayed(const Duration(seconds: 3)),
      _checkSession(),
    ]);

    _navigate();
  }

  Future<void> _checkSession() async {
    try {
      // Check if user is already logged in
      // Replace with your actual auth check e.g. SharedPreferences / Firebase
      await Future.delayed(const Duration(milliseconds: 800));

      final token = _getStoredToken();
      final onboardingDone = _getOnboardingStatus();

      if (token != null && token.isNotEmpty) {
        isLoading.value = false;
        return; // will navigate to home
      }

      isLoading.value = false;
    } catch (e) {
      // If anything fails, just go to onboarding
      isLoading.value = false;
    }
  }

  // ─────────────────────────────────────────────
  // NAVIGATION LOGIC
  // ─────────────────────────────────────────────

  void _navigate() {
    final token = _getStoredToken();
    final onboardingDone = _getOnboardingStatus();

    if (token != null && token.isNotEmpty) {
      // Already logged in → go to home
      Get.offAll(() {});
    } else if (onboardingDone) {
      // Seen onboarding before → go to login
      Get.offAll(() => LoginScreen);
    } else {
      // First time → go to onboarding
      Get.offAll(() {});
    }
  }

  // ─────────────────────────────────────────────
  // HELPERS — replace with your storage solution
  // ─────────────────────────────────────────────

  String? _getStoredToken() {
    // Example: return GetStorage().read('auth_token');
    return null;
  }

  bool _getOnboardingStatus() {
    // Example: return GetStorage().read('onboarding_done') ?? false;
    return false;
  }

  // ─────────────────────────────────────────────

  @override
  void onClose() {
    animController.dispose();
    super.onClose();
  }
}
