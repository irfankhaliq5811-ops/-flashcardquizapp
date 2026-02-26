import 'package:flutter/material.dart';

class AppTheme {
  // Brand Colors
  static const Color primaryStatusColor = Color(0xFF6C63FF);
  static const Color secondaryColor = Color(0xFF00C9B1);
  static const Color backgroundLight = Color(0xFFF7F9FC);
  static const Color cardLight = Colors.white;
  static const Color textDark = Color(0xFF1E1E2C);
  static const Color textLight = Color(0xFF8C9DB5);
  static const Color accentGrape = Color(0xFF845EC2);

  // Gradient Backgrounds
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryStatusColor, accentGrape],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Colors.white, Color(0xFFFAFBFE)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundLight,
      primaryColor: primaryStatusColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryStatusColor,
        surface: backgroundLight,
        primary: primaryStatusColor,
        secondary: secondaryColor,
      ),
      fontFamily:
          'Inter', // We can use system default until we add custom fonts
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: textDark),
        titleTextStyle: TextStyle(
          color: textDark,
          fontSize: 22,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.5,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: primaryStatusColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryStatusColor, width: 2),
        ),
        labelStyle: TextStyle(color: Colors.grey.shade500),
      ),
    );
  }
}
