import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const primary = Color(0xFFAF101A);
  static const primaryContainer = Color(0xFFD32F2F);
  static const secondary = Color(0xFF795900);
  static const secondaryContainer = Color(0xFFFEC330);
  static const tertiary = Color(0xFF016619);
  
  // Surface Colors
  static const surface = Color(0xFFFCF9F8);
  static const surfaceContainerLow = Color(0xFFF6F3F2);
  static const surfaceContainer = Color(0xFFF0EDED);
  static const surfaceContainerHigh = Color(0xFFEAE7E7);
  static const surfaceContainerHighest = Color(0xFFE5E2E1);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  
  // Text Colors
  static const onSurface = Color(0xFF1B1C1C);
  static const onPrimary = Color(0xFFFFFFFF);
  
  // Outline
  static const outlineVariant = Color(0xFFE4BEBA);

  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.interTextTheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primary,
        primaryContainer: primaryContainer,
        secondary: secondary,
        secondaryContainer: secondaryContainer,
        tertiary: tertiary,
        surface: surface,
        onSurface: onSurface,
        onPrimary: onPrimary,
        outlineVariant: outlineVariant,
      ),
      scaffoldBackgroundColor: surface,
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.inter(
          fontSize: 56,
          fontWeight: FontWeight.bold,
          color: onSurface,
        ), // The Pulse
        headlineLarge: GoogleFonts.inter(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ), // The Command
        titleLarge: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: onSurface,
        ), // The Label
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.normal,
          color: onSurface,
        ), // The Record
        labelMedium: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.6,
          color: onSurface,
        ).copyWith(
          // Simulate uppercase via text transform in usage, or assume uppercase strings
        ),
      ),
      // Minimal app bar without borders
      appBarTheme: const AppBarTheme(
        backgroundColor: surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: onSurface),
        titleTextStyle: TextStyle(
          color: onSurface,
          fontSize: 32,
          fontWeight: FontWeight.w600,
          fontFamily: 'Inter',
        ),
      ),
      // Glass & Gradient rules implemented locally per component
    );
  }
}
