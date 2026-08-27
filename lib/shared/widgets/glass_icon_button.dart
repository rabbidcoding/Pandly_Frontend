import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import '../../core/motion/pandly_motion.dart';
import '../../core/theme/pandly_colors.dart';
import '../../design_system/geometry/pandly_geometry.dart';

class GlassIconButton extends StatefulWidget {
  const GlassIconButton({
    required this.icon,
    required this.onTap,
    super.key,
    this.size = 34.0,
    this.hasNotificationDot = false,
    this.tooltip,
    this.tiltAngle = -0.05,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final bool hasNotificationDot;
  final String? tooltip;
  final double tiltAngle;

  @override
  State<GlassIconButton> createState() => _GlassIconButtonState();
}

class _GlassIconButtonState extends State<GlassIconButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _bloomController;
  bool _isPressed = false;
  DateTime? _tapDownTimestamp;

  @override
  void initState() {
    super.initState();
    _bloomController = AnimationController.unbounded(
      vsync: this,
      value: 0.0,
    );
  }

  @override
  void dispose() {
    _bloomController.dispose();
    super.dispose();
  }

  void _animateWithSpring(double targetValue, {double velocity = 0.0}) {
    final simulation = SpringSimulation(
      PandlyMotion.jellySpring, // m=1.0, k=260, ratio=0.76 (Elastic gelatinous spring)
      _bloomController.value,
      targetValue,
      velocity,
    );
    _bloomController.animateWith(simulation);
  }

  void _handleTapDown() {
    _tapDownTimestamp = DateTime.now();
    setState(() => _isPressed = true);
    _animateWithSpring(1.0, velocity: 1.8);
  }

  void _handleTapUp() {
    setState(() => _isPressed = false);
    final elapsed = _tapDownTimestamp != null
        ? DateTime.now().difference(_tapDownTimestamp!).inMilliseconds
        : 200;

    if (elapsed < 140) {
      _animateWithSpring(1.0, velocity: 2.2);
      Future.delayed(const Duration(milliseconds: 130), () {
        if (mounted && !_isPressed) {
          _animateWithSpring(0.0, velocity: -1.5);
        }
      });
    } else {
      _animateWithSpring(0.0, velocity: -1.2);
    }
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _animateWithSpring(0.0, velocity: -1.0);
  }

  void _handleLongPress() {
    HapticFeedback.heavyImpact();
    setState(() => _isPressed = true);
    _animateWithSpring(1.0, velocity: 2.0);
  }

  @override
  Widget build(BuildContext context) {
    final buttonContent = AnimatedBuilder(
      animation: _bloomController,
      builder: (context, child) {
        final rawBloom = _bloomController.value;
        final bloomValue = rawBloom.clamp(-0.2, 1.2);
        final glowScale = 0.85 + (0.47 * rawBloom);

        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Red Panda Photonic Pressure Bloom Halo (Real Elastic Mass-Spring Physics)
            if (bloomValue > 0.01)
              Transform.scale(
                scale: glowScale,
                child: Container(
                  width: widget.size + 8,
                  height: widget.size + 8,
                  decoration: ShapeDecoration(
                    shape: PandlySquircleBorder(
                      cornerRadius: 18.0,
                      exponent: PandlyExponent.card,
                      side: BorderSide(
                        color: Color.lerp(
                          const Color(0x00FF5B37),
                          const Color(0xCCFF5B37),
                          bloomValue.clamp(0.0, 1.0),
                        )!,
                        width: 1.5,
                      ),
                    ),
                    shadows: [
                      BoxShadow(
                        color: const Color(0xFFFF5B37).withValues(alpha: (0.45 * bloomValue).clamp(0.0, 0.9)),
                        blurRadius: (14 * bloomValue).clamp(0.0, 30.0),
                        spreadRadius: (2 * bloomValue).clamp(0.0, 10.0),
                      ),
                      BoxShadow(
                        color: const Color(0xFFFF8843).withValues(alpha: (0.3 * bloomValue).clamp(0.0, 0.8)),
                        blurRadius: (22 * bloomValue).clamp(0.0, 40.0),
                        spreadRadius: (5 * bloomValue).clamp(0.0, 15.0),
                      ),
                    ],
                  ),
                ),
              ),

            // Main Button Squircle Surface with Spring Deformation
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapDown: (_) => _handleTapDown(),
              onTapUp: (_) => _handleTapUp(),
              onTapCancel: () => _handleTapCancel(),
              onLongPress: () => _handleLongPress(),
              onTap: () {
                HapticFeedback.lightImpact();
                widget.onTap();
              },
              child: Transform.scale(
                scale: (1.0 - (0.08 * rawBloom)).clamp(0.85, 1.05),
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: ShapeDecoration(
                    color: Color.lerp(
                      PandlyColors.slateGlass.withAlpha(200),
                      const Color(0xFF382527),
                      bloomValue.clamp(0.0, 1.0),
                    ),
                    shape: PandlySquircleBorder(
                      cornerRadius: 14.0,
                      exponent: PandlyExponent.card,
                      side: BorderSide(
                        color: Color.lerp(
                          Colors.white.withAlpha(35),
                          const Color(0xFFFF7A59),
                          bloomValue.clamp(0.0, 1.0),
                        )!,
                        width: 0.8 + (0.6 * bloomValue.clamp(0.0, 1.0)),
                      ),
                    ),
                    shadows: const [
                      BoxShadow(
                        color: Color(0x40000000),
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    // Steve Jobs 3D Icon Depth Push & Elastic Directional Spring Rotation
                    child: Transform.rotate(
                      angle: widget.tiltAngle * rawBloom,
                      child: Transform.scale(
                        scale: (1.0 + (0.08 * rawBloom)).clamp(0.9, 1.2),
                        child: Icon(
                          widget.icon,
                          color: Color.lerp(
                            PandlyColors.snowWhite,
                            const Color(0xFFFFE0D6),
                            bloomValue.clamp(0.0, 1.0),
                          ),
                          size: (widget.size * 0.52).clamp(15.0, 20.0),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    // Luke Wroblewski 44dp Touch Slop Expansion (Guarantees ergonomically solid hit target)
    final touchSlopPadding = (44.0 - widget.size).clamp(0.0, 16.0) / 2.0;

    final button = RepaintBoundary(
      child: Padding(
        padding: EdgeInsets.all(touchSlopPadding),
        child: SizedBox(
          width: widget.size,
          height: widget.size,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              buttonContent,
              if (widget.hasNotificationDot)
                Positioned(
                  top: -1,
                  right: -1,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFF453A), // Red Panda Soft Crimson Accent
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x77FF453A),
                          blurRadius: 5,
                          spreadRadius: 1,
                        ),
                        // Jony Ive Specular Highlight Ring
                        BoxShadow(
                          color: Color(0x77FFFFFF),
                          blurRadius: 1,
                          offset: Offset(-0.8, -0.8),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    if (widget.tooltip != null) {
      return Tooltip(
        message: widget.tooltip!,
        child: button,
      );
    }

    return button;
  }
}
