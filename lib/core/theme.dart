
import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF10131C);
  static const Color card = Color(0xFF1D2330);
  static const Color accent = Color(0xFFFFC107);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        brightness: Brightness.dark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: Colors.white,
      ),
    );
  }
}
