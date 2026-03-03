import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_color_scheme.dart';
import 'theme_constants.dart';

class AppTheme {
  static final ThemeData light = _buildTheme(Brightness.light);
  static final ThemeData dark = _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final colors = isDark ? AppColorScheme.dark() : AppColorScheme.light();

    return ThemeData(
      brightness: brightness,
      useMaterial3: true,
      scaffoldBackgroundColor: colors.scaffold,
      primaryColor: colors.primary,
      cardColor: colors.card,
      shadowColor: colors.shadow,
      appBarTheme: AppBarTheme(
        backgroundColor: colors.appBar,
        elevation: ThemeConstants.kElevation,
        surfaceTintColor: colors.appBar,
        foregroundColor: colors.appBar,
        shadowColor: colors.shadow,
        iconTheme: IconThemeData(
          color: colors.iconColor,
          size: ThemeConstants.kIconSize,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        titleTextStyle: GoogleFonts.nunito(
          color: colors.textPrimary,
          fontWeight: FontWeight.w800,
          fontSize: 17,
        ),
      ),
      textTheme: GoogleFonts.nunitoTextTheme().apply(
        bodyColor: colors.textPrimary,
        displayColor: colors.textPrimary,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.scaffold,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.inactive,
      ),
      iconTheme: IconThemeData(
        color: colors.iconColor,
        size: ThemeConstants.kIconSize,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          iconColor: WidgetStatePropertyAll(colors.iconColor),
          surfaceTintColor: WidgetStatePropertyAll(colors.iconColor),
          iconSize: const WidgetStatePropertyAll(ThemeConstants.kIconSize),
          padding: const WidgetStatePropertyAll(EdgeInsets.all(0)),
          elevation: const WidgetStatePropertyAll(0),
        ),
      ),

      // 👇 TextButton dinámico (icono + texto)
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(
            isDark ? Colors.white : Colors.black,
          ),
          iconColor: WidgetStatePropertyAll(
            isDark ? Colors.white : Colors.black,
          ),
        ),
      ),

      progressIndicatorTheme: ProgressIndicatorThemeData(color: colors.primary),

      // colorScheme:
      //     ColorScheme.fromSeed(
      //       seedColor: colors.primary,
      //       brightness: brightness,
      //     ).copyWith(
      //       onSurface: colors.backgroundColor,
      //       surface: colors.backgroundColor,
      //     ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.card,
        surfaceTintColor: colors.card,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
    );
  }
}
