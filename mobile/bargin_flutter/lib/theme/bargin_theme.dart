import 'package:flutter/material.dart';

/// Design tokens & theme configuration for the Bargin Curated Digital Sanctuary.
class BarginColors {
  BarginColors._();

  // Surfaces & Backgrounds
  static const Color bgPrimary = Color(0xFFF4FAFA);
  static const Color bgSecondary = Color(0xFFE6F4F3);
  static const Color bgTertiary = Color(0xFFD8ECE9);
  static const Color bgCard = Color(0xFFFFFFFF);
  static const Color bgCardSubtle = Color(0xFFF8FCFB);

  // Dark Teal Sanctuary Surfaces
  static const Color bgDark = Color(0xFF0E6760);
  static const Color bgDarkSurface = Color(0xFF0A4B46);
  static const Color bgDarkAccent = Color(0xFF156B6B);
  static const Color bgDarkDeep = Color(0xFF0A3E3A);

  // Primary Brand Accents
  static const Color primary = Color(0xFF0E6760);
  static const Color primaryLight = Color(0xFF17A296);
  static const Color primaryHover = Color(0xFF128379);
  static const Color mintGlow = Color(0xFF9EEFE8);

  // Warm Gold / Amber Accents
  static const Color accentGold = Color(0xFFF59E0B);
  static const Color accentGoldBg = Color(0xFFFEF3C7);
  static const Color accentGoldBorder = Color(0xFFFDE68A);
  static const Color accentGoldText = Color(0xFF92400E);

  // Text Tokens
  static const Color textPrimary = Color(0xFF0A2E2C);
  static const Color textSecondary = Color(0xFF4A6B68);
  static const Color textMuted = Color(0xFF789592);
  static const Color textInverse = Color(0xFFFFFFFF);
  static const Color textInverseMuted = Color(0xFFB8E2DF);

  // Border Tokens
  static const Color borderColor = Color(0xFFD0E8E6);
  static const Color borderLight = Color(0xFFE5F3F1);
  static const Color borderDark = Color(0xFF156B6B);
}

class BarginTheme {
  BarginTheme._();

  static const String sansEn = 'Manrope';
  static const String serifEn = 'PlayfairDisplay';
  static const String fontFa = 'Vazirmatn';

  static String uiFont(bool isFa) => isFa ? fontFa : sansEn;
  static String editorialFont(bool isFa) => isFa ? fontFa : serifEn;

  static TextStyle editorialStyle(
    bool isFa, {
    double fontSize = 20,
    FontWeight fontWeight = FontWeight.w800,
    Color color = BarginColors.primary,
    double? height,
    double? letterSpacing,
    FontStyle fontStyle = FontStyle.normal,
  }) {
    return TextStyle(
      fontFamily: editorialFont(isFa),
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: isFa ? 0 : letterSpacing,
      fontStyle: isFa ? FontStyle.normal : fontStyle,
    );
  }

  static ThemeData light({bool isRtl = false}) {
    final activeFont = uiFont(isRtl);
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: activeFont,
      scaffoldBackgroundColor: BarginColors.bgPrimary,
      colorScheme: ColorScheme.fromSeed(
        seedColor: BarginColors.primary,
        primary: BarginColors.primary,
        secondary: BarginColors.primaryLight,
        surface: BarginColors.bgCard,
        onPrimary: Colors.white,
        onSurface: BarginColors.textPrimary,
      ),
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(
        fontFamily: activeFont,
        bodyColor: BarginColors.textPrimary,
        displayColor: BarginColors.primary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: BarginColors.textPrimary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: BarginColors.bgDarkSurface,
        contentTextStyle: TextStyle(
          fontFamily: activeFont,
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static List<BoxShadow> get softShadow => [
        BoxShadow(
          color: BarginColors.primary.withValues(alpha: 0.06),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: BarginColors.primary.withValues(alpha: 0.03),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ];

  static List<BoxShadow> get elevatedDarkShadow => [
        BoxShadow(
          color: BarginColors.bgDarkDeep.withValues(alpha: 0.24),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
      ];

  static List<BoxShadow> get bookShadow => [
        BoxShadow(
          color: BarginColors.textPrimary.withValues(alpha: 0.30),
          blurRadius: 14,
          offset: const Offset(-3, 6),
        ),
      ];
}
