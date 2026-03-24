import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class SBColors {
  static const primary = Color(0xFF1A2B4A);
  static const accent = Color(0xFF00C853);
  static const background = Color(0xFFF5F7FA);
  static const surface = Color(0xFFFFFFFF);
  static const error = Color(0xFFFF3B30);
  static const text = Color(0xFF1A1A1A);
  static const textSecondary = Color(0xFF6B7280);
}

abstract final class SBTheme {
  static ThemeData get light {
    final textTheme = GoogleFonts.interTextTheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: SBColors.primary,
        primary: SBColors.primary,
        secondary: SBColors.accent,
        surface: SBColors.surface,
        error: SBColors.error,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: SBColors.background,
      textTheme: textTheme.copyWith(
        displayLarge: textTheme.displayLarge?.copyWith(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: SBColors.text,
        ),
        headlineLarge: textTheme.headlineLarge?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: SBColors.text,
        ),
        headlineMedium: textTheme.headlineMedium?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: SBColors.text,
        ),
        bodyLarge: textTheme.bodyLarge?.copyWith(
          fontSize: 16,
          color: SBColors.text,
        ),
        bodyMedium: textTheme.bodyMedium?.copyWith(
          fontSize: 14,
          color: SBColors.text,
        ),
        bodySmall: textTheme.bodySmall?.copyWith(
          fontSize: 12,
          color: SBColors.textSecondary,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: SBColors.surface,
        foregroundColor: SBColors.text,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: SBColors.text,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: SBColors.primary,
          foregroundColor: SBColors.surface,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: SBColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: SBColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: SBColors.textSecondary.withAlpha(51)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: SBColors.textSecondary.withAlpha(51)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: SBColors.primary, width: 2),
        ),
      ),
    );
  }
}
