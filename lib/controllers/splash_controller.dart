import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';
import '../views/auth/login_view.dart';
import '../views/home/home_view.dart';

class SessionData {
  static String? accessToken;
  static Map<String, dynamic>? user;
}

class SplashController extends GetxController {
  final StorageService _storage = StorageService();
  final AuthService _authService = AuthService();

  final isChecking = true.obs;
  final errorMessage = ''.obs;

  @override
  void onReady() {
    super.onReady();
    checkSession();
  }

  Future<void> checkSession() async {
    isChecking.value = true;
    errorMessage.value = '';

    final rememberMe = _storage.rememberMe;
    final token = _storage.savedToken;

    if (!rememberMe || token == null || token.isEmpty) {
      SessionData.accessToken = null;
      SessionData.user = null;
      await _storage.clearSession();
      Get.offAll(() => const LoginView());
      return;
    }

    SessionData.accessToken = token;

    try {
      final response = await _authService.getCurrentUser(token);

      if (response.statusCode == 401) {
        await _storage.clearSession();
        SessionData.accessToken = null;
        SessionData.user = null;
        Get.offAll(() => const LoginView());
        return;
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final body = _authService.decodeResponse(response);
        final data = body['data'];
        final user = data is Map ? data['user'] : null;

        if (body['success'] == false || user is! Map) {
          throw Exception(body['message']?.toString() ?? 'Could not verify your session.');
        }

        SessionData.user = Map<String, dynamic>.from(user);
        Get.offAll(() => const HomeView());
        return;
      }

      final body = _authService.decodeResponse(response);
      throw Exception(body['message']?.toString() ?? 'Server error. Please try again.');
    } catch (error) {
      isChecking.value = false;
      errorMessage.value = _friendlyMessage(error);
    }
  }

  String _friendlyMessage(Object error) {
    final message = error.toString();
    if (message.contains('TimeoutException') || message.contains('SocketException')) {
      return 'Unable to connect. Please check your internet and try again.';
    }
    return message.replaceFirst('Exception: ', '');
  }
}
