import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bg = Color(0xFF0F0F14);
  static const bgCard = Color(0xFF1D1D2A);
  static const bgCardDark = Color(0xFF1A1A24);
  static const bgCardPurple = Color(0xFF1A1A2E);
  static const bgCardPink = Color(0xFF1A0A1E);
  static const bgCardGreen = Color(0xFF0A1A0A);
  static const bgCardAmber = Color(0xFF1A1200);
  static const bgCardRed = Color(0xFF1A0808);
  static const border = Color(0xFF2A2A3A);
  static const borderPurple = Color(0xFF534AB7);
  static const borderPink = Color(0xFF72243E);
  static const borderGreen = Color(0xFF3B6D11);
  static const borderAmber = Color(0xFF633806);
  static const borderRed = Color(0xFF791F1F);
  static const purple = Color(0xFF7F77DD);
  static const purpleLight = Color(0xFFAFA9EC);
  static const purpleDark = Color(0xFF534AB7);
  static const pink = Color(0xFFD4537E);
  static const pinkDark = Color(0xFF72243E);
  static const green = Color(0xFF1D9E75);
  static const amber = Color(0xFFEF9F27);
  static const red = Color(0xFFE24B4A);
  static const teal = Color(0xFF5DCAA5);
  static const gold = Color(0xFFFAC775);
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFD3D1C7);
  static const textMuted = Color(0xFF888780);
  static const textFaint = Color(0xFF5F5E5A);
  static const textDim = Color(0xFF444441);
}

class AppTheme {
  static ThemeData get darkTheme {
    final base = ThemeData.dark();
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.bg,
      primaryColor: AppColors.purple,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.purple,
        secondary: AppColors.pink,
        surface: AppColors.bgCard,
        error: AppColors.red,
      ),
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.textSecondary,
        displayColor: AppColors.textPrimary,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textSecondary),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.purple,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle:
              GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgCard,
        hintStyle: GoogleFonts.inter(color: AppColors.textDim, fontSize: 13),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border, width: 0.5)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColors.borderPurple, width: 1)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }
}
