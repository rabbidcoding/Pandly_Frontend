import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'rolu_glass_styles.dart';

/// Wrapped LiquidGlassLens Widget for Pandly, incorporating fallback behavior & design system defaults.
class RoluGlassLens extends StatelessWidget {
  const RoluGlassLens({
    required this.child,
    super.key,
    this.style = RoluLiquidGlassStyles.standardCard,
    this.enabled = true,
    this.padding,
    this.width,
    this.height,
  });

  final Widget child;
  final LiquidGlassStyle style;
  final bool enabled;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    if (!enabled) {
      return SizedBox(
        width: width,
        height: height,
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: const Color(0xEE252A32),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF313743)),
          ),
          child: child,
        ),
      );
    }

    Widget lensWidget = LiquidGlassLens(
      style: style,
      child: padding != null
          ? Padding(
              padding: padding!,
              child: child,
            )
          : child,
    );

    if (width != null || height != null) {
      lensWidget = SizedBox(
        width: width,
        height: height,
        child: lensWidget,
      );
    }

    return lensWidget;
  }
}
