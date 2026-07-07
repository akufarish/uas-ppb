import 'package:shared_preferences/shared_preferences.dart';

class TokenManager {
  static const String _accessToken = "access_token";

  static Future<void> setToken(String accessToken) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_accessToken, accessToken);
  }

  static Future<String?> getAccessToken() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_accessToken);
  }

  static Future<void> clearToken() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.remove(_accessToken);
  }
}
