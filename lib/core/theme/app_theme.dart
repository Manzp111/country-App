import 'package:flutter/material.dart';

class AppTheme {
  // Figma Colors
  static const Color primaryColor = Color(0xFF121417);
  static const Color secondaryColor = Color(0xFF61758A);
  static const Color backgroundColor = Color(0xFFFFFFFF);
  static const Color borderColor = Color(0xFFF0F2F5);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      fontFamily: 'Plus Jakarta Sans',
      
      // Standardizing the AppBar
      appBarTheme: const AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: primaryColor,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: 'Plus Jakarta Sans',
        ),
        iconTheme: IconThemeData(color: primaryColor),
      ),

      // Standardizing Text
      textTheme: const TextTheme(
        displayLarge: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
        bodyLarge: TextStyle(color: primaryColor),
        bodyMedium: TextStyle(color: secondaryColor),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: Colors.white,
      scaffoldBackgroundColor: const Color(0xFF121417),
      fontFamily: 'Plus Jakarta Sans',
      
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF121417),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w700,
          fontFamily: 'Plus Jakarta Sans',
        ),
      ),
    );
  }
}