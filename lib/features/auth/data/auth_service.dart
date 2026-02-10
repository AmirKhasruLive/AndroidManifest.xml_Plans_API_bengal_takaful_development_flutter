import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const USERS_KEY = "USERS_LIST";
  static const LOGGED_IN_USER = "LOGGED_IN_USER";

  static Future<List<Map<String, dynamic>>> _getUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(USERS_KEY);
    if (data == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  static Future<void> _saveUsers(List<Map<String, dynamic>> users) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(USERS_KEY, jsonEncode(users));
  }

  static Future<bool> register(String u, String p) async {
    final users = await _getUsers();
    if (users.any((e) => e['username'] == u)) return false;
    users.add({"username": u, "password": p});
    await _saveUsers(users);
    return true;
  }

  static Future<bool> login(String u, String p) async {
    final users = await _getUsers();
    bool ok = users.any((e) => e['username'] == u && e['password'] == p);
    if (ok) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString(LOGGED_IN_USER, u);
    }
    return ok;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove(LOGGED_IN_USER);
  }


  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(LOGGED_IN_USER);
  }

  static Future<String?> getLoggedInUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(LOGGED_IN_USER);

  }
}