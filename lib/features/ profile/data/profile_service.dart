import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileService {
  static const key = "PROFILE_IMAGE";

  static Future<void> saveImage(String path) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(key, path);
  }

  static Future<File?> loadImage() async {
    final prefs = await SharedPreferences.getInstance();
    final p = prefs.getString(key);
    if (p == null) return null;
    return File(p);
  }
}