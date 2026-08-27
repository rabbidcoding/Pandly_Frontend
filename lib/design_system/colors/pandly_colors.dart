import 'package:flutter/material.dart';

/// Red Panda Premium Color System for Pandly.
///
/// Philosophy: "Graphite builds the product. Red Panda creates the emotion. Neutrals convey information."
abstract final class PandlyColors {
  PandlyColors._();

  // --- 1. Base & Backgrounds ---
  /// Background Primary: Deep, refined graphite (#17191D)
  static const Color graphiteMist = Color(0xFF17191D);

  /// Background Secondary: Soft graphite for contrast (#1E2127)
  static const Color softGraphite = Color(0xFF1E2127);

  /// Surface Elevated: Solid elevated container glass (#252A32)
  static const Color slateGlass = Color(0xFF252A32);

  /// Border & Subtle Lines: Cold metallic divider (#313743)
  static const Color mistLine = Color(0xFF313743);

  // --- 2. Red Panda Accents ---
  /// Accent Primary: Warm signature brand ember (#E6533C)
  static const Color redPandaEmber = Color(0xFFE6533C);

  /// Accent Active: Hover and activated glow state (#FF6A4D)
  static const Color emberGlow = Color(0xFFFF6A4D);

  /// Accent Deep: Rich, burnt red for pressed states & accessible buttons (#C63D2F)
  static const Color burntRed = Color(0xFFC63D2F);

  /// Accent Warm Secondary: Soft fur orange for narrative highlights (#F08A5B)
  static const Color softFurOrange = Color(0xFFF08A5B);

  // --- 3. Premium Neutrals ---
  /// Text Primary: Crisp snow white (#F5F7FA)
  static const Color snowWhite = Color(0xFFF5F7FA);

  /// Text Secondary: Cool silver (#A9B0BC)
  static const Color coolSilver = Color(0xFFA9B0BC);

  /// Text Tertiary: Muted gray (#7D8592)
  static const Color mutedGray = Color(0xFF7D8592);

  /// Icon Neutral: Frost gray (#C8CED8)
  static const Color frostGray = Color(0xFFC8CED8);
}
