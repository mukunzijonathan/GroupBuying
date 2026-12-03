import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GuhuzaColors {
  static const forest = Color(0xFF173D2E);
  static const forestDeep = Color(0xFF071C16);
  static const clay = Color(0xFFE4572E);
  static const gold = Color(0xFFD4A017);
  static const cream = Color(0xFFF7F3EC);
  static const cream100 = Color(0xFFFAF5E6);
  static const surface = Color(0xFFFFFCF7);
  static const ink = Color(0xFF1C241E);
  static const muted = Color(0xFF5C6B62);
  static const danger = Color(0xFFC44536);
  static const darkSurface = Color(0xFF12241C);
  static const darkCard = Color(0xFF1A3328);
  static const darkText = Color(0xFFF4EFE4);
  static const darkMuted = Color(0xFFC4CDBF);
}

class GuhuzaTheme {
  static TextTheme _text(Color color) {
    TextStyle style(double size, FontWeight weight) => GoogleFonts.plusJakartaSans(
          fontSize: size,
          fontWeight: weight,
          color: color,
        );
    return TextTheme(
      displaySmall: style(34, FontWeight.w700),
      headlineMedium: style(26, FontWeight.w700),
      titleLarge: style(20, FontWeight.w700),
      titleMedium: style(16, FontWeight.w600),
      bodyLarge: style(16, FontWeight.w400),
      bodyMedium: style(14, FontWeight.w400),
      labelLarge: style(15, FontWeight.w700),
    );
  }

  static ThemeData get light {
    final text = _text(GuhuzaColors.ink);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: GuhuzaColors.cream,
      colorScheme: const ColorScheme.light(
        primary: GuhuzaColors.forest,
        secondary: GuhuzaColors.clay,
        surface: GuhuzaColors.surface,
        onPrimary: GuhuzaColors.cream100,
        onSecondary: Colors.white,
        onSurface: GuhuzaColors.ink,
        error: GuhuzaColors.danger,
      ),
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: GuhuzaColors.ink,
        titleTextStyle: text.titleLarge,
      ),
      inputDecorationTheme: _input(false),
      filledButtonTheme: FilledButtonThemeData(style: _filled()),
    );
  }

  static ThemeData get dark {
    final text = _text(GuhuzaColors.darkText);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: GuhuzaColors.forestDeep,
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF8FBF7A),
        secondary: GuhuzaColors.clay,
        surface: GuhuzaColors.darkSurface,
        onPrimary: GuhuzaColors.forestDeep,
        onSecondary: Colors.white,
        onSurface: GuhuzaColors.darkText,
        error: Color(0xFFE07A6A),
      ),
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: GuhuzaColors.darkText,
        titleTextStyle: text.titleLarge,
      ),
      inputDecorationTheme: _input(true),
      filledButtonTheme: FilledButtonThemeData(style: _filled()),
    );
  }

  static InputDecorationTheme _input(bool dark) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: dark ? const Color(0xFF2C4A3C) : const Color(0xFFE4DDD0),
      ),
    );
    return InputDecorationTheme(
      filled: true,
      fillColor: dark ? GuhuzaColors.darkCard : GuhuzaColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: GuhuzaColors.forest, width: 1.6),
      ),
    );
  }

  static ButtonStyle _filled() {
    return FilledButton.styleFrom(
      backgroundColor: GuhuzaColors.forest,
      foregroundColor: GuhuzaColors.cream100,
      minimumSize: const Size.fromHeight(44),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      textStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700),
    );
  }
}
