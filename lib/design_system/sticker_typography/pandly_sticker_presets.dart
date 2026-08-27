import 'package:flutter/material.dart';

import 'pandly_sticker_style.dart';

abstract final class PandlyStickerPresets {
  /// 1. Pandly Red Sticker (Card Blanca — Sticker rojo Pandly)
  static PandlyStickerStyle pandlyRed({
    double fontSize = 72,
  }) {
    return PandlyStickerStyle(
      fontFamily: 'CherryBombOne',
      fontSize: fontSize,
      letterSpacing: -0.8,
      fillTop: const Color(0xFFFFA078),
      fillMiddle: const Color(0xFFE6533C),
      fillBottom: const Color(0xFFC63D2F),
      whiteBorderColor: const Color(0xFFFFFDF9),
      outerKeylineColor: const Color(0xFF17191D), // Keyline negro obligatorio sobre card blanca
      innerLineColor: const Color(0x66000000),
      shadowColor: const Color(0x59000000),
      whiteBorderWidth: fontSize * 0.18,
      outerKeylineWidth: fontSize * 0.025,
      innerLineWidth: fontSize * 0.012,
      shadowOffset: Offset(0, fontSize * 0.065),
      shadowBlurSigma: fontSize * 0.065,
      glossStrength: 0.36,
      bottomShadeStrength: 0.16,
    );
  }

  static PandlyStickerStyle ember({
    double fontSize = 72,
  }) =>
      pandlyRed(fontSize: fontSize);

  /// 2. Coral Luminoso Sticker (Card Negra — Sticker coral luminoso)
  static PandlyStickerStyle coralLuminous({
    double fontSize = 72,
  }) {
    return PandlyStickerStyle(
      fontFamily: 'CherryBombOne',
      fontSize: fontSize,
      letterSpacing: -0.8,
      fillTop: const Color(0xFFFFD0AE),
      fillMiddle: const Color(0xFFFF7A59),
      fillBottom: const Color(0xFFE6533C),
      whiteBorderColor: const Color(0xFFFFFAF6),
      outerKeylineColor: const Color(0xFFFF6A4D), // Keyline coral intenso sobre card negra
      innerLineColor: const Color(0x73000000),
      shadowColor: const Color(0xA6000000),
      whiteBorderWidth: fontSize * 0.18,
      outerKeylineWidth: fontSize * 0.025,
      innerLineWidth: fontSize * 0.012,
      shadowOffset: Offset(0, fontSize * 0.065),
      shadowBlurSigma: fontSize * 0.065,
      glossStrength: 0.42, // Brillo especular y highlight acentuados
      bottomShadeStrength: 0.16,
    );
  }

  /// 3. Marfil Cálido Sticker (Card Roja — Sticker marfil cálido)
  static PandlyStickerStyle warmIvory({
    double fontSize = 72,
  }) {
    return PandlyStickerStyle(
      fontFamily: 'CherryBombOne',
      fontSize: fontSize,
      letterSpacing: -0.8,
      fillTop: const Color(0xFFFFFFFF),
      fillMiddle: const Color(0xFFFFF1DF),
      fillBottom: const Color(0xFFFFD5B8),
      whiteBorderColor: const Color(0xFFFFFCF8),
      outerKeylineColor: const Color(0xFF17191D), // Keyline negro sobre card roja
      innerLineColor: const Color(0x7A000000),
      shadowColor: const Color(0x70000000),
      whiteBorderWidth: fontSize * 0.18,
      outerKeylineWidth: fontSize * 0.025,
      innerLineWidth: fontSize * 0.012,
      shadowOffset: Offset(0, fontSize * 0.065),
      shadowBlurSigma: fontSize * 0.065,
      glossStrength: 0.38,
      bottomShadeStrength: 0.15,
    );
  }

  /// Alternativa Negra Carbón Premium (Card Roja CTA)
  static PandlyStickerStyle carbonBlack({
    double fontSize = 72,
  }) {
    return PandlyStickerStyle(
      fontFamily: 'CherryBombOne',
      fontSize: fontSize,
      letterSpacing: -0.8,
      fillTop: const Color(0xFF40444D),
      fillMiddle: const Color(0xFF1E2127),
      fillBottom: const Color(0xFF0D0E10),
      whiteBorderColor: const Color(0xFFFFFFFF),
      outerKeylineColor: const Color(0xFF0A0A0B),
      innerLineColor: const Color(0x80FFFFFF),
      shadowColor: const Color(0x80000000),
      whiteBorderWidth: fontSize * 0.18,
      outerKeylineWidth: fontSize * 0.025,
      innerLineWidth: fontSize * 0.012,
      shadowOffset: Offset(0, fontSize * 0.065),
      shadowBlurSigma: fontSize * 0.065,
      glossStrength: 0.45,
      bottomShadeStrength: 0.18,
    );
  }

  static PandlyStickerStyle cyberBlue({
    double fontSize = 64,
  }) {
    return PandlyStickerStyle(
      fontFamily: 'DynaPuff',
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      fillTop: const Color(0xFFD8F5FF),
      fillMiddle: const Color(0xFF8FA0F8),
      fillBottom: const Color(0xFF6875D9),
      outerKeylineColor: const Color(0xFF5865C8),
      whiteBorderWidth: fontSize * 0.17,
      outerKeylineWidth: fontSize * 0.025,
      innerLineWidth: fontSize * 0.011,
      shadowOffset: Offset(0, fontSize * 0.06),
      shadowBlurSigma: fontSize * 0.06,
      glossStrength: 0.40,
      bottomShadeStrength: 0.14,
    );
  }

  static PandlyStickerStyle lilac({
    double fontSize = 64,
  }) {
    return PandlyStickerStyle(
      fontFamily: 'LilitaOne',
      fontSize: fontSize,
      letterSpacing: 0.2,
      fillTop: const Color(0xFFFFE8FF),
      fillMiddle: const Color(0xFFF1C1FF),
      fillBottom: const Color(0xFFC98BE1),
      outerKeylineColor: const Color(0xFF9A5FB3),
      whiteBorderWidth: fontSize * 0.18,
      outerKeylineWidth: fontSize * 0.026,
      innerLineWidth: fontSize * 0.012,
      shadowOffset: Offset(0, fontSize * 0.065),
      shadowBlurSigma: fontSize * 0.06,
      glossStrength: 0.38,
      bottomShadeStrength: 0.15,
    );
  }

  static PandlyStickerStyle mint({
    double fontSize = 58,
  }) {
    return PandlyStickerStyle(
      fontFamily: 'DynaPuff',
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      fillTop: const Color(0xFFD9FFD7),
      fillMiddle: const Color(0xFF7EC27C),
      fillBottom: const Color(0xFF4C9A5C),
      outerKeylineColor: const Color(0xFF377A46),
      whiteBorderWidth: fontSize * 0.17,
      outerKeylineWidth: fontSize * 0.025,
      innerLineWidth: fontSize * 0.011,
      shadowOffset: Offset(0, fontSize * 0.06),
      shadowBlurSigma: fontSize * 0.06,
      glossStrength: 0.34,
      bottomShadeStrength: 0.16,
    );
  }
}
