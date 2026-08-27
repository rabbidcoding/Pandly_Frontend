import 'package:flutter/material.dart';

class PandlyFeedStickerShadowPainter extends CustomPainter {
  const PandlyFeedStickerShadowPainter({
    required this.color,
    required this.opacity,
    required this.blurSigma,
  });

  final Color color;
  final double opacity;
  final double blurSigma;

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0 || size.isEmpty) return;

    final blurPadding = blurSigma * 2;
    final rect = Rect.fromLTWH(
      blurPadding,
      blurPadding,
      (size.width - blurPadding * 2).clamp(
        0,
        size.width,
      ),
      (size.height - blurPadding * 2).clamp(
        0,
        size.height,
      ),
    );

    if (rect.isEmpty) return;

    final paint = Paint()
      ..isAntiAlias = true
      ..color = color.withValues(
        alpha: opacity.clamp(0.0, 1.0),
      )
      ..maskFilter = blurSigma > 0
          ? MaskFilter.blur(
              BlurStyle.normal,
              blurSigma,
            )
          : null;

    canvas.drawOval(rect, paint);
  }

  @override
  bool shouldRepaint(
    PandlyFeedStickerShadowPainter oldDelegate,
  ) {
    return oldDelegate.color != color ||
        oldDelegate.opacity != opacity ||
        oldDelegate.blurSigma != blurSigma;
  }
}
