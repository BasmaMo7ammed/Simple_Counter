import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFFF8F5F0);
  static const Color primary = Color(0xFF22243A);
  static const Color coral = Color(0xFFFF765E);
  static const Color coralLight = Color(0xFFFFE3DC);
  static const Color textLight = Color(0xFF92929E);
  static const Color white = Colors.white;
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.coral,
        primary: AppColors.coral,
      ),
      fontFamily: 'Roboto',
    );
  }
}
