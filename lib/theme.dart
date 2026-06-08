// lib/theme.dart

import 'package:flutter/material.dart';

class AppColors {
  static const Color background   = Color(0xFF121212);
  static const Color surface      = Color(0xFF1E1E1E);
  static const Color surfaceAlt   = Color(0xFF252525);
  static const Color accent       = Color(0xFFFF6B00);
  static const Color accentDim    = Color(0x33FF6B00);
  static const Color textPrimary  = Color(0xFFEEEEEE);
  static const Color textSecond   = Color(0xFF9E9E9E);
  static const Color divider      = Color(0xFF2C2C2C);
  static const Color success      = Color(0xFF4CAF50);
  static const Color cardBorder   = Color(0xFF2A2A2A);
}

class AppTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        primaryColor: AppColors.accent,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          surface: AppColors.surface,
          onSurface: AppColors.textPrimary,
        ),
        fontFamily: 'RobotoMono',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.background,
          elevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: AppColors.textPrimary),
          titleTextStyle: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            textStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
        ),
        dividerColor: AppColors.divider,
      );
}
