import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';

import 'pandly_sticker_material.dart';
import 'pandly_sticker_style.dart';
import 'pandly_sticker_text.dart';

class PandlyStickerPressable extends StatefulWidget {
  const PandlyStickerPressable({
    super.key,
    required this.text,
    required this.style,
    this.onTap,
    this.maxWidth,
    this.maxLines = 1,
    this.textAlign = TextAlign.center,
    this.enableShader = true,
    this.rotateAngle = 0.0,
  });

  final String text;
  final PandlyStickerStyle style;
  final VoidCallback? onTap;
  final double? maxWidth;
  final int? maxLines;
  final TextAlign textAlign;
  final bool enableShader;
  final double rotateAngle;

  @override
  State<PandlyStickerPressable> createState() =>
      _PandlyStickerPressableState();
}

class _PandlyStickerPressableState extends State<PandlyStickerPressable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _springController;

  static const _springDescription = SpringDescription(
    mass: 0.82,
    stiffness: 410,
    damping: 28,
  );

  @override
  void initState() {
    super.initState();
    _springController = AnimationController.unbounded(vsync: this);
  }

  @override
  void dispose() {
    _springController.dispose();
    super.dispose();
  }

  void _animatePress(double target, {double velocity = 0.0}) {
    final simulation = SpringSimulation(
      _springDescription,
      _springController.value,
      target,
      velocity,
    );
    _springController.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _springController,
      builder: (context, child) {
        final pressValue = _springController.value.clamp(0.0, 1.0);
        final scale = (1.0 - (0.025 * pressValue)).clamp(0.95, 1.035);

        return GestureDetector(
          onTapDown: (_) => _animatePress(1.0, velocity: 1.5),
          onTapUp: (_) => _animatePress(0.0, velocity: -1.5),
          onTapCancel: () => _animatePress(0.0, velocity: -0.8),
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onTap?.call();
          },
          child: Transform.rotate(
            angle: widget.rotateAngle,
            child: Transform.scale(
              scale: scale,
              child: PandlyStickerMaterial(
                enabled: widget.enableShader,
                interactiveLight: true,
                child: PandlyStickerText(
                  text: widget.text,
                  style: widget.style,
                  maxWidth: widget.maxWidth,
                  maxLines: widget.maxLines,
                  textAlign: widget.textAlign,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
