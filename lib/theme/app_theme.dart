import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color background = Color(0xFF1A1A2E);
  static const Color accent = Color(0xFF6C63FF);
  static const Color accentDark = Color(0xFF4B4ACF);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color cardSurface = Color(0xFF2A2A3D);
  static const Color textSecondary = Color(0xFF8E8E93);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.transparent, // Background handled by wrapper
      canvasColor: Colors.transparent, // Force transparent canvas
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      primaryColor: AppColors.accent,
      textTheme: GoogleFonts.poppinsTextTheme().apply(
        bodyColor: AppColors.textWhite,
        displayColor: AppColors.textWhite,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accent,
          foregroundColor: AppColors.textWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.accent,
        secondary: AppColors.accentDark,
        surface: AppColors.cardSurface,
        background: AppColors.background,
      ),
    );
  }
}
