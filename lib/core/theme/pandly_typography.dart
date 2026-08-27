import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pandly_colors.dart';

/// Rolu Typography Architecture
///
/// 1. ABCDiatype: UI general, search, headers, user name, buttons, descriptions.
/// 2. ABCArizona: Editorial & narrative titles ("La estación de ceniza").
/// 3. AzeretMono: Badges, counters, LIVE indicators, technical metadata.
abstract final class PandlyTypography {
  PandlyTypography._();

  // --- Base Font Styles ---
  static TextStyle get diatypeBase {
    const base = TextStyle(
      fontFamily: 'ABCDiatype',
      color: PandlyColors.textPrimary,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return base;
    return GoogleFonts.inter(color: PandlyColors.textPrimary);
  }

  static TextStyle get arizonaBase {
    const base = TextStyle(
      fontFamily: 'ABCArizona',
      color: PandlyColors.textPrimary,
      fontStyle: FontStyle.italic,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return base;
    return GoogleFonts.newsreader(
      color: PandlyColors.textPrimary,
      fontStyle: FontStyle.italic,
    );
  }

  static TextStyle get azeretBase {
    const base = TextStyle(
      fontFamily: 'AzeretMono',
      color: PandlyColors.textPrimary,
    );
    if (!GoogleFonts.config.allowRuntimeFetching) return base;
    return GoogleFonts.azeretMono(color: PandlyColors.textPrimary);
  }

  // --- Specialized Text Styles ---
  static TextStyle get userName => diatypeBase.copyWith(
        fontSize: 17.5,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        fontFamilyFallback: const [
          'monospace',
          'Courier New',
          'Noto Color Emoji',
          'Apple Color Emoji',
          'Segoe UI Emoji',
        ],
      );

  static TextStyle get sectionTitle => diatypeBase.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        color: PandlyColors.textPrimary,
      );

  static TextStyle get actionTitle => diatypeBase.copyWith(
        fontSize: 15.5,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: PandlyColors.textPrimary,
      );

  static TextStyle get actionDescription => diatypeBase.copyWith(
        fontSize: 12,
        height: 1.25,
        fontWeight: FontWeight.w400,
        color: PandlyColors.textSecondary,
      );

  static TextStyle get searchHint => diatypeBase.copyWith(
        fontSize: 13.5,
        fontWeight: FontWeight.w400,
        color: PandlyColors.textSecondary,
      );

  static TextStyle get editorialHero => arizonaBase.copyWith(
        fontSize: 23,
        height: 1.15,
        fontWeight: FontWeight.w700,
        color: PandlyColors.snowWhite,
      );

  static TextStyle get editorialSub => diatypeBase.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: PandlyColors.textSecondary,
      );

  static TextStyle get liveBadge => azeretBase.copyWith(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.5,
        color: PandlyColors.snowWhite,
      );

  static TextStyle get counterText => azeretBase.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: PandlyColors.textSecondary,
      );

  static TextStyle get circleName => diatypeBase.copyWith(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: PandlyColors.textPrimary,
      );

  static TextStyle get circleMembers => diatypeBase.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: PandlyColors.textSecondary,
      );
}
