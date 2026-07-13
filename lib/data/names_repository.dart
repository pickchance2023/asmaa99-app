// ════════════════════════════════════════════════════════════════════════════
// names_repository.dart — تحميل بيانات أسماء الله الحسنى
// ════════════════════════════════════════════════════════════════════════════

import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/name_model.dart';

class NamesRepository {
  static List<AllahName>? _cache;

  // ── تحميل جميع الأسماء من JSON ──────────────────────────────────────────
  static Future<List<AllahName>> loadAll() async {
    if (_cache != null) return _cache!;

    final String jsonString = await rootBundle.loadString(
      'assets/data/names_all_100.json',
    );

    final List<dynamic> jsonList = json.decode(jsonString) as List<dynamic>;

    _cache = jsonList
        .map((e) => AllahName.fromJson(e as Map<String, dynamic>))
        .toList();

    return _cache!;
  }

  // ── مسح الكاش (عند الحاجة لإعادة التحميل) ───────────────────────────────
  static void clearCache() => _cache = null;

  // ── البحث بالاسم أو المعنى ───────────────────────────────────────────────
  static List<AllahName> search(List<AllahName> names, String query) {
    if (query.trim().isEmpty) return names;
    final q = query.trim().toLowerCase();
    return names.where((n) {
      return n.name.contains(q) ||
          n.meaningShort.toLowerCase().contains(q) ||
          n.transliteration.toLowerCase().contains(q);
    }).toList();
  }

  // ── فلترة بالتصنيف ───────────────────────────────────────────────────────
  static List<AllahName> filterByCategory(
    List<AllahName> names,
    NameCategory category,
  ) {
    if (category == NameCategory.all) return names;
    return names.where((n) => n.category == category).toList();
  }

  // ── اسم اليوم ─────────────────────────────────────────────────────────────
  static AllahName nameOfDay(List<AllahName> names) {
    final dayOfYear = DateTime.now().difference(
          DateTime(DateTime.now().year, 1, 1),
        ).inDays;
    // يدور على 100 اسم (0-99)
    final index = dayOfYear % names.length;
    return names[index];
  }

  // ── الحصول على اسم بـ id ──────────────────────────────────────────────────
  static AllahName? byId(List<AllahName> names, int id) {
    try {
      return names.firstWhere((n) => n.id == id);
    } catch (_) {
      return null;
    }
  }
}
