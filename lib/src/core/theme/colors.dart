import 'package:flutter/material.dart';

class ForestTheme {
  static const Color darkGreen = Color(0xFF1B3022);
  static const Color mossGreen = Color(0xFF395144);
  static const Color earthBrown = Color(0xFF4E3629);
  static const Color goldAccent = Color(0xFFD4AF37);
  static const Color lightSylvan = Color(0xFFECF0F1);
  static const Color alertRed = Color(0xFF8B0000);

  static ThemeData get themeData {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: darkGreen,
      scaffoldBackgroundColor: darkGreen,
      colorScheme: ColorScheme.fromSeed(
        seedColor: darkGreen,
        primary: darkGreen,
        secondary: goldAccent,
        surface: mossGreen,
        brightness: Brightness.dark,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(color: goldAccent, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: lightSylvan),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: mossGreen,
          foregroundColor: goldAccent,
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
