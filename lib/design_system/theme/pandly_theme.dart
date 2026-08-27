import 'package:flutter/material.dart';
import '../colors/pandly_colors.dart';
import '../geometry/pandly_geometry.dart';
import '../typography/pandly_typography.dart';

abstract final class PandlyTheme {
  PandlyTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: PandlyColors.graphiteMist,
      colorScheme: const ColorScheme.dark(
        surface: PandlyColors.softGraphite,
        onSurface: PandlyColors.snowWhite,
        primary: PandlyColors.redPandaEmber,
        onPrimary: PandlyColors.snowWhite,
        secondary: PandlyColors.softFurOrange,
        onSecondary: PandlyColors.graphiteMist,
        tertiary: PandlyColors.emberGlow,
        error: PandlyColors.burntRed,
        onError: PandlyColors.snowWhite,
        outline: PandlyColors.mistLine,
      ),
      textTheme: PandlyTypography.textTheme,
      cardTheme: const CardThemeData(
        color: PandlyColors.slateGlass,
        elevation: 0,
        shape: PandlySquircleBorder(
          cornerRadius: PandlyRadius.large,
          exponent: PandlyExponent.card,
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: PandlyColors.snowWhite,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
