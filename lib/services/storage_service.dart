import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static late SharedPreferences _prefs;

  static const String _rememberKey = 'remember_me';
  static const String _tokenKey = 'access_token';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  bool get rememberMe => _prefs.getBool(_rememberKey) ?? false;
  String? get savedToken => _prefs.getString(_tokenKey);

  Future<void> saveSession(String token, bool rememberMe) async {
    if (rememberMe) {
      await _prefs.setBool(_rememberKey, true);
      await _prefs.setString(_tokenKey, token);
    } else {
      await clearSession();
    }
  }

  Future<void> clearSession() async {
    await _prefs.remove(_rememberKey);
    await _prefs.remove(_tokenKey);
  }
}
