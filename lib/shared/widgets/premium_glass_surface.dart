import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import '../../design_system/geometry/pandly_geometry.dart';

enum GlassLevel {
  soft,
  medium,
  elevated,
}

class PremiumGlassSurface extends StatefulWidget {
  const PremiumGlassSurface({
    required this.child,
    super.key,
    this.level = GlassLevel.medium,
    this.borderRadius = 17.0,
    this.blurSigma,
    this.fillOpacity,
    this.borderOpacity,
    this.highlightOpacity,
    this.shadowStrength,
    this.padding,
    this.gradient,
    this.enabled = true,
    this.useLiquidGlass = true,
    this.onTap,
  });

  final Widget child;
  final GlassLevel level;
  final double borderRadius;
  final double? blurSigma;
  final double? fillOpacity;
  final double? borderOpacity;
  final double? highlightOpacity;
  final double? shadowStrength;
  final EdgeInsetsGeometry? padding;
  final Gradient? gradient;
  final bool enabled;
  final bool useLiquidGlass;
  final VoidCallback? onTap;

  @override
  State<PremiumGlassSurface> createState() => _PremiumGlassSurfaceState();
}

class _PremiumGlassSurfaceState extends State<PremiumGlassSurface>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  double get _effectiveFillOpacity {
    if (widget.fillOpacity != null) return widget.fillOpacity!;
    switch (widget.level) {
      case GlassLevel.soft:
        return 0.035;
      case GlassLevel.medium:
        return 0.055;
      case GlassLevel.elevated:
        return 0.085;
    }
  }

  double get _effectiveBorderOpacity {
    if (widget.borderOpacity != null) return widget.borderOpacity!;
    switch (widget.level) {
      case GlassLevel.soft:
        return 0.14;
      case GlassLevel.medium:
        return 0.20;
      case GlassLevel.elevated:
        return 0.26;
    }
  }

  double get _effectiveHighlightOpacity {
    if (widget.highlightOpacity != null) return widget.highlightOpacity!;
    switch (widget.level) {
      case GlassLevel.soft:
        return 0.12;
      case GlassLevel.medium:
        return 0.18;
      case GlassLevel.elevated:
        return 0.24;
    }
  }

  double get _effectiveShadowStrength {
    if (widget.shadowStrength != null) return widget.shadowStrength!;
    switch (widget.level) {
      case GlassLevel.soft:
        return 0.25;
      case GlassLevel.medium:
        return 0.40;
      case GlassLevel.elevated:
        return 0.65;
    }
  }

  @override
  Widget build(BuildContext context) {
    final scale = _isPressed ? 0.978 : 1.0;

    final shape = PandlySquircleBorder(
      cornerRadius: widget.borderRadius,
      exponent: PandlyExponent.card,
      side: BorderSide(
        color: Colors.white.withAlpha((_effectiveBorderOpacity * 255).round()),
        width: 0.8,
      ),
    );

    final lensStyle = LiquidGlassStyle(
      shape: LiquidGlassShape.squircle(
        cornerRadius: widget.borderRadius,
        clipQuality: LiquidGlassClipQuality.exact,
      ),
      appearance: LiquidGlassAppearance(
        color: Colors.white.withAlpha((_effectiveFillOpacity * 255).round()),
        saturation: 1.08,
      ),
      refraction: const LiquidGlassRefraction(
        distortion: 0.08,
        distortionWidth: 26,
        chromaticAberration: 0.002,
      ),
    );

    final innerContent = Container(
      padding: widget.padding,
      decoration: BoxDecoration(
        gradient: widget.gradient ??
            LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withAlpha((_effectiveHighlightOpacity * 255).round()),
                Colors.white.withAlpha((_effectiveFillOpacity * 255).round()),
                Colors.black.withAlpha(50),
              ],
              stops: const [0.0, 0.4, 1.0],
            ),
      ),
      child: widget.child,
    );

    Widget content = AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOutCubic,
      child: Container(
        decoration: ShapeDecoration(
          shape: shape,
          shadows: [
            BoxShadow(
              color: Colors.black.withAlpha((_effectiveShadowStrength * 255).round()),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipPath(
          clipper: PandlySquircleClipper(
            cornerRadius: widget.borderRadius,
            exponent: PandlyExponent.card,
          ),
          child: Stack(
            children: [
              // Liquid Glass Lens Primitive (Only when useLiquidGlass is true)
              if (widget.useLiquidGlass)
                LiquidGlassLens(
                  style: lensStyle,
                  child: innerContent,
                )
              else
                innerContent,

              // Top Inner Reflective Glass Line
              Positioned(
                top: 0,
                left: widget.borderRadius * 0.5,
                right: widget.borderRadius * 0.5,
                height: 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.white.withAlpha((_effectiveHighlightOpacity * 255).round()),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (widget.onTap != null && widget.enabled) {
      return GestureDetector(
        onTapDown: (_) {
          setState(() => _isPressed = true);
        },
        onTapUp: (_) {
          setState(() => _isPressed = false);
        },
        onTapCancel: () {
          setState(() => _isPressed = false);
        },
        onTap: () {
          HapticFeedback.lightImpact();
          widget.onTap!();
        },
        child: content,
      );
    }

    return content;
  }
}
