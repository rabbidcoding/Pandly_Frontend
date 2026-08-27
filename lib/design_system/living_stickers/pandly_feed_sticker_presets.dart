import 'package:flutter/material.dart';
import 'pandly_feed_sticker_style.dart';

abstract final class PandlyFeedStickerPresets {
  static const micro = PandlyFeedStickerStyle(
    logicalSize: Size.square(48),
    pressScaleX: 1.040,
    pressScaleY: 0.940,
    pressTranslateY: 2.4,
    reboundScaleX: 0.995,
    reboundScaleY: 1.016,
    reboundLift: 0.6,
    maxTiltRadians: 0.038,
    perspective: 0.0014,
    shadowWidthFactor: 0.64,
    shadowHeightFactor: 0.16,
    shadowYOffset: 6,
    shadowOpacity: 0.18,
    shadowPressedOpacity: 0.25,
    shadowBlurSigma: 5.4,
    shadowPressedBlurSigma: 3.9,
    hitPadding: EdgeInsets.all(6),
  );

  static const feedSmall = PandlyFeedStickerStyle(
    logicalSize: Size.square(56),
    pressScaleX: 1.045,
    pressScaleY: 0.935,
    pressTranslateY: 2.8,
    reboundScaleX: 0.993,
    reboundScaleY: 1.020,
    reboundLift: 0.8,
    maxTiltRadians: 0.043,
    perspective: 0.00145,
    shadowWidthFactor: 0.66,
    shadowHeightFactor: 0.17,
    shadowYOffset: 7,
    shadowOpacity: 0.20,
    shadowPressedOpacity: 0.27,
    shadowBlurSigma: 5.8,
    shadowPressedBlurSigma: 4.1,
  );

  static const feedMedium = PandlyFeedStickerStyle(
    logicalSize: Size.square(72),
    pressScaleX: 1.052,
    pressScaleY: 0.923,
    pressTranslateY: 3.4,
    reboundScaleX: 0.991,
    reboundScaleY: 1.026,
    reboundLift: 1.0,
    maxTiltRadians: 0.050,
    perspective: 0.0015,
    shadowWidthFactor: 0.68,
    shadowHeightFactor: 0.18,
    shadowYOffset: 8,
    shadowOpacity: 0.22,
    shadowPressedOpacity: 0.30,
    shadowBlurSigma: 6.5,
    shadowPressedBlurSigma: 4.6,
  );

  static const feedLarge = PandlyFeedStickerStyle(
    logicalSize: Size.square(92),
    pressScaleX: 1.058,
    pressScaleY: 0.915,
    pressTranslateY: 4.0,
    reboundScaleX: 0.989,
    reboundScaleY: 1.030,
    reboundLift: 1.2,
    maxTiltRadians: 0.055,
    perspective: 0.00155,
    shadowWidthFactor: 0.70,
    shadowHeightFactor: 0.19,
    shadowYOffset: 10,
    shadowOpacity: 0.23,
    shadowPressedOpacity: 0.31,
    shadowBlurSigma: 7.6,
    shadowPressedBlurSigma: 5.2,
  );

  static PandlyFeedStickerStyle rectangular({
    required Size logicalSize,
  }) {
    return feedMedium.copyWith(
      logicalSize: logicalSize,
      shadowWidthFactor: 0.62,
      shadowHeightFactor: 0.15,
    );
  }
}
