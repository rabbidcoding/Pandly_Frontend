import 'package:flutter/material.dart';

abstract final class RoluGlassRefractionTokens {
  RoluGlassRefractionTokens._();

  static const double distortionSubtle = 0.06;
  static const double distortionStandard = 0.10;
  static const double distortionExpressive = 0.14;

  static const double distortionWidthCompact = 22;
  static const double distortionWidthStandard = 30;
  static const double distortionWidthLarge = 36;

  static const double magnificationNeutral = 1.0;
  static const double magnificationInteractive = 1.03;

  static const double chromaticAberrationSubtle = 0.0015;
  static const double chromaticAberrationStandard = 0.003;
}

abstract final class RoluGlassAppearanceTokens {
  RoluGlassAppearanceTokens._();

  static const Color neutralTint = Color(0x1AFFFFFF);
  static const Color elevatedTint = Color(0x24FFFFFF);
  static const Color identityTint = Color(0x22E6533C);
  static const Color activeTint = Color(0x22FF6A4D);

  static const double saturationNeutral = 1.0;
  static const double saturationPremium = 1.12;
}

abstract final class RoluGlassRadii {
  RoluGlassRadii._();

  static const double compact = 16;
  static const double standard = 20;
  static const double card = 24;
  static const double elevated = 28;
  static const double dock = 27;
  static const double panel = 32;
  static const double hero = 40;
}
