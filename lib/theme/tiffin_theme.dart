import 'package:flutter/material.dart';

class TiffinTheme {
  static const Color bgCanvas = Color(0xFFFAF8F5);
  static const Color bgSurface = Color(0xFFFFFFFF);
  static const Color bgSubtle = Color(0xFFF3EFE9);
  static const Color bgInset = Color(0xFFEBE5DC);

  static const Color inkPrimary = Color(0xFF1C1917);
  static const Color inkSecondary = Color(0xFF57534E);
  static const Color inkMuted = Color(0xFF78716C);

  static const Color brand = Color(0xFFD94E1F);
  static const Color brandHover = Color(0xFFBE3F15);
  static const Color brandSoft = Color(0xFFFFF1EB);

  static const Color ok = Color(0xFF15803D);
  static const Color okSoft = Color(0xFFECFDF3);

  static const Color warn = Color(0xFFB45309);
  static const Color warnSoft = Color(0xFFFEF6E7);

  static const Color danger = Color(0xFFDC2626);
  static const Color dangerSoft = Color(0xFFFEF2F2);

  static const Color border = Color(0xFFE6DFD5);
  static const Color borderStrong = Color(0xFFCFC5B7);

  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: bgCanvas,
      primaryColor: brand,
      colorScheme: ColorScheme.light(
        primary: brand,
        secondary: brandHover,
        surface: bgSurface,
        error: danger,
      ),
      fontFamily: 'Plus Jakarta Sans',
      cardTheme: CardTheme(
        color: bgSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: border),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: brand,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48), // 48px min height
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
