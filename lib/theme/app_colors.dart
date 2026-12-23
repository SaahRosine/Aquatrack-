import 'package:flutter/material.dart';

enum AppAccent { ocean, emerald, teal, amber }

class AppColors {
  static Color accentColor(AppAccent accent) {
    switch (accent) {
      case AppAccent.ocean:
        return const Color(0xFF0284C7);
      case AppAccent.emerald:
        return const Color(0xFF059669);
      case AppAccent.teal:
        return const Color(0xFF0D9488);
      case AppAccent.amber:
        return const Color(0xFFD97706);
    }
  }

  static ThemeData buildTheme({required bool isDark, required AppAccent accent}) {
    final primary = accentColor(accent);
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: primary,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: isDark ? const Color(0xFF0F172A) : const Color(0xFFF4F7FA),
      cardTheme: CardThemeData(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: isDark ? Colors.white12 : Colors.black12),
        ),
      ),
    );
  }
}