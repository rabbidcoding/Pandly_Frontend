import 'package:flutter/material.dart';

enum PandlyStickerMotionPolicy {
  /// Sigue MediaQuery.disableAnimations.
  system,

  /// Físicas completas.
  full,

  /// Reduce amplitud y elimina overshoot visible.
  reduced,

  /// Sin movimiento; conserva tap, foco y semantics.
  none,
}

@immutable
class PandlyFeedStickerStyle {
  const PandlyFeedStickerStyle({
    this.logicalSize = const Size.square(64),
    this.fit = BoxFit.contain,
    this.alignment = Alignment.center,
    this.pressScaleX = 1.05,
    this.pressScaleY = 0.925,
    this.pressTranslateY = 3.2,
    this.reboundScaleX = 0.992,
    this.reboundScaleY = 1.025,
    this.reboundLift = 1.0,
    this.maxReboundMagnitude = 0.10,
    this.maxTiltRadians = 0.050,
    this.pressTiltMultiplier = 1.10,
    this.perspective = 0.0015,
    this.shadowWidthFactor = 0.68,
    this.shadowHeightFactor = 0.18,
    this.shadowAnchorYFactor = 0.82,
    this.shadowYOffset = 8,
    this.shadowOpacity = 0.22,
    this.shadowPressedOpacity = 0.30,
    this.shadowBlurSigma = 6.5,
    this.shadowPressedBlurSigma = 4.6,
    this.shadowRestScale = 1,
    this.shadowPressedScaleX = 0.84,
    this.shadowPressedScaleY = 0.72,
    this.shadowPointerShift = 2.8,
    this.shadowColor = const Color(0xFF000000),
    this.hitPadding = const EdgeInsets.all(6),
    this.minimumHitExtent = 44,
    this.focusRadius = 16,
    this.focusStrokeWidth = 2,
    this.decodeOversample = 1.15,
    this.maxDecodeDimension = 512,
    this.filterQuality = FilterQuality.high,
    this.enableTilt = true,
    this.enableMouseTilt = true,
    this.enableTouchTilt = true,
    this.enableHaptics = true,
    this.motionPolicy = PandlyStickerMotionPolicy.system,
    this.pressSpring = const SpringDescription(
      mass: 0.72,
      stiffness: 540,
      damping: 34,
    ),
    this.releaseSpring = const SpringDescription(
      mass: 0.82,
      stiffness: 420,
      damping: 24,
    ),
    this.tiltReturnSpring = const SpringDescription(
      mass: 0.70,
      stiffness: 360,
      damping: 29,
    ),
  })  : assert(pressScaleX > 0),
        assert(pressScaleY > 0),
        assert(maxTiltRadians >= 0),
        assert(perspective >= 0),
        assert(shadowWidthFactor > 0),
        assert(shadowHeightFactor > 0),
        assert(shadowOpacity >= 0 && shadowOpacity <= 1),
        assert(
          shadowPressedOpacity >= 0 &&
              shadowPressedOpacity <= 1,
        ),
        assert(shadowBlurSigma >= 0),
        assert(shadowPressedBlurSigma >= 0),
        assert(minimumHitExtent >= 0),
        assert(decodeOversample >= 1),
        assert(maxDecodeDimension > 0);

  final Size logicalSize;
  final BoxFit fit;
  final Alignment alignment;

  final double pressScaleX;
  final double pressScaleY;
  final double pressTranslateY;

  final double reboundScaleX;
  final double reboundScaleY;
  final double reboundLift;
  final double maxReboundMagnitude;

  final double maxTiltRadians;
  final double pressTiltMultiplier;
  final double perspective;

  final double shadowWidthFactor;
  final double shadowHeightFactor;
  final double shadowAnchorYFactor;
  final double shadowYOffset;
  final double shadowOpacity;
  final double shadowPressedOpacity;
  final double shadowBlurSigma;
  final double shadowPressedBlurSigma;
  final double shadowRestScale;
  final double shadowPressedScaleX;
  final double shadowPressedScaleY;
  final double shadowPointerShift;
  final Color shadowColor;

  final EdgeInsets hitPadding;
  final double minimumHitExtent;
  final double focusRadius;
  final double focusStrokeWidth;

  final double decodeOversample;
  final int maxDecodeDimension;
  final FilterQuality filterQuality;

  final bool enableTilt;
  final bool enableMouseTilt;
  final bool enableTouchTilt;
  final bool enableHaptics;

  final PandlyStickerMotionPolicy motionPolicy;

  final SpringDescription pressSpring;
  final SpringDescription releaseSpring;
  final SpringDescription tiltReturnSpring;

  Size get shadowBodySize => Size(
        logicalSize.width * shadowWidthFactor,
        logicalSize.height * shadowHeightFactor,
      );

  double get maximumShadowBlur =>
      shadowBlurSigma > shadowPressedBlurSigma
          ? shadowBlurSigma
          : shadowPressedBlurSigma;

  Size get shadowCanvasSize {
    final blurPadding = maximumShadowBlur * 4;

    return Size(
      shadowBodySize.width + blurPadding,
      shadowBodySize.height + blurPadding,
    );
  }

