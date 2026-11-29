import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens and theme configuration for Paras Laxkar's portfolio.
class AppColors {
  const AppColors._();

  static const Color background = Color(0xFF050505);
  static const Color backgroundElevated = Color(0xFF0B0B0F);
  static const Color surface = Color(0xFF101016);
  static const Color surfaceBright = Color(0xFF171720);

  static const Color textPrimary = Color(0xFFF5F5F7);
  static const Color textSecondary = Color(0xFFA1A1AA);
  static const Color textMuted = Color(0xFF63636E);

  static const Color electricBlue = Color(0xFF2979FF);
  static const Color electricBlueLight = Color(0xFF60A5FA);
  static const Color violet = Color(0xFF7C3AED);
  static const Color violetLight = Color(0xFFA78BFA);
  static const Color cyan = Color(0xFF06B6D4);

  static const Color borderSubtle = Color(0x14FFFFFF);
  static const Color borderMedium = Color(0x26FFFFFF);

  static const LinearGradient accentGradient = LinearGradient(
    colors: [electricBlue, violet],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient subtleTextGradient = LinearGradient(
    colors: [Color(0xFFFFFFFF), Color(0xFFB4C6FC), Color(0xFFC4B5FD)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

class AppTheme {
  const AppTheme._();

  static ThemeData get darkTheme {
    final baseTextTheme = GoogleFonts.interTextTheme(ThemeData.dark().textTheme);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.electricBlue,
        secondary: AppColors.violet,
        surface: AppColors.surface,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.textPrimary,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -2.5,
          height: 0.96,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.8,
          height: 1.02,
        ),
        displaySmall: GoogleFonts.spaceGrotesk(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -1.0,
          height: 1.1,
        ),
        headlineMedium: GoogleFonts.spaceGrotesk(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.6,
        ),
        titleLarge: GoogleFonts.inter(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.3,
        ),
        bodyLarge: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400,
          height: 1.65,
        ),
        bodyMedium: GoogleFonts.inter(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400,
          height: 1.55,
        ),
        labelLarge: GoogleFonts.jetBrainsMono(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.4,
        ),
        labelSmall: GoogleFonts.jetBrainsMono(
          color: AppColors.textMuted,
          fontWeight: FontWeight.w500,
          letterSpacing: 1.6,
        ),
      ),
      dividerColor: AppColors.borderSubtle,
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStateProperty.all(Colors.white.withValues(alpha: 0.16)),
        thickness: WidgetStateProperty.all(4),
        radius: const Radius.circular(8),
      ),
    );
  }
}
