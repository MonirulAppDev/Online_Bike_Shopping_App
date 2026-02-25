import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color background = Color(0xFF12141C);
  static const Color surface = Color(0xFF1C1F2E);
  static const Color surfaceLight = Color(0xFF222639);
  static const Color cardDark = Color(0xFF191B28);
  static const Color accentBlue = Color(0xFF2979FF);
  static const Color accentBlueDark = Color(0xFF1565C0);
  static const Color accentBlueLight = Color(0xFF448AFF);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0BEC5);
  static const Color textMuted = Color(0xFF607D8B);
  static const Color priceColor = Color(0xFF29B6F6);
  static const Color divider = Color(0xFF263040);
  static const Color favoriteRed = Color(0xFFEF5350);
  static const Color success = Color(0xFF4CAF50);
  static const Color gradientStart = Color(0xFF0D47A1);
  static const Color gradientEnd = Color(0xFF1E88E5);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0D47A1), Color(0xFF1E88E5), Color(0xFF42A5F5)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1C1F2E), Color(0xFF222639)],
  );
}
