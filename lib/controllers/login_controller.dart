
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../services/auth_service.dart';
import '../services/storage_service.dart';
import '../controllers/splash_controller.dart';
import '../views/home/home_view.dart';

class LoginController extends GetxController {

  final AuthService authService = AuthService();
  final StorageService storageService = StorageService();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final rememberMe = true.obs;
  final isPasswordVisible = false.obs;
  final isLoading = false.obs;

  final errorMessage = ''.obs;

  Future<void> login() async {

    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    errorMessage.value = '';

    // Empty input check
    if (email.isEmpty || password.isEmpty) {
      errorMessage.value = 'Please enter email and password';
      return;
    }

    // Email check
    if (!RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    ).hasMatch(email)) {
      errorMessage.value = 'Please enter a valid email';
      return;
    }

    if (password.length < 6) {
      errorMessage.value =
      'Password must be at least 6 characters';
      return;
    }

    isLoading.value = true;

    try {

      final response = await authService.login(
        email,
        password,
      );

      final body = authService.decodeResponse(response);

      if (response.statusCode == 200 &&
          body['success'] == true) {

        final data = body['data'];

        final token = data['accessToken'];
        final user = data['user'];

        if (token == null || user == null) {
          errorMessage.value = 'Invalid server response';
          return;
        }

        // Save current session in memory
        SessionData.accessToken = token.toString();

        SessionData.user =
        Map<String, dynamic>.from(user);

        // Save token only if Remember Me is checked
        await storageService.saveSession(
          token.toString(),
          rememberMe.value,
        );

        Get.offAll(() => const HomeView());

      } else {

        errorMessage.value =
            body['message']?.toString() ??
                'Login failed. Please try again.';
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
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

