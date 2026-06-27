import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {

  // Menyimpan data user setelah login
  static Future<void> saveUserSession(Map<String, dynamic> userData) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool('is_success', true);
    await prefs.setString('id', userData['id'].toString());
    await prefs.setString('username', userData['username']);
    await prefs.setString('email', userData['email']);
    await prefs.setString('level', userData['level']);
    await prefs.setString('tgl_daftar', userData['tgl_daftar']);
  }

  // Mengambil data user yang login
  static Future<Map<String, String?>> getUserSession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return {
      'is_success': (prefs.getBool('is_success') ?? false).toString(),
      'id': prefs.getString('id'),
      'username': prefs.getString('username'),
      'email': prefs.getString('email'),
      'level': prefs.getString('level'),
      'tgl_daftar': prefs.getString('tgl_daftar'),
    };
  }

  // Mengecek apakah sudah login
  static Future<bool> isLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_success') ?? false;
  }

  // Mengecek apakah admin
  static Future<bool> isAdmin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('level') == 'admin';
  }

  // Mengambil level user
  static Future<String?> getLevel() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('level');
  }

  // Mengambil username
  static Future<String?> getUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  // Logout
  static Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}