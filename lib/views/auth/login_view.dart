
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_assets.dart';
import '../../constants/app_colors.dart';
import '../../controllers/login_controller.dart';
import 'signup_view.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 11,
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 51),

              // BookNest Logo
              Image.asset(
                AppAssets.logoMark,
                width: 46,
                height: 46,
              ),

              const SizedBox(height: 18),

              // Heading
              const Text(
                'Welcome back',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),

              const SizedBox(height: 3),

              const Text(
                'Log in to continue discovering books.',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.greyText,
                ),
              ),

              const SizedBox(height: 23),

              // Email Label
              const Text(
                'Email',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              // Email TextField
              SizedBox(
                height: 39,
                child: TextField(
                  controller: controller.emailController,

                  keyboardType: TextInputType.emailAddress,

                  decoration: InputDecoration(
                    hintText: 'Enter your email',

                    hintStyle: const TextStyle(
                      fontSize: 11,
                      color: AppColors.greyText,
                    ),

                    prefixIcon: const Icon(
                      Icons.mail_outline,
                      size: 15,
                    ),

                    filled: true,
                    fillColor: Colors.white,

                    contentPadding:
                    const EdgeInsets.symmetric(
                      vertical: 10,
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Color(0xFFEAE8EE),
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: AppColors.purple,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Password Label
              const Text(
                'Password',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 6),

              // Password TextField
              Obx(() => SizedBox(
                height: 39,

                child: TextField(
                  controller: controller.passwordController,

                  obscureText:
                  !controller.isPasswordVisible.value,

                  decoration: InputDecoration(
                    hintText: 'Enter your password',

                    hintStyle: const TextStyle(
                      fontSize: 11,
                      color: AppColors.greyText,
                    ),

                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      size: 15,
                    ),

                    suffixIcon: IconButton(
                      padding: EdgeInsets.zero,

                      onPressed: () {
                        controller.isPasswordVisible.value =
                        !controller.isPasswordVisible.value;
                      },

                      icon: Icon(
                        controller.isPasswordVisible.value
                            ? Icons.visibility
                            : Icons.visibility_off_outlined,

                        size: 15,
                        color: AppColors.greyText,
                      ),
                    ),

                    filled: true,
                    fillColor: Colors.white,

                    contentPadding:
                    const EdgeInsets.symmetric(
                      vertical: 10,
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: Color(0xFFEAE8EE),
                      ),
                    ),

                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(
                        color: AppColors.purple,
                      ),
                    ),
                  ),
                ),
              )),

              const SizedBox(height: 9),

              // Remember Me
              Obx(() => Row(
                children: [

                  SizedBox(
                    width: 18,
                    height: 18,

                    child: Checkbox(
                      value: controller.rememberMe.value,

                      activeColor: AppColors.purple,

                      materialTapTargetSize:
                      MaterialTapTargetSize.shrinkWrap,

                      onChanged: (value) {
                        controller.rememberMe.value =
                            value ?? false;
                      },
                    ),
                  ),

                  const SizedBox(width: 7),

                  const Text(
                    'Remember Me',
                    style: TextStyle(fontSize: 10),
                  ),
                ],
              )),

              const SizedBox(height: 15),

              // Error Message
              Obx(() {
                if (controller.errorMessage.value.isEmpty) {
                  return const SizedBox.shrink();
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    controller.errorMessage.value,

                    style: const TextStyle(
                      color: AppColors.error,
                      fontSize: 10,
                    ),
                  ),
                );
              }),

              // Login Button
              Obx(() => SizedBox(
                width: double.infinity,
                height: 38,

                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : controller.login,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.purple,
                    disabledBackgroundColor:
                    AppColors.purple.withOpacity(0.7),

                    foregroundColor: Colors.white,

                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),

                  child: controller.isLoading.value
                      ? const SizedBox(
                    width: 19,
                    height: 19,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                      : const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )),

              const Spacer(),

              // Sign Up Navigation
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 25),

                  child: Wrap(
                    children: [

                      const Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.greyText,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Get.to(
                                () => const SignUpView(),
                          );
                        },

                        child: const Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 10,
                            color: AppColors.purple,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
