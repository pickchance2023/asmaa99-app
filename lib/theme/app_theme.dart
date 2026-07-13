// ════════════════════════════════════════════════════════════════════════════
// app_theme.dart — ثيم التطبيق الإسلامي
// ════════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

class AppColors {
  // الأخضر الإسلامي — اللون الأساسي
  static const Color greenDark   = Color(0xFF1B5E20);
  static const Color greenMed    = Color(0xFF2E7D32);
  static const Color greenLight  = Color(0xFF4CAF50);
  static const Color greenPale   = Color(0xFFE8F5E9);
  static const Color greenSurface = Color(0xFFF1F8F2);

  // الذهبي — اللون الثانوي
  static const Color gold        = Color(0xFFE65100);
  static const Color goldLight   = Color(0xFFFFF3E0);
  static const Color goldMed     = Color(0xFFFF8F00);

  // ألوان دلالية
  static const Color quranColor   = Color(0xFF1B5E20); // الأدعية القرآنية
  static const Color sunnahColor  = Color(0xFF0D47A1); // أدعية السنة
  static const Color awliyaColor  = Color(0xFF4E342E); // أدعية الأولياء
  static const Color raqaiqColor  = Color(0xFF4A148C); // الرقائق

  // تصنيفات الأسماء
  static const Color jalalColor   = Color(0xFFB71C1C); // الجلال — أحمر داكن
  static const Color jamalColor   = Color(0xFF0D47A1); // الجمال — أزرق داكن
  static const Color kamalColor   = Color(0xFF1B5E20); // الكمال — أخضر داكن
  static const Color wahdaniyaColor = Color(0xFF4A148C); // الوحدانية — بنفسجي

  // درجة الحديث
  static const Color sahihColor   = Color(0xFF2E7D32);
  static const Color hasanColor   = Color(0xFFE65100);
  static const Color otherColor   = Color(0xFF757575);

  // محايد
  static const Color surface      = Color(0xFFFAFAFA);
  static const Color cardBg       = Color(0xFFFFFFFF);
  static const Color divider      = Color(0xFFE0E0E0);
  static const Color textPrimary  = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint     = Color(0xFFBDBDBD);

  // وضع ليلي
  static const Color darkBg       = Color(0xFF121212);
  static const Color darkSurface  = Color(0xFF1E1E1E);
  static const Color darkCard     = Color(0xFF2C2C2C);
  static const Color darkDivider  = Color(0xFF424242);
}

class AppTheme {
  static const String _fontFamily = 'Cairo';

  // ── Light Theme ──────────────────────────────────────────────────────────
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: _fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.greenMed,
        brightness: Brightness.light,
        primary:   AppColors.greenMed,
        secondary: AppColors.gold,
        surface:   AppColors.surface,
      ),
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.greenMed,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: _fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardBg,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.divider, width: 0.5),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.greenMed,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      textTheme: _buildTextTheme(Brightness.light),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.greenPale,
        selectedColor: AppColors.greenMed,
        labelStyle: const TextStyle(
          fontFamily: _fontFamily,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        side: BorderSide.none,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 0.5,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: AppColors.greenMed,
        unselectedItemColor: AppColors.textSecondary,
        backgroundColor: Colors.white,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          fontFamily: _fontFamily,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: _fontFamily,
          fontSize: 11,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.greenMed, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        hintStyle: const TextStyle(
          fontFamily: _fontFamily,
          color: AppColors.textHint,
          fontSize: 14,
        ),
      ),
    );
  }

  // ── Dark Theme ───────────────────────────────────────────────────────────
  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      fontFamily: _fontFamily,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.greenMed,
        brightness: Brightness.dark,
        primary:   AppColors.greenLight,
        secondary: AppColors.goldMed,
        surface:   AppColors.darkSurface,
      ),
      scaffoldBackgroundColor: AppColors.darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkSurface,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: _fontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.darkDivider, width: 0.5),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      ),
      textTheme: _buildTextTheme(Brightness.dark),
      dividerTheme: const DividerThemeData(
        color: AppColors.darkDivider,
        thickness: 0.5,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: AppColors.greenLight,
        unselectedItemColor: Colors.white54,
        backgroundColor: AppColors.darkSurface,
        elevation: 8,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // ── Text Theme ────────────────────────────────────────────────────────────
  static TextTheme _buildTextTheme(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    final primary = isLight ? AppColors.textPrimary  : Colors.white;
    final secondary = isLight ? AppColors.textSecondary : Colors.white70;

    return TextTheme(
      // عناوين
      headlineLarge: TextStyle(
        fontFamily: _fontFamily, fontSize: 28,
        fontWeight: FontWeight.w700, color: primary,
      ),
      headlineMedium: TextStyle(
        fontFamily: _fontFamily, fontSize: 22,
        fontWeight: FontWeight.w700, color: primary,
      ),
      headlineSmall: TextStyle(
        fontFamily: _fontFamily, fontSize: 18,
        fontWeight: FontWeight.w600, color: primary,
      ),
      // عنوان
      titleLarge: TextStyle(
        fontFamily: _fontFamily, fontSize: 16,
        fontWeight: FontWeight.w600, color: primary,
      ),
      titleMedium: TextStyle(
        fontFamily: _fontFamily, fontSize: 14,
        fontWeight: FontWeight.w500, color: primary,
      ),
      // جسم
      bodyLarge: TextStyle(
        fontFamily: _fontFamily, fontSize: 16,
        fontWeight: FontWeight.w400, color: primary, height: 1.8,
      ),
      bodyMedium: TextStyle(
        fontFamily: _fontFamily, fontSize: 14,
        fontWeight: FontWeight.w400, color: secondary, height: 1.7,
      ),
      bodySmall: TextStyle(
        fontFamily: _fontFamily, fontSize: 12,
        fontWeight: FontWeight.w400, color: secondary,
      ),
      // تسمية
      labelLarge: TextStyle(
        fontFamily: _fontFamily, fontSize: 14,
        fontWeight: FontWeight.w600, color: primary,
      ),
      labelMedium: TextStyle(
        fontFamily: _fontFamily, fontSize: 12,
        fontWeight: FontWeight.w500, color: secondary,
      ),
    );
  }

  // ── Category Color Helper ─────────────────────────────────────────────────
  static Color categoryColor(String category) {
    switch (category) {
      case 'أسماء الجلال':     return AppColors.jalalColor;
      case 'أسماء الجمال':     return AppColors.jamalColor;
      case 'أسماء الكمال':     return AppColors.kamalColor;
      case 'أسماء الوحدانية':  return AppColors.wahdaniyaColor;
      default:                 return AppColors.greenMed;
    }
  }
}
