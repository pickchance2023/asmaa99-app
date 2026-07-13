// ════════════════════════════════════════════════════════════════════════════
// local_search_engine.dart — محرك البحث الدلالي المحلي
// يعمل بالكامل بدون إنترنت أو API Key
// ════════════════════════════════════════════════════════════════════════════

import '../models/name_model.dart';

/// نتيجة بحث واحدة مع درجة الملاءمة وسبب الاقتراح
class SearchResult {
  final AllahName name;
  final double    score;
  final String    reason;   // جملة توضح لماذا اقتُرح هذا الاسم
  final String    dua;      // دعاء مقترح من بيانات الاسم

  const SearchResult({
    required this.name,
    required this.score,
    required this.reason,
    required this.dua,
  });
}

class LocalSearchEngine {

  // ─── الكلمات الدلالية: حالات نفسية → أوزان البحث ───────────────────────
  // كل مدخل: كلمة مفتاحية يكتبها المستخدم → قائمة مصطلحات للبحث في البيانات
  static const Map<String, List<String>> _semanticMap = {
    // القلق والخوف
    'قلق':      ['أمل', 'طمأنينة', 'سكينة', 'يأس', 'خوف', 'ثقة'],
    'خوف':      ['أمان', 'حفظ', 'حماية', 'لجأ', 'توكل'],
    'وسواس':    ['إيمان', 'يقين', 'ثبات', 'وسوسة'],
    'هلع':      ['سكينة', 'طمأنينة', 'أمان'],
    'توتر':     ['سكينة', 'طمأنينة', 'صبر'],

    // الحزن والكآبة
    'حزن':      ['فرج', 'كرب', 'صبر', 'رحمة', 'لطف'],
    'كآبة':     ['أمل', 'فرج', 'رحمة', 'لطف'],
    'اكتئاب':   ['أمل', 'رحمة', 'فرج', 'لطف'],
    'بكاء':     ['رحمة', 'لطف', 'صبر'],
    'حسرة':     ['فرج', 'كرب', 'صبر'],
    'ألم':      ['شفاء', 'رحمة', 'صبر', 'لطف'],

    // الذنب والتوبة
    'ذنب':      ['توبة', 'مغفرة', 'رحمة', 'عفو', 'ستر'],
    'توبة':     ['مغفرة', 'تواب', 'عفو', 'رحمة'],
    'استغفار':  ['مغفرة', 'عفو', 'تواب', 'ستر'],
    'خطيئة':    ['مغفرة', 'عفو', 'توبة', 'ستر'],
    'عصيان':    ['توبة', 'مغفرة', 'رحمة'],
    'ندم':      ['توبة', 'مغفرة', 'عفو'],

    // الرزق والمال
    'رزق':      ['رزق', 'فتح', 'وسع', 'غنى', 'كرم', 'عطاء'],
    'فقر':      ['رزق', 'كرم', 'غنى', 'عطاء', 'فتح'],
    'دين':      ['فرج', 'كرب', 'رزق', 'فتح'],
    'مال':      ['رزق', 'كرم', 'غنى', 'بركة'],
    'ضيق':      ['فرج', 'رزق', 'فتح', 'سعة'],

    // الصحة والمرض
    'مرض':      ['شفاء', 'صحة', 'عافية', 'رحمة'],
    'شفاء':     ['شفاء', 'صحة', 'عافية', 'رحمة'],
    'ألم':      ['شفاء', 'صبر', 'رحمة', 'لطف'],
    'ضعف':      ['قوة', 'معين', 'نصر'],

    // العلاقات والناس
    'ظلم':      ['نصر', 'عدل', 'حق', 'انتقام', 'قوي'],
    'عدو':      ['نصر', 'حفظ', 'حماية', 'قوي'],
    'وحدة':     ['رفيق', 'قريب', 'مجيب', 'أنيس'],
    'غربة':     ['رفيق', 'قريب', 'أنيس', 'حفظ'],
    'خيانة':    ['عدل', 'نصر', 'حق'],

    // القرارات والتخطيط
    'قرار':     ['هداية', 'توفيق', 'رشد', 'علم'],
    'اختيار':   ['هداية', 'توفيق', 'رشد'],
    'استخارة':  ['هداية', 'توفيق', 'علم', 'رشد'],
    'تخطيط':    ['توفيق', 'علم', 'حكمة'],

    // الأمل والتفاؤل
    'أمل':      ['رجاء', 'فرج', 'فتح', 'رحمة', 'لطيف'],
    'تفاؤل':    ['رجاء', 'أمل', 'فتح', 'فضل'],
    'نجاح':     ['توفيق', 'فتح', 'نصر', 'معين'],

    // الشكر والعبادة
    'شكر':      ['نعمة', 'فضل', 'عطاء', 'كرم'],
    'عبادة':    ['قرب', 'إخلاص', 'توحيد'],
    'دعاء':     ['مجيب', 'سميع', 'قريب', 'كريم'],
    'صلاة':     ['قرب', 'خشوع', 'إخلاص'],

    // الصبر والثبات
    'صبر':      ['صبر', 'ثبات', 'معين', 'قوي'],
    'هم':       ['فرج', 'لطيف', 'قريب', 'مجيب', 'كرب'],
    'كرب':      ['فرج', 'لطيف', 'رحمة', 'كرب'],
    'غم':       ['فرج', 'لطيف', 'رحمة', 'صبر'],
    'هداية':    ['هادي', 'رشيد', 'توفيق', 'نور'],
    'ضلال':     ['هادي', 'رشيد', 'نور'],
    'طريق':     ['هادي', 'رشيد', 'توفيق'],
    'نعمة':     ['شكور', 'حميد', 'فضل', 'عطاء'],
    'حسد':      ['قوي', 'حفيظ', 'حماية'],
    'عين':      ['حفيظ', 'حماية', 'قوي'],
    'سحر':      ['قوي', 'قادر', 'حفيظ'],
    'تحمل':     ['صبر', 'ثبات', 'قوي'],
    'إرهاق':    ['قوة', 'معين', 'صبر', 'لطف'],

    // الظلم والحقوق
    'حق':       ['عدل', 'حق', 'قسط', 'نصر'],
    'قضاء':     ['عدل', 'حكم', 'قسط', 'حق'],
    'مظلوم':    ['نصر', 'عدل', 'منتقم', 'قوي'],
  };

