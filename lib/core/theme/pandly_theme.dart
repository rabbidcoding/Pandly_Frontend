import 'package:flutter/material.dart';
import 'pandly_colors.dart';
import 'pandly_typography.dart';

abstract final class PandlyTheme {
  PandlyTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: PandlyColors.oledBase,
      colorScheme: const ColorScheme.dark(
        surface: PandlyColors.oledSurfacePrimary,
        primary: PandlyColors.intenseRed,
        secondary: PandlyColors.luminousRed,
        onSurface: PandlyColors.snowWhite,
      ),
      textTheme: TextTheme(
        bodyMedium: PandlyTypography.diatypeBase,
      ),
    );
  }
}
