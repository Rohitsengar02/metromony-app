import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color accent = Color(0xFFD1FF4D); // Lime green
  static const Color background = Color(0xFF0C0C0E); // Very dark gray/black
  static const Color cardBg = Color(0xFF16161A); // Slightly lighter dark gray
  static const Color border = Color(0xFF24242B);
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFF8A8A93);
  static const Color textDark = Color(0xFF121214);
}

ThemeData getDarkTheme() {
  final baseTheme = ThemeData.dark();
  return baseTheme.copyWith(
    scaffoldBackgroundColor: AppColors.background,
    cardColor: AppColors.cardBg,
    primaryColor: AppColors.accent,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.accent,
      surface: AppColors.cardBg,
    ),
    textTheme: GoogleFonts.outfitTextTheme(baseTheme.textTheme).copyWith(
      displayLarge: GoogleFonts.outfit(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
        height: 1.2,
      ),
      displayMedium: GoogleFonts.outfit(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      bodyLarge: GoogleFonts.outfit(
        fontSize: 16,
        color: AppColors.textSecondary,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.outfit(
        fontSize: 14,
        color: AppColors.textSecondary,
      ),
    ),
  );
}
