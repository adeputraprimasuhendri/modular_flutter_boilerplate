import 'package:flutter/material.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryContainer = Color(0xFFD1E4FF);
  static const Color secondary = Color(0xFF535F70);
  static const Color secondaryContainer = Color(0xFFD7E3F7);
  static const Color tertiary = Color(0xFF6B5778);
  static const Color tertiaryContainer = Color(0xFFF2DAFF);

  // Neutral Colors
  static const Color background = Color(0xFFFDFBFF);
  static const Color surface = Color(0xFFFDFBFF);
  static const Color error = Color(0xFFBA1A1A);

  // Light Color Scheme
  static final ColorScheme lightColorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: Brightness.light,
  ).copyWith(
    primary: primary,
    onPrimary: Colors.white,
    primaryContainer: primaryContainer,
    onPrimaryContainer: const Color(0xFF001B3E),
    secondary: secondary,
    onSecondary: Colors.white,
    secondaryContainer: secondaryContainer,
    onSecondaryContainer: const Color(0xFF101C2B),
    error: error,
    onError: Colors.white,
    surface: surface,
    onSurface: const Color(0xFF1A1C1E),
  );

  // Dark Color Scheme
  static final ColorScheme darkColorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: Brightness.dark,
  ).copyWith(
    primary: const Color(0xFFA6C8FF),
    onPrimary: const Color(0xFF003061),
    primaryContainer: const Color(0xFF004689),
    onPrimaryContainer: const Color(0xFFD1E4FF),
    secondary: const Color(0xFFBBC7DB),
    onSecondary: const Color(0xFF253140),
    secondaryContainer: const Color(0xFF3B4858),
    onSecondaryContainer: const Color(0xFFD7E3F7),
    error: const Color(0xFFFFB4AB),
    onError: const Color(0xFF690005),
    surface: const Color(0xFF1A1C1E),
    onSurface: const Color(0xFFE2E2E6),
  );
}
