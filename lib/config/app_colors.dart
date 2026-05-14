import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF5B67CA);
  static const Color secondary = Color(0xFFF4B740);
  static const Color success = Color(0xFF4CAF50);
  static const Color danger = Color(0xFFE53935);

  static const Color lightBackground = Color(0xFFF8F9FB);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);

  static const Color lightTextPrimary = Color(0xFF1C1E21);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightDivider = Color(0xFFE5E7EB);

  static const Color darkBackground = Color(0xFF121826);
  static const Color darkSurface = Color(0xFF1A2238);
  static const Color darkCard = Color(0xFF1F2A44);

  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);
  static const Color darkDivider = Color(0xFF2E3A59);

  static const Color progressLow = Color(0xFFEF5350);
  static const Color progressMedium = Color(0xFFFFA726);
  static const Color progressHigh = Color(0xFF66BB6A);

  static const Color shadowLight = Color(0x14000000);
  static const Color shadowDark = Color(0x33000000);

  static const LinearGradient warmCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFE5C4), Color(0xFFFFD1D1), Color(0xFFE0E5FF)],
  );

  static const LinearGradient darkCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3A3A55), Color(0xFF2B2B40)],
  );

  static const LinearGradient blueButtonGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF6AA5FF), Color(0xFF6A8EFF)],
  );
}
