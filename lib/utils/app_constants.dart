// ════════════════════════════════════════════════════════════════════════════
// app_constants.dart — ثوابت التطبيق
// ════════════════════════════════════════════════════════════════════════════

class AppStrings {
  // العنوان
  static const String appName       = 'أسماء الله الحسنى';
  static const String appSubtitle   = 'وقف لله تعالى';
  static const String bismillah     = 'بسم الله الرحمن الرحيم';

  // شريط التنقل السفلي
  static const String navHome       = 'الرئيسية';
  static const String navTasbih     = 'المسبحة';
  static const String navFavorites  = 'المفضلة';
  static const String navSearch     = 'بحث ذكي';
  static const String navSettings   = 'الإعدادات';

  // الشاشة الرئيسية
  static const String nameOfDay     = 'اسم اليوم';
  static const String allNames      = 'جميع الأسماء';
  static const String searchHint    = 'ابحث باسم أو معنى...';
  static const String noResults     = 'لا توجد نتائج';

  // شاشة التفاصيل
  static const String quranEvidence  = 'الدليل من القرآن الكريم';
  static const String hadithEvidence = 'الدليل من السنة النبوية';
  static const String scholarsTitle  = 'شروح العلماء';
  static const String chooseScholar  = 'اختر الشيخ';
  static const String effectOnLife   = 'التأثير في حياة المسلم';
  static const String raqaiqTitle    = 'الرقائق والتأملات';
  static const String quranDuas      = 'أدعية من القرآن الكريم';
  static const String sunnahDuas     = 'أدعية من السنة النبوية';
  static const String awliyaDuas     = 'أدعية الأولياء والصالحين';

  // أقسام الدليل
  static const String surahLabel     = 'سورة';
  static const String verseLabel     = 'الآية';
  static const String sourceLabel    = 'المصدر';
  static const String degreeLabel    = 'الدرجة';
  static const String narratorLabel  = 'الراوي';
  static const String occasionLabel  = 'المناسبة';
  static const String authorLabel    = 'المؤلف';

  // المسبحة
  static const String tasbihTitle    = 'المسبحة الإلكترونية';
  static const String tapToCount    = 'اضغط للعدّ';
  static const String dailyGoal     = 'هدف اليوم';
  static const String totalCount    = 'الإجمالي';
  static const String resetCount    = 'إعادة تعيين';
  static const String goalReached   = 'أحسنت! بلغت هدفك اليومي 🎉';

  // المفضلة
  static const String favoritesTitle  = 'المفضلة';
  static const String favoritesEmpty  = 'لا توجد أسماء في المفضلة بعد';
  static const String addToFavorites  = 'إضافة للمفضلة';
  static const String removeFromFav   = 'إزالة من المفضلة';

  // البحث الذكي
  static const String aiSearchTitle   = 'البحث الذكي';
  static const String aiSearchHint    = 'مثال: أنا قلق من المستقبل، أو أريد التوبة، أو ضيّق الرزق...';
  static const String aiSearchBtn     = 'ابحث عن اسم مناسب';
  static const String aiSearchLoading = 'جارٍ البحث...';
  static const String aiSearchResult  = 'الاسم المقترح لك';
  static const String aiSearchReason  = 'سبب الاستعانة بهذا الاسم';
  static const String viewNameDetails = 'عرض تفاصيل الاسم';

  // الإعدادات
  static const String settingsTitle    = 'الإعدادات';
  static const String appearance       = 'المظهر';
  static const String darkMode         = 'الوضع الليلي';
  static const String fontSize         = 'حجم الخط';
  static const String fontNormal       = 'عادي';
  static const String fontLarge        = 'كبير';
  static const String fontXLarge       = 'أكبر';
  static const String defaultScholar   = 'الشيخ الافتراضي';
  static const String notifications    = 'الإشعارات';
  static const String dailyNotifLabel  = 'إشعار اسم اليوم';
  static const String dailyNotifSub    = 'يصلك كل صباح في الساعة 7';
  static const String shareApp        = 'مشاركة التطبيق';
  static const String aboutApp        = 'عن التطبيق';
  static const String version         = 'الإصدار 1.0.0';

  // مشاركة
  static const String shareNameText   = 'من أسماء الله الحسنى:';
  static const String shareAppText    =
      'تطبيق أسماء الله الحسنى — تعرّف على أسماء الله الـ 99 مع شروح العلماء والأدعية. وقف لله تعالى.';

  // أخطاء
  static const String loadError      = 'خطأ في تحميل البيانات';
  static const String tryAgain       = 'إعادة المحاولة';
  static const String networkError   = 'تعذّر الاتصال بالخادم';

}

class AppAssets {
  // JSON
  static const String namesJson    = 'assets/data/names_all_100.json';

  // صور
  static const String appIcon      = 'assets/images/app_icon.png';
  static const String splashBg     = 'assets/images/splash_bg.png';
  static const String islamicPat   = 'assets/images/islamic_pattern.png';
}

class AppDurations {
  static const Duration splash       = Duration(seconds: 2);
  static const Duration snackBar     = Duration(seconds: 2);
  static const Duration vibration    = Duration(milliseconds: 30);
  static const Duration confetti     = Duration(seconds: 3);
  static const Duration pageTransit  = Duration(milliseconds: 300);
  static const Duration debounce     = Duration(milliseconds: 400);
}

class AppSizes {
  // border radius
  static const double radiusSm   = 8.0;
  static const double radiusMd   = 12.0;
  static const double radiusLg   = 16.0;
  static const double radiusXl   = 24.0;
  static const double radiusFull = 100.0;

  // spacing
  static const double xs  = 4.0;
  static const double sm  = 8.0;
  static const double md  = 16.0;
  static const double lg  = 24.0;
  static const double xl  = 32.0;
  static const double xxl = 48.0;

  // font sizes
  static const double fontXs   = 11.0;
  static const double fontSm   = 13.0;
  static const double fontMd   = 15.0;
  static const double fontLg   = 17.0;
  static const double fontXl   = 20.0;
  static const double fontName = 42.0; // الاسم في شاشة التفاصيل

  // عداد التسبيح اليومي الافتراضي
  static const int defaultDailyGoal = 100;
}
