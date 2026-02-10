import 'package:shared_preferences/shared_preferences.dart';

class LanguageService {
  static const KEY = "LANG";

  static Future<void> saveLang(bool isEnglish) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool(KEY, isEnglish);
  }

  static Future<bool> loadLang() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(KEY) ?? true;
  }
}