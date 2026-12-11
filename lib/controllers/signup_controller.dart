
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/auth_service.dart';

class SignUpController extends GetxController {

  final AuthService authService = AuthService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  final isLoading = false.obs;

  final errorMessage = ''.obs;

  Future<void> register() async {

    String name = nameController.text.trim();
    String email = emailController.text.trim();
    String password = passwordController.text;
    String confirmPassword =
        confirmPasswordController.text;

    errorMessage.value = '';

    // Empty fields
    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {

      errorMessage.value = 'Please fill all fields';
      return;
    }

    // Email check
    if (!RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    ).hasMatch(email)) {

      errorMessage.value = 'Please enter a valid email';
      return;
    }

    // Password length
    if (password.length < 6) {

      errorMessage.value =
      'Password must be at least 6 characters';
      return;
    }

    // Confirm password
    if (password != confirmPassword) {

      errorMessage.value = 'Passwords do not match';
      return;
    }

    isLoading.value = true;

    try {

      final response = await authService.register(
        name,
        email,
        password,
      );

      final body = authService.decodeResponse(response);

      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          body['success'] == true) {

        String message =
            body['message']?.toString() ??
                'Account created successfully. Please login.';

        // Show server success message
        Get.snackbar(
          'Success',
          message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );

        // Return to Login after success
        await Future.delayed(
          const Duration(seconds: 2),
        );

        Get.back();

      } else {

        errorMessage.value =
            body['message']?.toString() ??
                'Registration failed. Please try again.';
      }

    } catch (e) {

      errorMessage.value =
      'Unable to connect. Please try again.';

    } finally {

      isLoading.value = false;
    }
  }

  @override
  void onClose() {

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.onClose();
  }
}
