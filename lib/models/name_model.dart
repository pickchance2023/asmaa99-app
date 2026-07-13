// ════════════════════════════════════════════════════════════════════════════
// name_model.dart — أسماء الله الحسنى
// هيكل البيانات الكامل للـ 100 اسم (لفظ الجلالة + 99 اسم)
// ════════════════════════════════════════════════════════════════════════════

// ─── أسماء الشيوخ الخمسة ────────────────────────────────────────────────────
enum ScholarKey {
  shaarawi,
  saadi,
  ibn_qayyim,
  ibn_taymiyyah,
  izz_ibn_abdulsalam,
}

extension ScholarKeyExtension on ScholarKey {
  String get displayName {
    switch (this) {
      case ScholarKey.shaarawi:
        return 'الشيخ محمد متولي الشعراوي';
      case ScholarKey.saadi:
        return 'الشيخ عبد الرحمن السعدي';
      case ScholarKey.ibn_qayyim:
        return 'الإمام ابن قيم الجوزية';
      case ScholarKey.ibn_taymiyyah:
        return 'الإمام ابن تيمية';
      case ScholarKey.izz_ibn_abdulsalam:
        return 'الإمام العز بن عبد السلام';
    }
  }

  String get shortName {
    switch (this) {
      case ScholarKey.shaarawi:
        return 'الشعراوي';
      case ScholarKey.saadi:
        return 'السعدي';
      case ScholarKey.ibn_qayyim:
        return 'ابن القيم';
      case ScholarKey.ibn_taymiyyah:
        return 'ابن تيمية';
      case ScholarKey.izz_ibn_abdulsalam:
        return 'العز بن عبد السلام';
    }
  }

  String get jsonKey {
    switch (this) {
      case ScholarKey.shaarawi:
        return 'shaarawi';
      case ScholarKey.saadi:
        return 'saadi';
      case ScholarKey.ibn_qayyim:
        return 'ibn_qayyim';
      case ScholarKey.ibn_taymiyyah:
        return 'ibn_taymiyyah';
      case ScholarKey.izz_ibn_abdulsalam:
        return 'izz_ibn_abdulsalam';
    }
  }

  static ScholarKey fromString(String key) {
    switch (key) {
      case 'shaarawi':
        return ScholarKey.shaarawi;
      case 'saadi':
        return ScholarKey.saadi;
      case 'ibn_qayyim':
        return ScholarKey.ibn_qayyim;
      case 'ibn_taymiyyah':
        return ScholarKey.ibn_taymiyyah;
      case 'izz_ibn_abdulsalam':
        return ScholarKey.izz_ibn_abdulsalam;
      default:
        return ScholarKey.shaarawi;
    }
  }
}

// ─── تصنيفات الأسماء ─────────────────────────────────────────────────────────
enum NameCategory {
  jalal,    // أسماء الجلال
  jamal,    // أسماء الجمال
  kamal,    // أسماء الكمال
  wahdaniya, // أسماء الوحدانية
  all,      // الكل (للفلتر)
}

extension NameCategoryExtension on NameCategory {
  String get displayName {
    switch (this) {
      case NameCategory.jalal:     return 'أسماء الجلال';
      case NameCategory.jamal:     return 'أسماء الجمال';
      case NameCategory.kamal:     return 'أسماء الكمال';
      case NameCategory.wahdaniya: return 'أسماء الوحدانية';
      case NameCategory.all:       return 'الكل';
    }
  }

  static NameCategory fromString(String value) {
    switch (value) {
      case 'أسماء الجلال':     return NameCategory.jalal;
      case 'أسماء الجمال':     return NameCategory.jamal;
      case 'أسماء الكمال':     return NameCategory.kamal;
      case 'أسماء الوحدانية':  return NameCategory.wahdaniya;
      default:                 return NameCategory.all;
    }
  }
}

// ─── دليل قرآني ──────────────────────────────────────────────────────────────
class QuranEvidence {
  final String text;
  final String surah;
  final String verse;

  const QuranEvidence({
    required this.text,
    required this.surah,
    required this.verse,
  });

  factory QuranEvidence.fromJson(Map<String, dynamic> json) {
    return QuranEvidence(
      text:  json['text']  as String? ?? '',
      surah: json['surah'] as String? ?? '',
      verse: json['verse'].toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'text':  text,
        'surah': surah,
        'verse': verse,
      };

  /// نص المصدر المُنسَّق للعرض: (سورة الفاتحة — الآية ١)
  String get formattedSource => 'سورة $surah — الآية $verse';
}

// ─── دليل حديثي ──────────────────────────────────────────────────────────────
class HadithEvidence {
  final String text;
  final String source;
  final String authenticity; // صحيح / حسن / ضعيف
  final String narrator;
  final String? occasion;    // المناسبة (اختياري)

