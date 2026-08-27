import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../colors/pandly_colors.dart';

/// Rolu Typography System (RTS)
///
/// Voices:
/// - ABC Diatype (85%): Primary UI (Functionality, precision, warmth)
/// - ABC Arizona (12%): Editorial & Lore (World building, narrative)
/// - Azeret (3%): Cyber Accent & Instrument (Dice rolls, counters, IDs)
abstract final class PandlyTypography {
  PandlyTypography._();

  // --- 1. Primary UI (ABC Diatype Voice) ---
  static TextStyle get diatypeBase {
    const base = TextStyle(
      fontFamily: 'Diatype',
      color: PandlyColors.snowWhite,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return base;
    return GoogleFonts.inter(color: PandlyColors.snowWhite);
  }

  static TextStyle get displayLarge => diatypeBase.copyWith(
        fontSize: 48,
        height: 52 / 48,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.96,
      );

  static TextStyle get displayMedium => diatypeBase.copyWith(
        fontSize: 40,
        height: 44 / 40,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.80,
      );

  static TextStyle get displaySmall => diatypeBase.copyWith(
        fontSize: 34,
        height: 39 / 34,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.68,
      );

  static TextStyle get headlineLarge => diatypeBase.copyWith(
        fontSize: 32,
        height: 38 / 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.48,
      );

  static TextStyle get headlineMedium => diatypeBase.copyWith(
        fontSize: 28,
        height: 34 / 28,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.42,
      );

  static TextStyle get headlineSmall => diatypeBase.copyWith(
        fontSize: 24,
        height: 30 / 24,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.36,
      );

  static TextStyle get titleLarge => diatypeBase.copyWith(
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.22,
      );

  static TextStyle get titleMedium => diatypeBase.copyWith(
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.18,
      );

  static TextStyle get titleSmall => diatypeBase.copyWith(
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w500,
        letterSpacing: -0.16,
      );

  static TextStyle get bodyLarge => diatypeBase.copyWith(
        fontSize: 17,
        height: 24 / 17,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      );

  static TextStyle get bodyMedium => diatypeBase.copyWith(
        fontSize: 15,
        height: 22 / 15,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      );

  static TextStyle get bodySmall => diatypeBase.copyWith(
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w400,
        letterSpacing: 0,
      );

  static TextStyle get labelLarge => diatypeBase.copyWith(
        fontSize: 15,
        height: 20 / 15,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.08,
      );

  static TextStyle get labelMedium => diatypeBase.copyWith(
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.07,
      );

  static TextStyle get labelSmall => diatypeBase.copyWith(
        fontSize: 11,
        height: 16 / 11,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.06,
      );

  static TextStyle get metadata => diatypeBase.copyWith(
        fontSize: 12,
        height: 16 / 12,
        color: PandlyColors.coolSilver,
        fontWeight: FontWeight.w400,
      );

  // --- 2. Editorial & Lore (ABC Arizona Voice) ---
  static TextStyle get loreHeading {
    const style = TextStyle(
      fontFamily: 'Arizona',
      color: PandlyColors.snowWhite,
      fontSize: 28,
      height: 34 / 28,
      fontWeight: FontWeight.w600,
      fontStyle: FontStyle.italic,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return style;
    return GoogleFonts.newsreader(
      color: PandlyColors.snowWhite,
      fontSize: 28,
      height: 34 / 28,
      fontWeight: FontWeight.w600,
      fontStyle: FontStyle.italic,
    );
  }

  static TextStyle get loreBody {
    const style = TextStyle(
      fontFamily: 'Arizona',
      color: PandlyColors.snowWhite,
      fontSize: 17,
      height: 26 / 17,
      fontWeight: FontWeight.w400,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return style;
    return GoogleFonts.newsreader(
      color: PandlyColors.snowWhite,
      fontSize: 17,
      height: 26 / 17,
      fontWeight: FontWeight.w400,
    );
  }

  static TextStyle get quote {
    const style = TextStyle(
      fontFamily: 'Arizona',
      color: PandlyColors.softFurOrange,
      fontSize: 18,
      height: 26 / 18,
      fontStyle: FontStyle.italic,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return style;
    return GoogleFonts.newsreader(
      color: PandlyColors.softFurOrange,
      fontSize: 18,
      height: 26 / 18,
      fontStyle: FontStyle.italic,
    );
  }

  // --- 3. Cyber Accent & Instrument (Azeret Voice) ---
  static TextStyle get instrument {
    const style = TextStyle(
      fontFamily: 'AzeretMono',
      color: PandlyColors.emberGlow,
      fontSize: 13,
      height: 18 / 13,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.26,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return style;
    return GoogleFonts.azeretMono(
      color: PandlyColors.emberGlow,
      fontSize: 13,
      height: 18 / 13,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.26,
    );
  }

  static TextStyle get cyberCounter {
    const style = TextStyle(
      fontFamily: 'AzeretMono',
      color: PandlyColors.snowWhite,
      fontSize: 16,
      height: 20 / 16,
      fontWeight: FontWeight.w700,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return style;
    return GoogleFonts.azeretMono(
      color: PandlyColors.snowWhite,
      fontSize: 16,
      height: 20 / 16,
      fontWeight: FontWeight.w700,
    );
  }

  // --- 4. Complete TextTheme Assembly ---
  static TextTheme get textTheme => TextTheme(
        displayLarge: displayLarge,
        displayMedium: displayMedium,
        displaySmall: displaySmall,
        headlineLarge: headlineLarge,
        headlineMedium: headlineMedium,
        headlineSmall: headlineSmall,
        titleLarge: titleLarge,
        titleMedium: titleMedium,
        titleSmall: titleSmall,
        bodyLarge: bodyLarge,
        bodyMedium: bodyMedium,
        bodySmall: bodySmall,
        labelLarge: labelLarge,
        labelMedium: labelMedium,
        labelSmall: labelSmall,
      );
}
