import 'package:flutter/material.dart';

import 'pandly_sticker_painter.dart';
import 'pandly_sticker_style.dart';

class PandlyStickerText extends StatelessWidget {
  const PandlyStickerText({
    super.key,
    required this.text,
    required this.style,
    this.maxWidth,
    this.maxLines = 1,
    this.textAlign = TextAlign.center,
    this.semanticsLabel,
    this.excludeSemantics = false,
    this.respectTextScale = true,
    this.lightPosition = const Offset(0.30, 0.22),
  });

  final String text;
  final PandlyStickerStyle style;
  final double? maxWidth;
  final int? maxLines;
  final TextAlign textAlign;
  final String? semanticsLabel;
  final bool excludeSemantics;
  final bool respectTextScale;

  /// Normalized local position in the range 0–1.
  final Offset lightPosition;

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }

    final direction = Directionality.of(context);
    final locale = Localizations.maybeLocaleOf(context);
    final textScaler = respectTextScale
        ? MediaQuery.textScalerOf(context)
        : TextScaler.noScaling;

    final layoutMaxWidth = maxWidth ?? double.infinity;

    final measurement = TextPainter(
      text: TextSpan(
        text: text,
        style: style.baseTextStyle,
      ),
      textDirection: direction,
      textAlign: textAlign,
      textScaler: textScaler,
      maxLines: maxLines,
      locale: locale,
      ellipsis: maxLines == null ? null : '…',
    )..layout(maxWidth: layoutMaxWidth);

    final padding = style.paintPadding;
    final visualSize = Size(
      measurement.width + padding.horizontal,
      measurement.height + padding.vertical,
    );

    final paintedText = RepaintBoundary(
      child: SizedBox.fromSize(
        size: visualSize,
        child: CustomPaint(
          painter: PandlyStickerPainter(
            text: text,
            style: style,
            contentSize: measurement.size,
            layoutMaxWidth: layoutMaxWidth,
            padding: padding,
            textDirection: direction,
            textAlign: textAlign,
            textScaler: textScaler,
            maxLines: maxLines,
            locale: locale,
            lightPosition: lightPosition,
          ),
        ),
      ),
    );

    if (excludeSemantics) {
      return ExcludeSemantics(child: paintedText);
    }

    return Semantics(
      label: semanticsLabel ?? text,
      image: false,
      child: ExcludeSemantics(child: paintedText),
    );
  }
}
