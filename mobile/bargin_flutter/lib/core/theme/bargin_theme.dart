import 'package:flutter/material.dart';
import 'bargin_colors.dart';

export 'bargin_colors.dart';

/// Typography, Material 3 theme, and elevation tokens for Bargin.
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
