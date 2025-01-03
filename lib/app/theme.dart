import 'package:flutter/material.dart';

class AppTheme {
  // Brand Colors
  static const primaryColor = Color(0xFF1A237E); // Dark Blue
  static const secondaryColor = Color(0xFF4CAF50); // Green
  static const backgroundColor = Color(0xFFFFFFFF); // White
  static const textColor = Color(0xFF212121); // Dark
  static const accentColor = Color(0xFFBBDEFB); // Light Blue

  static final ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: backgroundColor,
    ),
    scaffoldBackgroundColor: backgroundColor,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: textColor),
      bodyMedium: TextStyle(color: textColor),
    ),
    useMaterial3: true,
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.dark(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: Colors.grey[900]!,
    ),
    useMaterial3: true,
  );
}