  const HadithEvidence({
    required this.text,
    required this.source,
    required this.authenticity,
    required this.narrator,
    this.occasion,
  });

  factory HadithEvidence.fromJson(Map<String, dynamic> json) {
    return HadithEvidence(
      text:           json['text']           as String? ?? '',
      source:         json['source']         as String? ?? '',
      authenticity:   json['authenticity']   as String? ?? '',
      narrator:       json['narrator']       as String? ?? '',
      occasion:       json['occasion']       as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'text':         text,
        'source':       source,
        'authenticity': authenticity,
        'narrator':     narrator,
        if (occasion != null) 'occasion': occasion,
      };

  AuthenticityLevel get authenticityLevel {
    if (authenticity.contains('صحيح')) return AuthenticityLevel.sahih;
    if (authenticity.contains('حسن'))  return AuthenticityLevel.hasan;
    return AuthenticityLevel.other;
  }
}

enum AuthenticityLevel { sahih, hasan, other }

extension AuthenticityLevelExtension on AuthenticityLevel {
  String get label {
    switch (this) {
      case AuthenticityLevel.sahih: return 'صحيح';
      case AuthenticityLevel.hasan: return 'حسن';
      case AuthenticityLevel.other: return 'انظر المصدر';
    }
  }
}

// ─── دعاء قرآني ──────────────────────────────────────────────────────────────
class QuranSupplication {
  final String text;
  final String surah;
  final String verse;

  const QuranSupplication({
    required this.text,
    required this.surah,
    required this.verse,
  });

  factory QuranSupplication.fromJson(Map<String, dynamic> json) {
    return QuranSupplication(
      text:  json['text']  as String? ?? '',
      surah: json['surah'] as String? ?? '',
      verse: json['verse'].toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'text':  text,
        'surah': surah,
        'verse': verse,
      };

  String get formattedSource => 'سورة $surah — الآية $verse';
}

// ─── دعاء من السنة ───────────────────────────────────────────────────────────
class SunnahSupplication {
  final String text;
  final String source;
  final String authenticity;
  final String narrator;
  final String? occasion;

  const SunnahSupplication({
    required this.text,
    required this.source,
    required this.authenticity,
    required this.narrator,
    this.occasion,
  });

  factory SunnahSupplication.fromJson(Map<String, dynamic> json) {
    return SunnahSupplication(
      text:         json['text']         as String? ?? '',
      source:       json['source']       as String? ?? '',
      authenticity: json['authenticity'] as String? ?? '',
      narrator:     json['narrator']     as String? ?? '',
      occasion:     json['occasion']     as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'text':         text,
        'source':       source,
        'authenticity': authenticity,
        'narrator':     narrator,
        if (occasion != null) 'occasion': occasion,
      };

  AuthenticityLevel get authenticityLevel {
    if (authenticity.contains('صحيح')) return AuthenticityLevel.sahih;
    if (authenticity.contains('حسن'))  return AuthenticityLevel.hasan;
    return AuthenticityLevel.other;
  }
}

// ─── دعاء الأولياء ───────────────────────────────────────────────────────────
class AwliyaSupplication {
  final String text;
  final String author;
  final String source;

  const AwliyaSupplication({
    required this.text,
    required this.author,
    required this.source,
  });

