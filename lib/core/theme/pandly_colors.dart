import 'package:flutter/material.dart';

/// Pandly Core Color Palette
///
/// OLED Base & Red Panda Brand System
abstract final class PandlyColors {
  PandlyColors._();

  // OLED Backgrounds (Dark Gray Scale)
  static const Color oledBase = Color(0xFF000000);
  static const Color oledSurfacePrimary = Color(0xFF222224);
  static const Color oledSurfaceSecondary = Color(0xFF28282A);

  // Surface & Line Neutrals
  static const Color graphiteMist = Color(0xFF2E2E30);
  static const Color softGraphite = Color(0xFF363638);
  static const Color slateGlass = Color(0xFF252A32);
  static const Color mistLine = Color(0xFF313743);

  // Red Panda Brand Accents
  static const Color intenseRed = Color(0xFFFF2D20);
  static const Color luminousRed = Color(0xFFFF3B30);
  static const Color activeOrangeRed = Color(0xFFFF4B0A);
  static const Color redPandaEmber = Color(0xFFE6533C);
  static const Color emberGlow = Color(0xFFFF6A4D);
  static const Color burntRed = Color(0xFFC63D2F);
  static const Color softFurOrange = Color(0xFFF08A5B);

  // Text Opacity Tokens (over white)
  static const Color textPrimary = Color(0xF2FFFFFF); // ~95%
  static const Color textSecondary = Color(0xA6FFFFFF); // ~65%
  static const Color textTertiary = Color(0x75FFFFFF); // ~46%
  static const Color textDisabled = Color(0x4DFFFFFF); // ~30%

  // Neutrals
  static const Color snowWhite = Color(0xFFF5F7FA);
  static const Color coolSilver = Color(0xFFA9B0BC);
  static const Color mutedGray = Color(0xFF7D8592);
  static const Color frostGray = Color(0xFFC8CED8);

  // Glass Surface Defaults
  static const Color glassFillBase = Color(0x0EFFFFFF); // ~5.5%
  static const Color glassHighlightTop = Color(0x2BFFFFFF); // ~17%
  static const Color glassBorderMain = Color(0x2EFFFFFF); // ~18%
  static const Color glassBorderBottom = Color(0x12FFFFFF); // ~7%
}
