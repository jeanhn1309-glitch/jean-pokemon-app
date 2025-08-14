import 'package:flutter/material.dart';

class AppTheme {
  // Pokémon-inspired colors
  static const Color primaryRed = Color(0xFFDC143C);
  static const Color primaryBlue = Color(0xFF1E90FF);
  static const Color backgroundGray = Color(0xFFF5F5F5);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF2C3E50);
  static const Color textLight = Color(0xFF7F8C8D);
  
  // Type colors
  static const Map<String, Color> typeColors = {
    'normal': Color(0xFFA8A878),
    'fire': Color(0xFFF08030),
    'water': Color(0xFF6890F0),
    'electric': Color(0xFFF8D030),
    'grass': Color(0xFF78C850),
    'ice': Color(0xFF98D8D8),
    'fighting': Color(0xFFC03028),
    'poison': Color(0xFFA040A0),
    'ground': Color(0xFFE0C068),
    'flying': Color(0xFFA890F0),
    'psychic': Color(0xFFF85888),
    'bug': Color(0xFFA8B820),
    'rock': Color(0xFFB8A038),
    'ghost': Color(0xFF705898),
    'dragon': Color(0xFF7038F8),
    'dark': Color(0xFF705848),
    'steel': Color(0xFFB8B8D0),
    'fairy': Color(0xFFEE99AC),
  };

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: false, // Disable Material 3 for better performance
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryRed,
        brightness: Brightness.light,
        primary: primaryRed,
        secondary: primaryBlue,
        surface: backgroundGray,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: textDark,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryRed,
        foregroundColor: Colors.white,
        elevation: 0, // No shadow
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 18, // Reduced font size
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      cardTheme: const CardThemeData(
        color: cardWhite,
        elevation: 0, // No shadow for better performance
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)), // Reduced radius
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryRed,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8), // Reduced padding
          elevation: 0, // No shadow
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(4)), // Reduced radius
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4), // Reduced radius
          borderSide: const BorderSide(color: Colors.grey), // Simplified border
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4), // Reduced radius
          borderSide: const BorderSide(color: Colors.grey), // Simplified border
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4), // Reduced radius
          borderSide: const BorderSide(color: primaryRed, width: 1), // Reduced width
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 24, // Reduced font size
          fontWeight: FontWeight.bold,
          color: textDark,
        ),
        headlineMedium: TextStyle(
          fontSize: 20, // Reduced font size
          fontWeight: FontWeight.bold,
          color: textDark,
        ),
        headlineSmall: TextStyle(
          fontSize: 16, // Reduced font size
          fontWeight: FontWeight.w600,
          color: textDark,
        ),
        bodyLarge: TextStyle(
          fontSize: 14, // Reduced font size
          color: textDark,
        ),
        bodyMedium: TextStyle(
          fontSize: 12, // Reduced font size
          color: textDark,
        ),
        bodySmall: TextStyle(
          fontSize: 10, // Reduced font size
          color: textLight,
        ),
      ),
      // Disable animations for better performance
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }

  static Color getTypeColor(String type) {
    return typeColors[type.toLowerCase()] ?? typeColors['normal']!;
  }
}