  double get visualWidth {
    final width = logicalSize.width > shadowCanvasSize.width
        ? logicalSize.width
        : shadowCanvasSize.width;

    return width;
  }

  double get visualHeight {
    final shadowBottom =
        (logicalSize.height * shadowAnchorYFactor) +
            shadowYOffset +
            (shadowCanvasSize.height / 2);

    return shadowBottom > logicalSize.height
        ? shadowBottom
        : logicalSize.height;
  }

  PandlyFeedStickerStyle copyWith({
    Size? logicalSize,
    BoxFit? fit,
    Alignment? alignment,
    double? pressScaleX,
    double? pressScaleY,
    double? pressTranslateY,
    double? reboundScaleX,
    double? reboundScaleY,
    double? reboundLift,
    double? maxReboundMagnitude,
    double? maxTiltRadians,
    double? pressTiltMultiplier,
    double? perspective,
    double? shadowWidthFactor,
    double? shadowHeightFactor,
    double? shadowAnchorYFactor,
    double? shadowYOffset,
    double? shadowOpacity,
    double? shadowPressedOpacity,
    double? shadowBlurSigma,
    double? shadowPressedBlurSigma,
    double? shadowRestScale,
    double? shadowPressedScaleX,
    double? shadowPressedScaleY,
    double? shadowPointerShift,
    Color? shadowColor,
    EdgeInsets? hitPadding,
    double? minimumHitExtent,
    double? focusRadius,
    double? focusStrokeWidth,
    double? decodeOversample,
    int? maxDecodeDimension,
    FilterQuality? filterQuality,
    bool? enableTilt,
    bool? enableMouseTilt,
    bool? enableTouchTilt,
    bool? enableHaptics,
    PandlyStickerMotionPolicy? motionPolicy,
    SpringDescription? pressSpring,
    SpringDescription? releaseSpring,
    SpringDescription? tiltReturnSpring,
  }) {
    return PandlyFeedStickerStyle(
      logicalSize: logicalSize ?? this.logicalSize,
      fit: fit ?? this.fit,
      alignment: alignment ?? this.alignment,
      pressScaleX: pressScaleX ?? this.pressScaleX,
      pressScaleY: pressScaleY ?? this.pressScaleY,
      pressTranslateY:
          pressTranslateY ?? this.pressTranslateY,
      reboundScaleX:
          reboundScaleX ?? this.reboundScaleX,
      reboundScaleY:
          reboundScaleY ?? this.reboundScaleY,
      reboundLift: reboundLift ?? this.reboundLift,
      maxReboundMagnitude:
          maxReboundMagnitude ?? this.maxReboundMagnitude,
      maxTiltRadians:
          maxTiltRadians ?? this.maxTiltRadians,
      pressTiltMultiplier:
          pressTiltMultiplier ?? this.pressTiltMultiplier,
      perspective: perspective ?? this.perspective,
      shadowWidthFactor:
          shadowWidthFactor ?? this.shadowWidthFactor,
      shadowHeightFactor:
          shadowHeightFactor ?? this.shadowHeightFactor,
      shadowAnchorYFactor:
          shadowAnchorYFactor ?? this.shadowAnchorYFactor,
      shadowYOffset:
          shadowYOffset ?? this.shadowYOffset,
      shadowOpacity:
          shadowOpacity ?? this.shadowOpacity,
      shadowPressedOpacity:
          shadowPressedOpacity ?? this.shadowPressedOpacity,
      shadowBlurSigma:
          shadowBlurSigma ?? this.shadowBlurSigma,
      shadowPressedBlurSigma:
          shadowPressedBlurSigma ??
              this.shadowPressedBlurSigma,
      shadowRestScale:
          shadowRestScale ?? this.shadowRestScale,
      shadowPressedScaleX:
          shadowPressedScaleX ??
              this.shadowPressedScaleX,
      shadowPressedScaleY:
          shadowPressedScaleY ??
              this.shadowPressedScaleY,
      shadowPointerShift:
          shadowPointerShift ?? this.shadowPointerShift,
      shadowColor: shadowColor ?? this.shadowColor,
      hitPadding: hitPadding ?? this.hitPadding,
      minimumHitExtent:
          minimumHitExtent ?? this.minimumHitExtent,
      focusRadius: focusRadius ?? this.focusRadius,
      focusStrokeWidth:
          focusStrokeWidth ?? this.focusStrokeWidth,
      decodeOversample:
          decodeOversample ?? this.decodeOversample,
      maxDecodeDimension:
          maxDecodeDimension ?? this.maxDecodeDimension,
      filterQuality:
          filterQuality ?? this.filterQuality,
      enableTilt: enableTilt ?? this.enableTilt,
      enableMouseTilt:
          enableMouseTilt ?? this.enableMouseTilt,
      enableTouchTilt:
          enableTouchTilt ?? this.enableTouchTilt,
      enableHaptics:
          enableHaptics ?? this.enableHaptics,
      motionPolicy: motionPolicy ?? this.motionPolicy,
      pressSpring: pressSpring ?? this.pressSpring,
      releaseSpring: releaseSpring ?? this.releaseSpring,
      tiltReturnSpring:
          tiltReturnSpring ?? this.tiltReturnSpring,
    );
  }
}
