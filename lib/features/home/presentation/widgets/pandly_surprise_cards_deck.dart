// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import '../../../../core/motion/pandly_motion.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../design_system/living_stickers/living_stickers.dart';
import '../../../../design_system/sticker_typography/pandly_sticker_presets.dart';
import '../../../../design_system/sticker_typography/pandly_sticker_pressable.dart';

/// Pandly Surprise Cards Deck (Pure Color Canvas with Living Stickers)
/// Clean superellipse rectangular cards with pure colors/gradients, borders, glows,
/// and living PNG stickers (Meet, Voice, Drifting Bottle) positioned lower down on the right.
class PandlySurpriseCardsDeck extends StatelessWidget {
  const PandlySurpriseCardsDeck({
    super.key,
    this.onChatSorpresaTap,
    this.onVozSorpresaTap,
    this.onCartaErranteTap,
  });

  final VoidCallback? onChatSorpresaTap;
  final VoidCallback? onVozSorpresaTap;
  final VoidCallback? onCartaErranteTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Card 1: White Surface — Sticker rojo Pandly (Meet) + Asset MEET.png (1024x1024)
        Expanded(
          child: _PureBentoCard(
            surfaceGradientColors: const [Color(0xFFFFFFFF), Color(0xFFE5E5EA)],
            glowColor: const Color(0xFFC7C7CC),
            accentColor: const Color(0xFFD1D1D6),
            hasPill: true,
            height: 112,
            onTap: onChatSorpresaTap,
            stickerAssetPath: 'assets/images/MEET.png',
            stickerSemanticLabel: 'Sticker Meet Chat Sorpresa',
            stickerSize: const Size(64, 64),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 22.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: PandlyStickerPressable(
                  text: 'Meet',
                  style: PandlyStickerPresets.pandlyRed(
                    fontSize: 21,
                  ),
                  onTap: onChatSorpresaTap,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),

        // Card 2: Black Surface — Sticker coral luminoso (Voice) + Asset ASSET_2.png (1024x1024)
        Expanded(
          child: _PureBentoCard(
            surfaceGradientColors: const [Color(0xFF2C2C2E), Color(0xFF1C1C1E)],
            glowColor: const Color(0xFF3A3A3C),
            accentColor: const Color(0xFF48484A),
            hasPill: true,
            height: 112,
            onTap: onVozSorpresaTap,
            stickerAssetPath: 'assets/images/ASSET_2.png',
            stickerSemanticLabel: 'Sticker Voice Voz Sorpresa',
            stickerSize: const Size(64, 64),
            child: Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 22.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: PandlyStickerPressable(
                  text: 'Voice',
                  style: PandlyStickerPresets.coralLuminous(
                    fontSize: 20,
                  ),
                  onTap: onVozSorpresaTap,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),

        // Card 3: Red Surface — Sticker marfil cálido (Drifting Bottle) + Asset ASSET.png (1536x1024 3:2 ratio)
        Expanded(
          child: _PureBentoCard(
            surfaceGradientColors: const [Color(0xFFFF453A), Color(0xFFD70015)],
            glowColor: const Color(0xFFD70015),
            accentColor: const Color(0xFFFF453A),
            hasPill: true,
            height: 112,
            onTap: onCartaErranteTap,
            stickerAssetPath: 'assets/images/ASSET.png',
            stickerSemanticLabel: 'Sticker Carta Errante Drifting Bottle',
            stickerSize: const Size(81, 54), // True 3:2 aspect ratio matching 1536x1024 source
            child: Padding(
              padding: const EdgeInsets.only(left: 6.0, top: 22.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: PandlyStickerPressable(
                  text: 'Drifting\nBottle',
                  maxLines: 2,
                  textAlign: TextAlign.left,
                  style: PandlyStickerPresets.warmIvory(
                    fontSize: 13.0,
                  ),
                  onTap: onCartaErranteTap,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PureBentoCard extends StatefulWidget {
  const _PureBentoCard({
    required this.surfaceGradientColors,
    required this.glowColor,
    required this.accentColor,
    this.child,
    this.onTap,
    this.hasPill = false,
    this.height = 112,
    this.stickerAssetPath,
    this.stickerSemanticLabel,
    this.stickerSize = const Size(64, 64),
  });

  final List<Color> surfaceGradientColors;
  final Color glowColor;
  final Color accentColor;
  final Widget? child;
  final VoidCallback? onTap;
  final bool hasPill;
  final double height;
  final String? stickerAssetPath;
  final String? stickerSemanticLabel;
  final Size stickerSize;

  @override
  State<_PureBentoCard> createState() => _PureBentoCardState();
}

class _PureBentoCardState extends State<_PureBentoCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _springController;
  double _tiltX = 0.0;
  double _tiltY = 0.0;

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

  void _animateSpring(double target, {double velocity = 0.0}) {
    final simulation = SpringSimulation(
      PandlyMotion.jellySpring,
      _springController.value,
      target,
      velocity,
    );
    _springController.animateWith(simulation);
  }

  void _onPointerMove(PointerMoveEvent event, Size boxSize) {
    if (boxSize.width == 0 || boxSize.height == 0) return;
    final dx = (event.localPosition.dx / boxSize.width - 0.5) * 2;
    final dy = (event.localPosition.dy / boxSize.height - 0.5) * 2;
    setState(() {
      _tiltX = dx * 0.09; // 3D Radian Tilt
      _tiltY = -dy * 0.09;
    });
  }

  void _resetTilt() {
    if (_tiltX != 0.0 || _tiltY != 0.0) {
      setState(() {
        _tiltX = 0.0;
        _tiltY = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxSize = Size(constraints.maxWidth, widget.height);
        return Listener(
          onPointerMove: (e) => _onPointerMove(e, boxSize),
          onPointerCancel: (_) => _resetTilt(),
          onPointerUp: (_) => _resetTilt(),
          child: AnimatedBuilder(
            animation: _springController,
            builder: (context, child) {
              final pressAmount = _springController.value.clamp(0.0, 1.0);
              final scale = (1.0 - (0.03 * pressAmount)).clamp(0.93, 1.05);

              //  Steve Jobs 3D Parallax Tilt Matrix
              final transform3D = Matrix4.identity()
                ..setEntry(3, 2, 0.001) // Perspective focal length
                ..rotateX(_tiltY)
                ..rotateY(_tiltX)
                ..scale(scale);

              final cardBorder = PandlyEulerPillSquircleBorder(
                cornerRadius: 20,
                hasPill: widget.hasPill,
                pillWidth: 64.0,
                pillHeight: 18.0,
                side: BorderSide(
                  color: Color.lerp(
                    widget.accentColor.withAlpha(80),
                    widget.accentColor,
                    pressAmount,
                  )!,
                  width: 1.2,
                ),
              );

              return GestureDetector(
                onTapDown: (_) => _animateSpring(1.0, velocity: 2.0),
                onTapUp: (_) => _animateSpring(0.0, velocity: -2.0),
                onTapCancel: () {
                  _animateSpring(0.0, velocity: -1.0);
                  _resetTilt();
                },
                onTap: () {
                  HapticFeedback.lightImpact();
                  // 🚀 Guillermo Rauch 12ms Optimistic Morph Scale Pulse
                  _animateSpring(0.6, velocity: 3.0);
                  Future.delayed(const Duration(milliseconds: 12), () {
                    if (mounted) {
                      _animateSpring(0.0, velocity: -2.0);
                      widget.onTap?.call();
                    }
                  });
                },
                child: Transform(
                  transform: transform3D,
                  alignment: Alignment.center,
                  child: RepaintBoundary(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: widget.height,
                          decoration: ShapeDecoration(
                            shape: cardBorder,
                            gradient: LinearGradient(
                              colors: widget.surfaceGradientColors,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shadows: [
                              BoxShadow(
                                color: widget.glowColor.withValues(alpha: 0.16 + (0.12 * pressAmount)),
                                blurRadius: 10 + (6 * pressAmount),
                                spreadRadius: -1,
                                offset: Offset(-_tiltX * 12, _tiltY * 12),
                              ),
                              BoxShadow(
                                color: Colors.black.withAlpha(80),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ClipPath(
                            clipper: ShapeBorderClipper(
                              shape: cardBorder,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: _NeumorphicBentoInnerCanvas(
                                hasPill: widget.hasPill,
                                surfaceGradientColors: widget.surfaceGradientColors,
                                onTap: widget.onTap,
                                child: widget.child,
                              ),
                            ),
                          ),
                        ),

                        if (widget.stickerAssetPath != null)
                          Positioned(
                            right: -16,
                            bottom: -18,
                            child: Transform.translate(
                              offset: Offset(_tiltX * 16, -_tiltY * 16),
                              child: PandlyFeedSticker(
                                assetPath: widget.stickerAssetPath!,
                                style: PandlyFeedStickerPresets.feedMedium.copyWith(
                                  logicalSize: widget.stickerSize,
                                  fit: BoxFit.contain,
                                ),
                                semanticLabel: widget.stickerSemanticLabel ?? 'Sticker Bento',
                                onTap: widget.onTap,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// Inner Bento Container (Clean pure color gradient canvas without white shine)
class _NeumorphicBentoInnerCanvas extends StatelessWidget {
  const _NeumorphicBentoInnerCanvas({
    required this.hasPill,
    required this.surfaceGradientColors,
    this.onTap,
    this.child,
  });

  final bool hasPill;
  final List<Color> surfaceGradientColors;
  final VoidCallback? onTap;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final innerBorder = PandlyEulerPillSquircleBorder(
      cornerRadius: 16,
      hasPill: hasPill,
      pillWidth: 52.0,
      pillHeight: 14.0,
      side: BorderSide.none,
    );

    return SizedBox.expand(
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: innerBorder),
        child: Container(
          decoration: ShapeDecoration(
            shape: innerBorder,
            gradient: LinearGradient(
              colors: surfaceGradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
