import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

@immutable
class PandlyStickerStyle {
  const PandlyStickerStyle({
    required this.fontFamily,
    required this.fontSize,
    required this.fillTop,
    required this.fillMiddle,
    required this.fillBottom,
    this.fontFamilyFallback = const <String>[
      'Noto Sans',
      'Noto Color Emoji',
    ],
    this.fontWeight = FontWeight.w400,
    this.letterSpacing = 0,
    this.height = 1,
    this.whiteBorderColor = const Color(0xFFFAFAFA),
    this.outerKeylineColor = const Color(0xFFC63D2F),
    this.innerLineColor = const Color(0x66000000),
    this.shadowColor = const Color(0xA6000000),
    this.whiteBorderWidth = 14,
    this.outerKeylineWidth = 2,
    this.innerLineWidth = 1.4,
    this.shadowOffset = const Offset(0, 5),
    this.shadowBlurSigma = 5,
    this.glossStrength = 0.34,
    this.bottomShadeStrength = 0.15,
  })  : assert(fontSize > 0),
        assert(whiteBorderWidth >= 0),
        assert(outerKeylineWidth >= 0),
        assert(innerLineWidth >= 0),
        assert(shadowBlurSigma >= 0),
        assert(glossStrength >= 0 && glossStrength <= 1),
        assert(bottomShadeStrength >= 0 && bottomShadeStrength <= 1);

  final String fontFamily;
  final List<String> fontFamilyFallback;

  final double fontSize;
  final FontWeight fontWeight;
  final double letterSpacing;
  final double height;

  final Color fillTop;
  final Color fillMiddle;
  final Color fillBottom;

  final Color whiteBorderColor;
  final Color outerKeylineColor;
  final Color innerLineColor;
  final Color shadowColor;

  /// Full centered stroke width used for the white vinyl contour.
  final double whiteBorderWidth;

  /// Visible thickness added outside the white contour.
  final double outerKeylineWidth;

  /// Small outline separating the colored face from the white border.
  final double innerLineWidth;

  final Offset shadowOffset;
  final double shadowBlurSigma;

  final double glossStrength;
  final double bottomShadeStrength;

  double get outerStrokeWidth =>
      whiteBorderWidth + (outerKeylineWidth * 2);

  TextStyle get baseTextStyle => TextStyle(
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
        fontSize: fontSize,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        height: height,
      );

  EdgeInsets get paintPadding {
    final strokeRadius = outerStrokeWidth / 2;
    final blurReach = shadowBlurSigma * 3;

    return EdgeInsets.only(
      left: strokeRadius +
          blurReach +
          (shadowOffset.dx < 0 ? -shadowOffset.dx : 0),
      top: strokeRadius +
          blurReach +
          (shadowOffset.dy < 0 ? -shadowOffset.dy : 0),
      right: strokeRadius +
          blurReach +
          (shadowOffset.dx > 0 ? shadowOffset.dx : 0),
      bottom: strokeRadius +
          blurReach +
          (shadowOffset.dy > 0 ? shadowOffset.dy : 0),
    );
  }

  PandlyStickerStyle copyWith({
    String? fontFamily,
    List<String>? fontFamilyFallback,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
    Color? fillTop,
    Color? fillMiddle,
    Color? fillBottom,
    Color? whiteBorderColor,
    Color? outerKeylineColor,
    Color? innerLineColor,
    Color? shadowColor,
    double? whiteBorderWidth,
    double? outerKeylineWidth,
    double? innerLineWidth,
    Offset? shadowOffset,
    double? shadowBlurSigma,
    double? glossStrength,
    double? bottomShadeStrength,
  }) {
    return PandlyStickerStyle(
      fontFamily: fontFamily ?? this.fontFamily,
      fontFamilyFallback:
          fontFamilyFallback ?? this.fontFamilyFallback,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      letterSpacing: letterSpacing ?? this.letterSpacing,
      height: height ?? this.height,
      fillTop: fillTop ?? this.fillTop,
      fillMiddle: fillMiddle ?? this.fillMiddle,
      fillBottom: fillBottom ?? this.fillBottom,
      whiteBorderColor:
          whiteBorderColor ?? this.whiteBorderColor,
      outerKeylineColor:
          outerKeylineColor ?? this.outerKeylineColor,
      innerLineColor: innerLineColor ?? this.innerLineColor,
      shadowColor: shadowColor ?? this.shadowColor,
      whiteBorderWidth:
          whiteBorderWidth ?? this.whiteBorderWidth,
      outerKeylineWidth:
          outerKeylineWidth ?? this.outerKeylineWidth,
      innerLineWidth: innerLineWidth ?? this.innerLineWidth,
      shadowOffset: shadowOffset ?? this.shadowOffset,
      shadowBlurSigma:
          shadowBlurSigma ?? this.shadowBlurSigma,
      glossStrength: glossStrength ?? this.glossStrength,
      bottomShadeStrength:
          bottomShadeStrength ?? this.bottomShadeStrength,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PandlyStickerStyle &&
            other.fontFamily == fontFamily &&
            listEquals(
              other.fontFamilyFallback,
              fontFamilyFallback,
            ) &&
            other.fontSize == fontSize &&
            other.fontWeight == fontWeight &&
            other.letterSpacing == letterSpacing &&
            other.height == height &&
            other.fillTop == fillTop &&
            other.fillMiddle == fillMiddle &&
            other.fillBottom == fillBottom &&
            other.whiteBorderColor == whiteBorderColor &&
            other.outerKeylineColor == outerKeylineColor &&
            other.innerLineColor == innerLineColor &&
            other.shadowColor == shadowColor &&
            other.whiteBorderWidth == whiteBorderWidth &&
            other.outerKeylineWidth == outerKeylineWidth &&
            other.innerLineWidth == innerLineWidth &&
            other.shadowOffset == shadowOffset &&
            other.shadowBlurSigma == shadowBlurSigma &&
            other.glossStrength == glossStrength &&
            other.bottomShadeStrength ==
                bottomShadeStrength;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        fontFamily,
        Object.hashAll(fontFamilyFallback),
        fontSize,
        fontWeight,
        letterSpacing,
        height,
        fillTop,
        fillMiddle,
        fillBottom,
        whiteBorderColor,
        outerKeylineColor,
        innerLineColor,
        shadowColor,
        whiteBorderWidth,
        outerKeylineWidth,
        innerLineWidth,
        shadowOffset,
        shadowBlurSigma,
        glossStrength,
        bottomShadeStrength,
      ]);
}
