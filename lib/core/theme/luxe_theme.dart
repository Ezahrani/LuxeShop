import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LuxeTheme {
  static final _baseTextTheme = GoogleFonts.manropeTextTheme();

  static final ColorScheme _colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF181A1F),
    background: const Color(0xFFF5F5F7),
    primary: const Color(0xFF181A1F),
    secondary: const Color(0xFF9C6C3E),
  );

  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: _colorScheme,
      scaffoldBackgroundColor: _colorScheme.background,
      textTheme: _baseTextTheme.copyWith(
        headlineSmall: _baseTextTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: _colorScheme.onBackground,
          letterSpacing: -0.5,
        ),
        titleMedium: _baseTextTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
          color: _colorScheme.onBackground,
        ),
        bodyMedium: _baseTextTheme.bodyMedium?.copyWith(
          color: _colorScheme.onBackground,
        ),
        bodySmall: _baseTextTheme.bodySmall?.copyWith(
          color: _colorScheme.onSurfaceVariant,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: Colors.black,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFFF0F1F3),
        selectedColor: _colorScheme.primary,
        secondaryLabelStyle: const TextStyle(color: Colors.white),
        labelStyle: TextStyle(color: _colorScheme.onSurfaceVariant),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: _colorScheme.primary,
        unselectedItemColor: _colorScheme.onSurfaceVariant,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      visualDensity: VisualDensity.adaptivePlatformDensity,
    );
  }
}
