import 'package:flutter/material.dart';

/// Brand colors — matched to the RightRoute web PoC's CSS variables.
class RRColors {
  static const primary = Color(0xFF6F2AA5);
  static const primaryDark = Color(0xFF4E1C77);
  static const bg = Color(0xFFFBF8FC);
  static const card = Color(0xFFFFFFFF);
  static const ink = Color(0xFF2A2230);
  static const muted = Color(0xFF8B808F);

  static const ok = Color(0xFF17803D);
  static const okBg = Color(0xFFE4F6EA);
  static const blue = Color(0xFF1D5FBF);
  static const blueBg = Color(0xFFE7EFFC);
  static const danger = Color(0xFFB3261E);
  static const dangerBg = Color(0xFFFBE7E5);
}

ThemeData rightRouteTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: RRColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: RRColors.primary,
      primary: RRColors.primary,
      background: RRColors.bg,
    ),
    fontFamily: 'Cairo', // add assets/fonts/Cairo-*.ttf and register below if desired
    appBarTheme: const AppBarTheme(
      backgroundColor: RRColors.card,
      foregroundColor: RRColors.ink,
      elevation: 0,
      centerTitle: false,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: RRColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
      ),
    ),
  );
}
