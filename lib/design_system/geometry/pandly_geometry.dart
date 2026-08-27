import 'dart:math' as math;
import 'package:flutter/material.dart';

/// Rolu Superellipse Geometry System (RSGS)
///
/// "We don't use rounded corners. We use geometric continuity."
abstract final class PandlyRadius {
  PandlyRadius._();

  static const double none = 0;
  static const double micro = 6;
  static const double tiny = 8;
  static const double small = 12;
  static const double compact = 16;

  /// Gravitational center of the Rolu Geometry System: 20 px
  static const double standard = 20;

  static const double large = 24;
  static const double xlarge = 28;
  static const double xxlarge = 32;
  static const double hero = 40;
  static const double immersive = 48;
}

/// Parametric Superellipse Exponents
abstract final class PandlyExponent {
  PandlyExponent._();

  static const double organic = 3.5;
  static const double squircle = 4.0;
  static const double button = 4.2;
  static const double card = 4.5;
  static const double dock = 4.6;
  static const double modal = 4.8;
}

/// Custom ShapeBorder for continuous parametric Superellipse / Squircle geometry.
class PandlySquircleBorder extends ShapeBorder {
  const PandlySquircleBorder({
    this.cornerRadius = PandlyRadius.standard,
    this.exponent = PandlyExponent.squircle,
    this.side = BorderSide.none,
  });

  final double cornerRadius;
  final double exponent;
  final BorderSide side;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(side.width);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return getOuterPath(rect.deflate(side.width), textDirection: textDirection);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    final path = Path();
    final r = math.min(cornerRadius, math.min(rect.width / 2, rect.height / 2));
    final left = rect.left;
    final top = rect.top;
    final width = rect.width;
    final height = rect.height;

    final k = math.min(1.0, math.max(0.0, (exponent - 2.0) / 4.0));
    final cpLength = r * (0.55 + 0.15 * k);

    path.moveTo(left + r, top);
    path.lineTo(left + width - r, top);
    path.cubicTo(
      left + width - r + cpLength, top,
      left + width, top + r - cpLength,
      left + width, top + r,
    );
    path.lineTo(left + width, top + height - r);
    path.cubicTo(
      left + width, top + height - r + cpLength,
      left + width - r + cpLength, top + height,
      left + width - r, top + height,
    );
    path.lineTo(left + r, top + height);
    path.cubicTo(
      left + r - cpLength, top + height,
      left, top + height - r + cpLength,
      left, top + height - r,
    );
    path.lineTo(left, top + r);
    path.cubicTo(
      left, top + r - cpLength,
      left + r - cpLength, top,
      left + r, top,
    );
    path.close();
    return path;
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || side.width == 0) return;
    final paint = side.toPaint();
    canvas.drawPath(getOuterPath(rect, textDirection: textDirection), paint);
  }

  @override
  ShapeBorder scale(double t) {
    return PandlySquircleBorder(
      cornerRadius: cornerRadius * t,
      exponent: exponent,
      side: side.copyWith(width: side.width * t),
    );
  }
}

/// Custom ShapeBorder with Top-Left Pill Extension connected via Pronounced & Silky Euler S-Curve.
class PandlyEulerPillSquircleBorder extends ShapeBorder {
  const PandlyEulerPillSquircleBorder({
    this.cornerRadius = PandlyRadius.standard,
    this.pillWidth = 64.0,
    this.pillHeight = 18.0,
    this.exponent = PandlyExponent.card,
    this.side = BorderSide.none,
    this.hasPill = true,
  });

  final double cornerRadius;
  final double pillWidth;
  final double pillHeight;
  final double exponent;
  final BorderSide side;
  final bool hasPill;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(side.width);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return getOuterPath(rect.deflate(side.width), textDirection: textDirection);
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    if (!hasPill) {
      return PandlySquircleBorder(
        cornerRadius: cornerRadius,
        exponent: exponent,
        side: side,
      ).getOuterPath(rect, textDirection: textDirection);
    }

