import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nexus/features/authentication/controllers/splash_controller.dart';
import 'package:nexus/utils/constants/app_colors.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashController());
    return Scaffold(
      backgroundColor: const Color(0xFF080F18), // App BG
      body: SafeArea(
        child: Stack(
          children: [
            // ── Center logo + wordmark
            Center(
              child: FadeTransition(
                opacity: controller.fadeAnim,
                child: ScaleTransition(
                  scale: controller.scaleAnim,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo box
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A2E45),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFC9A84C).withOpacity(0.35),
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'N',
                            style: Theme.of(context).textTheme.displayLarge!
                                .copyWith(color: AppColors.gold),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Wordmark
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'N',
                              style: Theme.of(context).textTheme.displayLarge,
                            ),
                            TextSpan(
                              text: 'exus',
                              style: Theme.of(context).textTheme.displayLarge!
                                  .copyWith(color: AppColors.gold),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Tagline
                      Text(
                        'Where capital meets vision',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withOpacity(0.45),
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Bottom loading bar
            Positioned(
              bottom: 48,
              left: 0,
              right: 0,
              child: FadeTransition(
                opacity: controller.fadeAnim,
                child: Column(
                  children: [
                    // Animated loading bar
                    Center(
                      child: Container(
                        width: 80,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: AnimatedBuilder(
                          animation: controller.barAnim,
                          builder: (context, child) {
                            return FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: controller.barAnim.value,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFFC9A84C),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Loading…',
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontSize: 11,
                        color: Colors.white.withOpacity(0.25),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
