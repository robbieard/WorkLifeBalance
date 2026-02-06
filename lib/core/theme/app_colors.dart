import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color metallicGold = Color(0xFFD4AF37);
  static const Color brightGold = Color(0xFFFFD700);
  static const Color primaryBlack = Color(0xFF000000);
  static const Color pureWhite = Color(0xFFFFFFFF);

  // Background Colors
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color cardBackground = Color(0xFF2C2C2C);

  // Text Colors
  static const Color textPrimary = Color(0xFFE0E0E0);
  static const Color textSecondary = Color(0xFFA0A0A0);
  static const Color textTertiary = Color(0xFF606060);

  // Functional Colors
  static const Color error = Color(0xFFCF6679);
  static const Color border = Color(0xFF404040);
  static const Color divider = Color(0xFF404040);
  static const Color info = Color(0xFF2196F3);
  static const Color warning = Color(0xFFFFC107);
  static const Color shadowGold = Color(0x40D4AF37); // Gold with opacity

  // Gradients
  static const LinearGradient goldGradient = LinearGradient(
    colors: [metallicGold, brightGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [backgroundDark, surfaceDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}