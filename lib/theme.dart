import 'package:flutter/material.dart';

class AppTheme {
  static const primaryColor = Color(0xFF003D7C);
  static const secondaryColor = Color(0xFFFBB03B);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        secondary: secondaryColor,
      ),
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontWeight: FontWeight.w900, fontSize: 48, color: primaryColor),
        displayMedium: TextStyle(fontWeight: FontWeight.bold, fontSize: 32, color: primaryColor),
        titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        bodyLarge: TextStyle(fontSize: 18, color: Colors.black87),
      ),
    );
  }
}
