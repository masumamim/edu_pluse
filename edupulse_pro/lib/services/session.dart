import 'package:shared_preferences/shared_preferences.dart';

class Session {
  static Future<void> saveLogin(
    String email,
    String password,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("isLoggedIn", true);
    await prefs.setString("email", email);
    await prefs.setString("password", password);
  }

  static Future<bool> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool("isLoggedIn") ?? false;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }
}
