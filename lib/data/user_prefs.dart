// ════════════════════════════════════════════════════════════════════════════
// user_prefs.dart — حفظ تفضيلات المستخدم بـ SharedPreferences
// ════════════════════════════════════════════════════════════════════════════

import 'package:shared_preferences/shared_preferences.dart';
import '../models/name_model.dart';

class UserPrefs {
  static const String _favoritesKey    = 'favorites';
  static const String _repeatPrefix    = 'repeat_';
  static const String _selectedScholar = 'selected_scholar';
  static const String _darkMode        = 'dark_mode';
  static const String _fontSize        = 'font_size';
  static const String _dailyNotif      = 'daily_notification';

  // ── المفضلة ───────────────────────────────────────────────────────────────
  static Future<Set<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final list  = prefs.getStringList(_favoritesKey) ?? [];
    return list.map((e) => int.tryParse(e) ?? -1).toSet()
      ..remove(-1);
  }

  static Future<void> toggleFavorite(int nameId) async {
    final prefs     = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    if (favorites.contains(nameId)) {
      favorites.remove(nameId);
    } else {
      favorites.add(nameId);
    }
    await prefs.setStringList(
      _favoritesKey,
      favorites.map((e) => e.toString()).toList(),
    );
  }

  static Future<bool> isFavorite(int nameId) async {
    final favorites = await getFavorites();
    return favorites.contains(nameId);
  }

  // ── عداد التكرار ──────────────────────────────────────────────────────────
  static Future<int> getRepeatCount(int nameId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('$_repeatPrefix$nameId') ?? 0;
  }

  static Future<int> incrementRepeat(int nameId) async {
    final prefs    = await SharedPreferences.getInstance();
    final newCount = (prefs.getInt('$_repeatPrefix$nameId') ?? 0) + 1;
    await prefs.setInt('$_repeatPrefix$nameId', newCount);
    return newCount;
  }

  static Future<void> resetRepeat(int nameId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_repeatPrefix$nameId');
  }

  // ── الشيخ المختار ─────────────────────────────────────────────────────────
  static Future<ScholarKey> getSelectedScholar() async {
    final prefs = await SharedPreferences.getInstance();
    final key   = prefs.getString(_selectedScholar) ?? ScholarKey.shaarawi.jsonKey;
    return ScholarKeyExtension.fromString(key);
  }

  static Future<void> setSelectedScholar(ScholarKey scholar) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_selectedScholar, scholar.jsonKey);
  }

  // ── الوضع الليلي ──────────────────────────────────────────────────────────
  static Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkMode) ?? false;
  }

  static Future<void> setDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkMode, value);
  }

  // ── حجم الخط ─────────────────────────────────────────────────────────────
  // 1.0 = عادي | 1.2 = كبير | 1.4 = أكبر
  static Future<double> getFontScale() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_fontSize) ?? 1.0;
  }

  static Future<void> setFontScale(double scale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_fontSize, scale);
  }

  // ── إشعار اسم اليوم ──────────────────────────────────────────────────────
  static Future<bool> getDailyNotification() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_dailyNotif) ?? true;
  }

  static Future<void> setDailyNotification(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_dailyNotif, value);
  }

  // ── إعادة ضبط كل البيانات ─────────────────────────────────────────────────
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
