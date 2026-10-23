import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  // ==================================================
  // BRAND COLORS
  // ==================================================

  static const Color primary =
      Color(0xFF173B57);

  static const Color primaryDark =
      Color(0xFF0D2638);

  static const Color accent =
      Color(0xFF2D8CFF);

  static const Color background =
      Color(0xFFF5F7FA);

  static const Color surface =
      Colors.white;

  static const Color textPrimary =
      Color(0xFF17212B);

  static const Color textSecondary =
      Color(0xFF667784);

  static const Color success =
      Color(0xFF20A464);

  static const Color warning =
      Color(0xFFF59E0B);

  static const Color danger =
      Color(0xFFE5484D);

  static const Color border =
      Color(0xFFE3E9EE);

  // ==================================================
  // LIGHT THEME
  // ==================================================

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: primary,
      secondary: accent,
      surface: surface,
      error: danger,
    );

    return ThemeData(
      useMaterial3: true,

      colorScheme: colorScheme,

      scaffoldBackgroundColor: background,

      fontFamily: 'Roboto',

      // ----------------------------------------------
      // APP BAR
      // ----------------------------------------------

      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),

      // ----------------------------------------------
      // TEXT
      // ----------------------------------------------

      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w800,
          color: textPrimary,
          height: 1.15,
        ),

        headlineMedium: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),

        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),

        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),

        bodyLarge: TextStyle(
          fontSize: 16,
          color: textPrimary,
          height: 1.45,
        ),

        bodyMedium: TextStyle(
          fontSize: 14,
          color: textSecondary,
          height: 1.45,
        ),
      ),

      // ----------------------------------------------
      // INPUT FIELDS
      // ----------------------------------------------

      inputDecorationTheme:
          InputDecorationTheme(
        filled: true,
        fillColor: surface,

        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
          borderSide:
              const BorderSide(
            color: border,
          ),
        ),

        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
          borderSide:
              const BorderSide(
            color: border,
          ),
        ),

        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
          borderSide:
              const BorderSide(
            color: accent,
            width: 1.6,
          ),
        ),

        errorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(14),
          borderSide:
              const BorderSide(
            color: danger,
          ),
        ),

        labelStyle: const TextStyle(
          color: textSecondary,
        ),

        hintStyle: const TextStyle(
          color: textSecondary,
        ),
      ),

      // ----------------------------------------------
      // ELEVATED BUTTON
      // ----------------------------------------------

      elevatedButtonTheme:
          ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,

          elevation: 0,

          minimumSize:
              const Size(
            double.infinity,
            52,
          ),

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(14),
          ),

          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ----------------------------------------------
      // OUTLINED BUTTON
      // ----------------------------------------------

      outlinedButtonTheme:
          OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,

          minimumSize:
              const Size(
            double.infinity,
            50,
          ),

          side: const BorderSide(
            color: border,
          ),

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(14),
          ),

          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ----------------------------------------------
      // CARDS
      // ----------------------------------------------

      cardTheme: CardThemeData(
        color: surface,

        elevation: 0,

        margin: EdgeInsets.zero,

        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(18),

          side: const BorderSide(
            color: border,
          ),
        ),
      ),

      // ----------------------------------------------
      // DIVIDER
      // ----------------------------------------------

      dividerTheme:
          const DividerThemeData(
        color: border,
        thickness: 1,
      ),

      // ----------------------------------------------
      // SNACKBAR
      // ----------------------------------------------

      snackBarTheme:
          SnackBarThemeData(
        behavior:
            SnackBarBehavior.floating,

        backgroundColor:
            primaryDark,

        contentTextStyle:
            const TextStyle(
          color: Colors.white,
        ),

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(12),
        ),
      ),
    );
  }
}