  // ─── البحث الرئيسي ──────────────────────────────────────────────────────
  static SearchResult? findBestMatch(
    String query,
    List<AllahName> names,
  ) {
    if (query.trim().isEmpty || names.isEmpty) return null;

    final results = rankAll(query, names);
    return results.isEmpty ? null : results.first;
  }

  /// يُرجع أفضل 3 نتائج مرتبة
  static List<SearchResult> rankAll(
    String query,
    List<AllahName> names, {
    int topK = 3,
  }) {
    final q        = query.trim();
    final tokens   = _tokenize(q);
    final expanded = _expandTokens(tokens);

    final scored = <(AllahName, double)>[];
    for (final name in names) {
      final score = _score(name, tokens, expanded);
      if (score > 0) scored.add((name, score));
    }

    scored.sort((a, b) => b.$2.compareTo(a.$2));
    final top = scored.take(topK).toList();

    return top.map((e) {
      final name  = e.$1;
      final score = e.$2;
      return SearchResult(
        name:   name,
        score:  score,
        reason: _buildReason(name, tokens, expanded),
        dua:    _pickDua(name),
      );
    }).toList();
  }

  // ─── حساب درجة الاسم الواحد ─────────────────────────────────────────────
  static double _score(
    AllahName name,
    List<String> tokens,
    List<String> expanded,
  ) {
    double total = 0;

    // الحقول وأوزانها
    final fields = <(String, double)>[
      (name.name,         5.0),   // اسم الله نفسه
      (name.meaningShort, 4.0),   // المعنى المختصر
      (name.effectOnLife, 3.0),   // التأثير في الحياة
      ...name.raqaiq.map((r) => (r, 2.5)),
    ];

    for (final (text, weight) in fields) {
      // مطابقة مباشرة للكلمات الأصلية (وزن أعلى)
      for (final token in tokens) {
        if (token.length < 2) continue;
        if (text.contains(token)) total += weight * 2.0;
      }
      // مطابقة الكلمات الموسّعة دلالياً
      for (final exp in expanded) {
        if (exp.length < 2) continue;
        if (text.contains(exp)) total += weight * 0.8;
      }
    }

    return total;
  }

  // ─── بناء جملة السبب ────────────────────────────────────────────────────
  static String _buildReason(
    AllahName name,
    List<String> tokens,
    List<String> expanded,
  ) {
    // البحث عن الرقيقة الأنسب
    for (final raqiqa in name.raqaiq) {
      for (final token in [...tokens, ...expanded]) {
        if (token.length >= 2 && raqiqa.contains(token)) {
          // اقتطاع ذكي — نأخذ جملة كاملة من الرقيقة
          return _trimToSentence(raqiqa, 120);
        }
      }
    }

    // fallback: جزء من effect_on_life
    if (name.effectOnLife.isNotEmpty) {
      return _trimToSentence(name.effectOnLife, 130);
    }

    return 'اسم ${name.name} يُعين على ما تشعر به';
  }

  /// يقطع النص عند أقرب نقطة/فاصلة قبل maxLength
  static String _trimToSentence(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    final sub   = text.substring(0, maxLength);
    final stops = ['.', '،', '؛', '،\n', '\n'];
    int bestPos = -1;
    for (final s in stops) {
      final idx = sub.lastIndexOf(s);
      if (idx > bestPos) bestPos = idx;
    }
    if (bestPos > maxLength ~/ 2) return sub.substring(0, bestPos + 1);
    return '$sub...';
  }

  // ─── اختيار دعاء من بيانات الاسم ────────────────────────────────────────
  static String _pickDua(AllahName name) {
    // نفضل أدعية السنة أولاً
    if (name.supplications.sunnah.isNotEmpty) {
      final best = name.supplications.sunnah.first;
      return best.text.length > 10 ? best.text : '';
    }
    if (name.supplications.quran.isNotEmpty) {
      return name.supplications.quran.first.text;
    }
    if (name.supplications.awliya.isNotEmpty) {
      return name.supplications.awliya.first.text;
    }
    return 'يا ${name.name} أنت ربي ومولاي، أعني على ما أطلب.';
  }

  // ─── تقطيع الاستعلام لكلمات ─────────────────────────────────────────────
  static List<String> _tokenize(String text) {
    // إزالة حروف التشكيل وتقسيم
    final clean = text
        .replaceAll(RegExp(r'[\u064B-\u065F]'), '')
        .replaceAll(RegExp(r'[،؛\.:!\?،]'), ' ')
        .trim();
    return clean.split(RegExp(r'\s+')).where((t) => t.length >= 2).toList();
  }

  // ─── توسيع الكلمات دلالياً ──────────────────────────────────────────────
  static List<String> _expandTokens(List<String> tokens) {
    final expanded = <String>{};
    for (final token in tokens) {
      for (final entry in _semanticMap.entries) {
        if (token.contains(entry.key) || entry.key.contains(token)) {
          expanded.addAll(entry.value);
        }
      }
    }
    return expanded.toList();
  }
}
