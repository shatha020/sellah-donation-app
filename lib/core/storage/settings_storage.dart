import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  static const _languageKey = "app_language";
  static const _themeModeKey = "app_theme_mode";

  // حفظ اللغة
  static Future<void> setLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, langCode);
  }

  // استرجاع اللغة
  static Future<String> getLanguage({String defaultValue = 'sys'}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_languageKey) ?? defaultValue;
  }

  // حفظ الثيم (مثلاً: light / dark / system)
  static Future<void> setThemeMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeModeKey, mode);
  }

  // استرجاع الثيم
  static Future<String> getThemeMode({String defaultValue = 'system'}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_themeModeKey) ?? defaultValue;
  }

  // لحذف الإعدادات (اختياري)
  static Future<void> clearSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_languageKey);
    await prefs.remove(_themeModeKey);
  }
}
