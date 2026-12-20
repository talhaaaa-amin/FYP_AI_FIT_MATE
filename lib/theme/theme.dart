import "package:flutter/material.dart";

abstract final class FitMateColors {
  static const canvas = Color(0xFF07090F);
  static const surface = Color(0xFF0E131F);
  static const surfaceRaised = Color(0xFF131A2A);
  static const border = Color(0xFF263145);
  static const textPrimary = Color(0xFFF8FAFC);
  static const textSecondary = Color(0xFFCBD5E1);
  static const textMuted = Color(0xFF9BAABD);
  static const accent = Color(0xFFCDFF00);
  static const accentSecondary = Color(0xFF38BDF8);
}

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  scaffoldBackgroundColor: FitMateColors.canvas,
  colorScheme: const ColorScheme.dark(
    primary: FitMateColors.accent,
    onPrimary: FitMateColors.canvas,
    secondary: FitMateColors.accentSecondary,
    onSecondary: FitMateColors.canvas,
    surface: FitMateColors.surface,
    onSurface: FitMateColors.textPrimary,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: FitMateColors.canvas,
    foregroundColor: FitMateColors.textPrimary,
    surfaceTintColor: Colors.transparent,
    elevation: 0,
  ),
  cardTheme: CardThemeData(
    color: FitMateColors.surface,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    margin: EdgeInsets.zero,
  ),
  dividerTheme: const DividerThemeData(
    color: FitMateColors.border,
    thickness: 1,
    space: 1,
  ),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: FitMateColors.textPrimary),
    bodyMedium: TextStyle(color: FitMateColors.textSecondary),
    bodySmall: TextStyle(color: FitMateColors.textMuted),
    titleLarge: TextStyle(color: FitMateColors.textPrimary),
    titleMedium: TextStyle(color: FitMateColors.textPrimary),
    titleSmall: TextStyle(color: FitMateColors.textSecondary),
  ),
);

ThemeData lightMode = ThemeData(brightness: Brightness.light);
