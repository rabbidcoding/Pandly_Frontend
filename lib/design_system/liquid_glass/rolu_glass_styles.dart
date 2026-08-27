import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'rolu_glass_tokens.dart';

abstract final class RoluLiquidGlassStyles {
  RoluLiquidGlassStyles._();

  static const LiquidGlassStyle standardCard = LiquidGlassStyle(
    shape: LiquidGlassShape.squircle(
      cornerRadius: RoluGlassRadii.card,
      clipQuality: LiquidGlassClipQuality.exact,
      borderType: OpticalBorder(
        borderSaturation: 1.15,
        ambientIntensity: 1.0,
        borderSolidity: 0.0,
      ),
    ),
    appearance: LiquidGlassAppearance(
      color: RoluGlassAppearanceTokens.neutralTint,
      saturation: RoluGlassAppearanceTokens.saturationPremium,
    ),
    refraction: LiquidGlassRefraction(
      distortion: RoluGlassRefractionTokens.distortionStandard,
      distortionWidth: RoluGlassRefractionTokens.distortionWidthStandard,
      magnification: RoluGlassRefractionTokens.magnificationNeutral,
      chromaticAberration: RoluGlassRefractionTokens.chromaticAberrationSubtle,
    ),
  );

  static const LiquidGlassStyle interactiveButton = LiquidGlassStyle(
    shape: LiquidGlassShape.squircle(
      cornerRadius: RoluGlassRadii.standard,
      clipQuality: LiquidGlassClipQuality.exact,
      borderType: OpticalBorder(
        borderSaturation: 1.2,
        ambientIntensity: 1.1,
        borderSolidity: 0.0,
      ),
    ),
    appearance: LiquidGlassAppearance(
      color: RoluGlassAppearanceTokens.neutralTint,
    ),
    refraction: LiquidGlassRefraction(
      distortion: RoluGlassRefractionTokens.distortionSubtle,
      distortionWidth: RoluGlassRefractionTokens.distortionWidthCompact,
    ),
  );

  static const LiquidGlassStyle adaptiveDock = LiquidGlassStyle(
    shape: LiquidGlassShape.squircle(
      cornerRadius: RoluGlassRadii.dock,
      clipQuality: LiquidGlassClipQuality.exact,
      borderType: OpticalBorder(
        borderSaturation: 1.1,
        ambientIntensity: 1.2,
        borderSolidity: 0.0,
      ),
    ),
    appearance: LiquidGlassAppearance(
      color: Color(0xCC252A32),
      saturation: 1.06,
    ),
    refraction: LiquidGlassRefraction(
      distortion: 0.08,
      distortionWidth: 28,
      chromaticAberration: 0.002,
    ),
  );
}
