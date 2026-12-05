import 'package:flutter/material.dart';

class AppTheme {
  // Primary palette colors
  static const Color background = Color(0xFFFFF8FB);
  static const Color primary = Color(0xFFD94F70);
  static const Color secondary = Color(0xFF8E4A8A);
  static const Color accent = Color(0xFFB84C65);
  static const Color darkText = Color(0xFF30232B);
  static const Color card = Colors.white;

  static final ThemeData lightTheme = ThemeData(
    colorScheme: const ColorScheme.light(
      primary: primary,
      secondary: secondary,
      background: background,
      surface: card,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onBackground: darkText,
      onSurface: darkText,
    ),
    scaffoldBackgroundColor: background,
    useMaterial3: true,
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
        color: darkText,
      ),
      bodyMedium: TextStyle(
        fontFamily: 'Inter',
        color: darkText,
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
    ),
    cardTheme: CardTheme(
      color: card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      margin: const EdgeInsets.all(8),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(double.infinity, 48),
      ),
    ),
  );
}
