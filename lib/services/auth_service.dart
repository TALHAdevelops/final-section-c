
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_endpoints.dart';

class AuthService {

  Future<http.Response> login(
      String email, String password) {

    final url = Uri.parse(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.login}',
    );

    return http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    ).timeout(const Duration(seconds: 15));
  }

  Future<http.Response> getCurrentUser(String token) {

    final url = Uri.parse(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.me}',
    );

    return http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    ).timeout(const Duration(seconds: 15));
  }

  Map<String, dynamic> decodeResponse(
      http.Response response) {

    final decoded = jsonDecode(response.body);

    if (decoded is Map<String, dynamic>) {
      return decoded;
    }

    throw Exception('Unexpected server response');
  }



  Future<http.Response> register(
      String name,
      String email,
      String password,
      ) {
    final url = Uri.parse(
      '${ApiEndpoints.baseUrl}${ApiEndpoints.register}',
    );

    return http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    ).timeout(const Duration(seconds: 15));
  }

}