    final path = Path();
    final r = math.min(cornerRadius, math.min(rect.width / 2, rect.height / 2));
    final left = rect.left;
    final top = rect.top;
    final width = rect.width;
    final height = rect.height;

    final k = math.min(1.0, math.max(0.0, (exponent - 2.0) / 4.0));
    final cpLength = r * (0.55 + 0.15 * k);

    final topPillY = top;
    final mainTopY = top + pillHeight;
    final pillR = pillHeight * 0.65;

    // 1. Start at top-left rounded cap of pill extension
    path.moveTo(left + pillR, topPillY);

    // 2. Line along top edge of pill extension up to S-curve departure
    path.lineTo(left + pillWidth - 10.0, topPillY);

    // 3. Symmetrical C2-Continuous Euler Smoothstep S-Curve
    // Perfectly monotonic Y transition with 100% horizontal tangents and ZERO bulge/overshoot
    path.cubicTo(
      left + pillWidth, topPillY,
      left + pillWidth + 10.0, mainTopY,
      left + pillWidth + 20.0, mainTopY,
    );

    // 4. Main top edge line to top-right corner
    path.lineTo(left + width - r, mainTopY);

    // 5. Top-right superellipse corner
    path.cubicTo(
      left + width - r + cpLength, mainTopY,
      left + width, mainTopY + r - cpLength,
      left + width, mainTopY + r,
    );

    // 6. Right edge
    path.lineTo(left + width, top + height - r);

    // 7. Bottom-right superellipse corner
    path.cubicTo(
      left + width, top + height - r + cpLength,
      left + width - r + cpLength, top + height,
      left + width - r, top + height,
    );

    // 8. Bottom edge
    path.lineTo(left + r, top + height);

    // 9. Bottom-left superellipse corner
    path.cubicTo(
      left + r - cpLength, top + height,
      left, top + height - r + cpLength,
      left, top + height - r,
    );

    // 10. Left edge going up into top-left pill cap
    path.lineTo(left, topPillY + pillR);

    // 11. Top-left rounded cap closing path
    path.cubicTo(
      left, topPillY,
      left + pillR, topPillY,
      left + pillR, topPillY,
    );

    path.close();
    return path;
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || side.width == 0) return;
    final paint = side.toPaint();
    canvas.drawPath(getOuterPath(rect, textDirection: textDirection), paint);
  }

  @override
  ShapeBorder scale(double t) {
    return PandlyEulerPillSquircleBorder(
      cornerRadius: cornerRadius * t,
      pillWidth: pillWidth * t,
      pillHeight: pillHeight * t,
      exponent: exponent,
      side: side.copyWith(width: side.width * t),
      hasPill: hasPill,
    );
  }
}

/// Custom Clipper for Superellipse widgets with optional Euler Pill extension.
class PandlySquircleClipper extends CustomClipper<Path> {
  const PandlySquircleClipper({
    this.cornerRadius = PandlyRadius.standard,
    this.exponent = PandlyExponent.squircle,
    this.hasPill = false,
    this.pillWidth = 64.0,
    this.pillHeight = 18.0,
  });

  final double cornerRadius;
  final double exponent;
  final bool hasPill;
  final double pillWidth;
  final double pillHeight;

  @override
  Path getClip(Size size) {
    if (hasPill) {
      final border = PandlyEulerPillSquircleBorder(
        cornerRadius: cornerRadius,
        pillWidth: pillWidth,
        pillHeight: pillHeight,
        exponent: exponent,
      );
      return border.getOuterPath(Offset.zero & size);
    }

    final border = PandlySquircleBorder(
      cornerRadius: cornerRadius,
      exponent: exponent,
    );
    return border.getOuterPath(Offset.zero & size);
  }

  @override
  bool shouldReclip(covariant PandlySquircleClipper oldClipper) {
    return oldClipper.cornerRadius != cornerRadius ||
        oldClipper.exponent != exponent ||
        oldClipper.hasPill != hasPill ||
        oldClipper.pillWidth != pillWidth ||
        oldClipper.pillHeight != pillHeight;
  }
}
