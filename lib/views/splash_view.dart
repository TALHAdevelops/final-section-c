import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../controllers/splash_controller.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Obx(() {
          final hasError = controller.errorMessage.value.isNotEmpty;

          return Stack(
            children: [
              Align(
                alignment: const Alignment(0, -0.15),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AppAssets.logoMark,
                      width: 52,
                      height: 52,
                    ),
                    const SizedBox(height: 9),
                    RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.4,
                        ),
                        children: [
                          TextSpan(
                            text: 'Book',
                            style: TextStyle(color: AppColors.darkText),
                          ),
                          TextSpan(
                            text: 'Nest',
                            style: TextStyle(color: AppColors.purple),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Discover Your Next Read',
                      style: TextStyle(
                        color: AppColors.greyText,
                        fontSize: 9,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: const Alignment(0, 0.52),
                child: hasError
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.wifi_off_rounded,
                            color: AppColors.greyText,
                            size: 24,
                          ),
                          const SizedBox(height: 9),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 32),
                            child: Text(
                              controller.errorMessage.value,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppColors.greyText,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: controller.checkSession,
                            child: const Text(
                              'Retry',
                              style: TextStyle(
                                color: AppColors.purple,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 1.7,
                              color: AppColors.purple,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Checking your session...',
                            style: TextStyle(
                              color: AppColors.greyText,
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
