import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Visual identity: THE DIGITAL ARCHITECTURE.
/// Obsidian black, warm white, metallic silver, restrained electric blue,
/// and subtle iridescent architectural surfaces.
class ArchitectureColors {
  const ArchitectureColors._();

  static const Color obsidian = Color(0xFF040406);
  static const Color obsidianElevated = Color(0xFF08090D);
  static const Color iridescentSurface = Color(0xFF0F1119);
  static const Color iridescentHighlight = Color(0xFF161925);

  static const Color warmWhite = Color(0xFFF4F2ED);
  static const Color metallicSilver = Color(0xFF9BA1AE);
  static const Color mutedSteel = Color(0xFF565D6B);

  static const Color electricBlue = Color(0xFF2E6BFF);
  static const Color electricBlueSoft = Color(0xFF7CA7FF);
  static const Color coolSilverTint = Color(0xFFC8D3E6);

  static const Color hairline = Color(0x18FFFFFF);
  static const Color hairlineBright = Color(0x33FFFFFF);
  static const Color gridLine = Color(0x0BFFFFFF);
}

class DigitalArchitectureTheme {
  const DigitalArchitectureTheme._();

  static ThemeData get theme {
    final base = GoogleFonts.interTextTheme(ThemeData.dark().textTheme);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ArchitectureColors.obsidian,
      colorScheme: const ColorScheme.dark(
        primary: ArchitectureColors.electricBlue,
        secondary: ArchitectureColors.coolSilverTint,
        surface: ArchitectureColors.iridescentSurface,
        onPrimary: ArchitectureColors.warmWhite,
        onSecondary: ArchitectureColors.obsidian,
        onSurface: ArchitectureColors.warmWhite,
      ),
      textTheme: base.copyWith(
        displayLarge: GoogleFonts.syne(
          color: ArchitectureColors.warmWhite,
          fontWeight: FontWeight.w700,
          letterSpacing: -2.4,
          height: 0.94,
        ),
        displayMedium: GoogleFonts.syne(
          color: ArchitectureColors.warmWhite,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.6,
          height: 1.0,
        ),
        displaySmall: GoogleFonts.syne(
          color: ArchitectureColors.warmWhite,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.9,
          height: 1.08,
        ),
        headlineMedium: GoogleFonts.syne(
          color: ArchitectureColors.warmWhite,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.5,
        ),
        titleLarge: GoogleFonts.inter(
          color: ArchitectureColors.warmWhite,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.2,
        ),
        bodyLarge: GoogleFonts.inter(
          color: ArchitectureColors.metallicSilver,
          fontWeight: FontWeight.w400,
          height: 1.68,
        ),
        bodyMedium: GoogleFonts.inter(
          color: ArchitectureColors.metallicSilver,
          fontWeight: FontWeight.w400,
          height: 1.55,
        ),
        labelLarge: GoogleFonts.jetBrainsMono(
          color: ArchitectureColors.warmWhite,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.6,
        ),
        labelSmall: GoogleFonts.jetBrainsMono(
          color: ArchitectureColors.mutedSteel,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.8,
        ),
      ),
      dividerColor: ArchitectureColors.hairline,
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(
          ArchitectureColors.metallicSilver.withValues(alpha: 0.22),
        ),
        thickness: WidgetStateProperty.all(3),
        radius: const Radius.circular(2),
      ),
    );
  }
}
