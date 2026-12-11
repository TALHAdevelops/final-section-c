
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../controllers/signup_controller.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  Widget inputField({
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return SizedBox(
      height: 39,
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            fontSize: 11,
            color: AppColors.greyText,
          ),
          prefixIcon: Icon(icon, size: 15),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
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
    );
  }

  Widget fieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        color: AppColors.darkText,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final controller = Get.put(SignUpController());

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
          ),

          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 37),

                // Back button
                Container(
                  width: 29,
                  height: 29,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFEAE8EE),
                    ),
                  ),

                  child: IconButton(
                    padding: EdgeInsets.zero,
                    onPressed: () => Get.back(),

                    icon: const Icon(
                      Icons.arrow_back,
                      size: 16,
                      color: AppColors.darkText,
                    ),
                  ),
                ),

                const SizedBox(height: 19),

                // Heading
                const Text(
                  'Create account',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'Join BookNest and save the books you love.',
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.greyText,
                  ),
                ),

                const SizedBox(height: 22),

                // Full Name
                fieldLabel('Full name'),

                const SizedBox(height: 6),

                inputField(
                  hint: 'Enter your full name',
                  icon: Icons.person_outline,
                  controller: controller.nameController,
                ),

                const SizedBox(height: 13),

                // Email
                fieldLabel('Email'),

                const SizedBox(height: 6),

                inputField(
                  hint: 'Enter your email',
                  icon: Icons.mail_outline,
                  controller: controller.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),

                const SizedBox(height: 13),

                // Password
                fieldLabel('Password'),

                const SizedBox(height: 6),

                Obx(() => inputField(
                  hint: 'At least 6 characters',
                  icon: Icons.lock_outline,
                  controller: controller.passwordController,
                  obscureText:
                  !controller.isPasswordVisible.value,

                  suffixIcon: IconButton(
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
                )),

                const SizedBox(height: 13),

                // Confirm Password
                fieldLabel('Confirm password'),

                const SizedBox(height: 6),

                Obx(() => inputField(
                  hint: 'Re-enter your password',
                  icon: Icons.lock_outline,
                  controller:
                  controller.confirmPasswordController,
                  obscureText:
                  !controller.isConfirmPasswordVisible.value,

                  suffixIcon: IconButton(
                    onPressed: () {
                      controller.isConfirmPasswordVisible.value =
                      !controller.isConfirmPasswordVisible.value;
                    },

                    icon: Icon(
                      controller.isConfirmPasswordVisible.value
                          ? Icons.visibility
                          : Icons.visibility_off_outlined,
                      size: 15,
                      color: AppColors.greyText,
                    ),
                  ),
                )),

                const SizedBox(height: 17),

                // Error message
                Obx(() {
                  if (controller.errorMessage.value.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),

                    child: Text(
                      controller.errorMessage.value,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.error,
                      ),
                    ),
                  );
                }),

                // Sign Up Button
                Obx(() => SizedBox(
                  width: double.infinity,
                  height: 38,

                  child: ElevatedButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : controller.register,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.purple,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor:
                      AppColors.purple.withOpacity(0.7),
                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),

                    child: controller.isLoading.value
                        ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                        : const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )),

                const SizedBox(height: 30),

                // Login link
                Center(
                  child: Wrap(
                    children: [

                      const Text(
                        'Already have an account? ',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.greyText,
                        ),
                      ),

                      GestureDetector(
                        onTap: () => Get.back(),

                        child: const Text(
                          'Login',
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

                const SizedBox(height: 25),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