  factory AwliyaSupplication.fromJson(Map<String, dynamic> json) {
    return AwliyaSupplication(
      text:   json['text']   as String? ?? '',
      author: json['author'] as String? ?? '',
      source: json['source'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'text':   text,
        'author': author,
        'source': source,
      };
}

// ─── الأدعية المجمّعة ─────────────────────────────────────────────────────────
class Supplications {
  final List<QuranSupplication>  quran;
  final List<SunnahSupplication> sunnah;
  final List<AwliyaSupplication> awliya;

  const Supplications({
    required this.quran,
    required this.sunnah,
    required this.awliya,
  });

  factory Supplications.fromJson(Map<String, dynamic> json) {
    return Supplications(
      quran: (json['quran'] as List<dynamic>? ?? [])
          .map((e) => QuranSupplication.fromJson(e as Map<String, dynamic>))
          .toList(),
      sunnah: (json['sunnah'] as List<dynamic>? ?? [])
          .map((e) => SunnahSupplication.fromJson(e as Map<String, dynamic>))
          .toList(),
      awliya: (json['awliya'] as List<dynamic>? ?? [])
          .map((e) => AwliyaSupplication.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'quran':  quran.map((e) => e.toJson()).toList(),
        'sunnah': sunnah.map((e) => e.toJson()).toList(),
        'awliya': awliya.map((e) => e.toJson()).toList(),
      };

  int get totalCount => quran.length + sunnah.length + awliya.length;
}

// ─── النموذج الرئيسي: اسم الله ───────────────────────────────────────────────
class AllahName {
  final int id;
  final String name;
  final String transliteration;
  final String meaningShort;
  final NameCategory category;

  // الدليل الشرعي
  final QuranEvidence quranEvidence;
  final HadithEvidence hadithEvidence;

  // شروح العلماء الخمسة
  final Map<ScholarKey, String> scholarsExplanations;

  // التأثير في الحياة
  final String effectOnLife;

  // الرقائق والتأملات
  final List<String> raqaiq;

  // الأدعية
  final Supplications supplications;

  // حقول حالة المستخدم (محلية — لا تُحفظ في JSON)
  bool isFavorite;
  int repeatCount;

  AllahName({
    required this.id,
    required this.name,
    required this.transliteration,
    required this.meaningShort,
    required this.category,
    required this.quranEvidence,
    required this.hadithEvidence,
    required this.scholarsExplanations,
    required this.effectOnLife,
    required this.raqaiq,
    required this.supplications,
    this.isFavorite = false,
    this.repeatCount = 0,
  });

  // ── fromJson ──────────────────────────────────────────────────────────────
  factory AllahName.fromJson(Map<String, dynamic> json) {
    // بناء خريطة شروح الشيوخ
    final rawExplanations =
        json['scholars_explanations'] as Map<String, dynamic>? ?? {};

    final scholarsMap = <ScholarKey, String>{};
    for (final key in ScholarKey.values) {
      final text = rawExplanations[key.jsonKey] as String?;
      if (text != null && text.isNotEmpty) {
        scholarsMap[key] = text;
      }
    }

    return AllahName(
      id:              json['id']              as int,
      name:            json['name']            as String,
      transliteration: json['transliteration'] as String? ?? '',
      meaningShort:    json['meaning_short']   as String? ?? '',
      category:        NameCategoryExtension.fromString(
                           json['category'] as String? ?? ''),
      quranEvidence:   QuranEvidence.fromJson(
                           json['quran_evidence'] as Map<String, dynamic>),
      hadithEvidence:  HadithEvidence.fromJson(
                           json['hadith_evidence'] as Map<String, dynamic>),
      scholarsExplanations: scholarsMap,
      effectOnLife:    json['effect_on_life'] as String? ?? '',
      raqaiq:          (json['raqaiq'] as List<dynamic>? ?? [])
                           .map((e) => e as String)
                           .toList(),
      supplications:   Supplications.fromJson(
                           json['supplications'] as Map<String, dynamic>),
    );
  }

  // ── toJson ────────────────────────────────────────────────────────────────
  Map<String, dynamic> toJson() => {
        'id':              id,
        'name':            name,
        'transliteration': transliteration,
        'meaning_short':   meaningShort,
        'category':        category.displayName,
        'quran_evidence':  quranEvidence.toJson(),
        'hadith_evidence': hadithEvidence.toJson(),
        'scholars_explanations': {
          for (final entry in scholarsExplanations.entries)
            entry.key.jsonKey: entry.value,
        },
        'effect_on_life': effectOnLife,
        'raqaiq':         raqaiq,
        'supplications':  supplications.toJson(),
      };

  // ── copyWith ──────────────────────────────────────────────────────────────
  AllahName copyWith({
    bool?   isFavorite,
    int?    repeatCount,
  }) {
    return AllahName(
      id:                   id,
      name:                 name,
      transliteration:      transliteration,
      meaningShort:         meaningShort,
      category:             category,
      quranEvidence:        quranEvidence,
      hadithEvidence:       hadithEvidence,
      scholarsExplanations: scholarsExplanations,
      effectOnLife:         effectOnLife,
      raqaiq:               raqaiq,
      supplications:        supplications,
      isFavorite:           isFavorite  ?? this.isFavorite,
      repeatCount:          repeatCount ?? this.repeatCount,
    );
  }

  // ── helpers ───────────────────────────────────────────────────────────────
  /// شرح الشيخ المحدد — يرجع null إذا لم يوجد
  String? explanationOf(ScholarKey scholar) =>
      scholarsExplanations[scholar];

  /// قائمة الشيوخ المتاحين لهذا الاسم
  List<ScholarKey> get availableScholars =>
      scholarsExplanations.keys.toList();

  /// هل اسم اليوم؟ (يُحدَّد خارجياً)
  bool isNameOfDay(int dayOfYear) => (dayOfYear % 100) == id;

  @override
  String toString() => 'AllahName(id: $id, name: $name)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AllahName && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
