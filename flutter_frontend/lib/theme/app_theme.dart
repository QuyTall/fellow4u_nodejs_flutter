// lib/theme/app_theme.dart
import 'package:flutter/material.dart';

class AppColors {
  static const Color primary     = Color(0xFF1D9E75);
  static const Color primaryDark = Color(0xFF157A5A);
  static const Color tealLight   = Color(0xFFE8FAF6);
  static const Color background  = Color(0xFFF5F5F5);
  static const Color textDark    = Color(0xFF1A1A1A);
  static const Color textGrey    = Color(0xFF888780);
  static const Color textLight   = Color(0xFFBBBBBB);
  static const Color divider     = Color(0xFFE5E5E5);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
    primaryColor: AppColors.primary,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, primary: AppColors.primary),
    fontFamily: 'Roboto',
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        minimumSize: const Size(double.infinity, 50),
        elevation: 0,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey.shade300)),
      focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
      hintStyle: const TextStyle(color: AppColors.textLight, fontSize: 14),
    ),
    useMaterial3: false,
  );
}
