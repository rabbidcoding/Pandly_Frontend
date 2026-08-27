import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'pandly_sticker_style.dart';

class PandlyStickerPainter extends CustomPainter {
  const PandlyStickerPainter({
    required this.text,
    required this.style,
    required this.contentSize,
    required this.layoutMaxWidth,
    required this.padding,
    required this.textDirection,
    required this.textAlign,
    required this.textScaler,
    required this.maxLines,
    required this.locale,
    required this.lightPosition,
  });

  final String text;
  final PandlyStickerStyle style;
  final Size contentSize;
  final double layoutMaxWidth;
  final EdgeInsets padding;
  final TextDirection textDirection;
  final TextAlign textAlign;
  final TextScaler textScaler;
  final int? maxLines;
  final Locale? locale;

  /// Normalized local position in the range 0–1.
  final Offset lightPosition;

  TextPainter _textPainter(Paint foreground) {
    return TextPainter(
      text: TextSpan(
        text: text,
        style: style.baseTextStyle.copyWith(
          foreground: foreground,
        ),
      ),
      textDirection: textDirection,
      textAlign: textAlign,
      textScaler: textScaler,
      maxLines: maxLines,
      locale: locale,
      ellipsis: maxLines == null ? null : '…',
    )..layout(maxWidth: layoutMaxWidth);
  }

  void _drawText(
    Canvas canvas,
    Offset origin,
    Paint paint, {
    Offset offset = Offset.zero,
  }) {
    _textPainter(paint).paint(canvas, origin + offset);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(padding.left, padding.top);
    final glyphRect = origin & contentSize;

    // ---------------------------------------------------------
    // 1. PROJECTED SHADOW
    // ---------------------------------------------------------
    final shadowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = style.outerStrokeWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = style.shadowColor
      ..maskFilter = MaskFilter.blur(
        BlurStyle.normal,
        style.shadowBlurSigma,
      );

    _drawText(
      canvas,
      origin,
      shadowPaint,
      offset: style.shadowOffset,
    );

    // ---------------------------------------------------------
    // 2. OUTER COLORED KEYLINE
    // ---------------------------------------------------------
    final keylinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = style.outerStrokeWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = style.outerKeylineColor;

    _drawText(canvas, origin, keylinePaint);

    // ---------------------------------------------------------
    // 3. WHITE VINYL BORDER
    // ---------------------------------------------------------
    final whiteBorderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = style.whiteBorderWidth
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round
      ..color = style.whiteBorderColor;

    _drawText(canvas, origin, whiteBorderPaint);

    // ---------------------------------------------------------
    // 4. INNER FACE OUTLINE
    // ---------------------------------------------------------
    if (style.innerLineWidth > 0) {
      final innerLinePaint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = style.innerLineWidth * 2
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round
        ..color = style.innerLineColor;

      _drawText(canvas, origin, innerLinePaint);
    }

    // Isolate face blending from content behind the sticker.
    canvas.saveLayer(glyphRect.inflate(2), Paint());

    // ---------------------------------------------------------
    // 5. THREE-STOP GRADIENT FACE
    // ---------------------------------------------------------
    final facePaint = Paint()
      ..style = PaintingStyle.fill
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        stops: const <double>[0, 0.48, 1],
        colors: <Color>[
          style.fillTop,
          style.fillMiddle,
          style.fillBottom,
        ],
        transform: const GradientRotation(-0.16),
      ).createShader(glyphRect);

    _drawText(canvas, origin, facePaint);

    // ---------------------------------------------------------
    // 6. BOTTOM VOLUME SHADE
    // ---------------------------------------------------------
    if (style.bottomShadeStrength > 0) {
      final shadePaint = Paint()
        ..style = PaintingStyle.fill
        ..blendMode = BlendMode.multiply
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const <double>[0, 0.58, 1],
          colors: <Color>[
            Colors.transparent,
            Colors.transparent,
            Colors.black.withValues(
              alpha: style.bottomShadeStrength,
            ),
          ],
        ).createShader(glyphRect);

      _drawText(canvas, origin, shadePaint);
    }

    // ---------------------------------------------------------
    // 7. DIRECTIONAL GLOSS
    // ---------------------------------------------------------
    if (style.glossStrength > 0) {
      final alignment = Alignment(
        (lightPosition.dx.clamp(0.0, 1.0) * 2) - 1,
        (lightPosition.dy.clamp(0.0, 1.0) * 2) - 1,
      );

      final glossPaint = Paint()
        ..style = PaintingStyle.fill
        ..blendMode = BlendMode.screen
        ..shader = RadialGradient(
          center: alignment,
          radius: 0.72,
          stops: const <double>[0, 0.24, 0.62, 1],
          colors: <Color>[
            Colors.white.withValues(
              alpha: style.glossStrength,
            ),
            Colors.white.withValues(
              alpha: style.glossStrength * 0.45,
            ),
            Colors.white.withValues(
              alpha: style.glossStrength * 0.08,
            ),
            Colors.transparent,
          ],
        ).createShader(glyphRect);

      _drawText(canvas, origin, glossPaint);

      // Narrow diagonal vinyl streak.
      final streakCenter =
          lightPosition.dx.clamp(0.10, 0.90);

      final streakPaint = Paint()
        ..style = PaintingStyle.fill
        ..blendMode = BlendMode.screen
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: <double>[
            math.max(0, streakCenter - 0.12),
            streakCenter,
            math.min(1, streakCenter + 0.12),
          ],
          colors: <Color>[
            Colors.transparent,
            Colors.white.withValues(
              alpha: style.glossStrength * 0.28,
            ),
            Colors.transparent,
          ],
        ).createShader(glyphRect);

      _drawText(canvas, origin, streakPaint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(PandlyStickerPainter oldDelegate) {
    return oldDelegate.text != text ||
        oldDelegate.style != style ||
        oldDelegate.contentSize != contentSize ||
        oldDelegate.layoutMaxWidth != layoutMaxWidth ||
        oldDelegate.padding != padding ||
        oldDelegate.textDirection != textDirection ||
        oldDelegate.textAlign != textAlign ||
        oldDelegate.textScaler != textScaler ||
        oldDelegate.maxLines != maxLines ||
        oldDelegate.locale != locale ||
        oldDelegate.lightPosition != lightPosition;
  }
}
