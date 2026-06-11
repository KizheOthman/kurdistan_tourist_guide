import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryOrange = Color(0xFFE65100);
  static const Color lightOrange = Color(0xFFFF9800);
  static const Color accentOrange = Color(0xFFFFB74D);
  static const Color backgroundCream = Color(0xFFFFF8F0);
  static const Color textDark = Color(0xFF212121);
  static const Color textGrey = Color(0xFF757575);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryOrange,
      primary: primaryOrange,
      secondary: lightOrange,
      surface: backgroundCream,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryOrange,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      selectedItemColor: primaryOrange,
      unselectedItemColor: Colors.grey,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      elevation: 10,
    ),
    cardTheme: CardThemeData(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
    ),
    scaffoldBackgroundColor: backgroundCream,
  );
}