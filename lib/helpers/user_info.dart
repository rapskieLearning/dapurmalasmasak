import 'package:shared_preferences/shared_preferences.dart';

class UserInfo {
  static const String keyName = 'name';
  static const String keyEmail = 'email';
  static const String keyPassword = 'password';
  static const String keyLogin = 'is_login';
  static const String keyCurrentName = 'current_name';

  static Future<void> saveUser({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(keyName, name);
    await prefs.setString(keyEmail, email);
    await prefs.setString(keyPassword, password);
  }

  static Future<String?> loginUser({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    if (email == 'admin@catering.com' && password == '123456') {
      await prefs.setBool(keyLogin, true);
      await prefs.setString(keyCurrentName, 'Admin Catering');
      return 'Admin Catering';
    }

    final savedEmail = prefs.getString(keyEmail);
    final savedPassword = prefs.getString(keyPassword);
    final savedName = prefs.getString(keyName);

    if (email == savedEmail && password == savedPassword) {
      await prefs.setBool(keyLogin, true);
      await prefs.setString(keyCurrentName, savedName ?? 'User');
      return savedName ?? 'User';
    }

    return null;
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(keyLogin) ?? false;
  }

  static Future<String> getCurrentName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyCurrentName) ?? 'User';
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(keyLogin, false);
    await prefs.remove(keyCurrentName);
  }
}