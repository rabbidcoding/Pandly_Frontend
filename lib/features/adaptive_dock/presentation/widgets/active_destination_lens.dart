import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import '../../../../core/motion/inertial_optics_controller.dart';
import '../../../../core/motion/pandly_motion.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../domain/adaptive_dock_destination.dart';

class ActiveDestinationLens extends StatefulWidget {
  const ActiveDestinationLens({
    required this.selectedIndex,
    required this.screenWidth,
    required this.destinations,
    required this.isComposerMode,
    super.key,
    this.onTap,
    this.onDestinationSelected,
  });

  final int selectedIndex;
  final double screenWidth;

  /// Canonical destination registry. The lens MUST render the selected
  /// destination's own [AdaptiveDockDestination.activeIcon] — a private
  /// hardcoded icon map here would drift from the dock row and could
  /// announce an unrelated symbol for the selected tab.
  final List<AdaptiveDockDestination> destinations;
  final bool isComposerMode;
  final VoidCallback? onTap;
  final ValueChanged<int>? onDestinationSelected;

  @override
  State<ActiveDestinationLens> createState() => _ActiveDestinationLensState();
}

/// Identity-stable [LiquidGlassStyle] provider for the destination lens.
///
/// The lens glass configuration depends ONLY on the drag/morph expand factor,
/// never on the breathing or sensor phases. Caching by exact expand-factor
/// value lets RenderLiquidGlassLens's identical-instance setter guards skip
/// markNeedsPaint on breathing-only frames, eliminating idle backdrop-filter
/// re-runs while producing byte-identical style values.
class LensStyleCache {
  LiquidGlassStyle? _style;
  double? _expandFactor;

  LiquidGlassStyle styleFor(double expandFactor) {
    final cached = _style;
    if (cached != null && _expandFactor == expandFactor) {
      return cached;
    }
    _expandFactor = expandFactor;
    return _style = LiquidGlassStyle(
      shape: LiquidGlassShape.squircle(
        cornerRadius: lerpDouble(14.0, 26.0, expandFactor)!,
        clipQuality: LiquidGlassClipQuality.exact,
        borderType: const OpticalBorder(
          borderSaturation: 1.25,
          ambientIntensity: 1.35,
          borderSolidity: 0.0,
        ),
      ),
      appearance: const LiquidGlassAppearance(
        color: Color(0x06FFFFFF),
        saturation: 1.22,
      ),
      refraction: LiquidGlassRefraction(
        distortion: lerpDouble(0.06, 0.14, expandFactor)!,
        distortionWidth: 28,
        magnification: lerpDouble(1.04, 1.16, expandFactor)!,
        chromaticAberration: 0.006,
      ),
    );
  }
}

class _ActiveDestinationLensState extends State<ActiveDestinationLens>
    with TickerProviderStateMixin {
  late final AnimationController _morphController;
  late final AnimationController _snapController;
  late final AnimationController _breathingController;
  late final Animation<double> _expandAnimation;
  late final Animation<double> _snapAnimation;
  late final Animation<double> _breathingAnimation;
  late final InertialOpticsController _inertialController;
  final LensStyleCache _styleCache = LensStyleCache();

  double _dragPositionX = 0.0;
  double _snapStartX = 0.0;
  double _snapTargetX = 0.0;
  double _stretchX = 0.0;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _inertialController = InertialOpticsController.shared();
    _inertialController.addListener(_onInertialUpdate);

    _morphController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );

    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );

    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4200),
    );

    _expandAnimation = CurvedAnimation(
      parent: _morphController,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeInCubic,
    );

    _snapAnimation = CurvedAnimation(
      parent: _snapController,
      curve: PandlyCurves.appleSpringOverShoot,
    );

    _breathingAnimation = CurvedAnimation(
      parent: _breathingController,
      curve: Curves.easeInOutSine,
    );

    _breathingController.repeat(reverse: true);

    _snapController.addListener(() {
      if (!_isDragging) {
        setState(() {
          _dragPositionX = lerpDouble(
            _snapStartX,
            _snapTargetX,
            _snapAnimation.value,
          )!;
        });
      }
    });

    _dragPositionX = _calculateXForIndex(widget.selectedIndex);
  }

  @override
  void didUpdateWidget(covariant ActiveDestinationLens oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex && !_isDragging) {
      final targetX = _calculateXForIndex(widget.selectedIndex);
      _animateToPosition(targetX);
    }
  }

  void _onInertialUpdate() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _inertialController.removeListener(_onInertialUpdate);
    InertialOpticsController.releaseShared();
    _morphController.dispose();
    _snapController.dispose();
    _breathingController.dispose();
    super.dispose();
  }

  double _calculateXForIndex(int index) {
    final clampedDockWidth = (widget.screenWidth - 32.0).clamp(320.0, 420.0);
    final innerRowWidth = clampedDockWidth - 12.0;
    final step = innerRowWidth / 5.0;
    return 6.0 + (index + 0.5) * step;
  }

  int _calculateIndexFromX(double localX) {
    final clampedDockWidth = (widget.screenWidth - 32.0).clamp(320.0, 420.0);
    final innerRowWidth = clampedDockWidth - 12.0;
    final step = innerRowWidth / 5.0;

    // Luke Wroblewski Ergonomic Dynamic Thumb Slop (+6dp expansion at outer bounds)
    if (localX <= (6.0 + step - 6.0)) return 0;
    if (localX >= (6.0 + (step * 4.0) + 6.0)) return 4;

    final relativeX = localX - 6.0;
    final index = (relativeX / step).floor().clamp(0, 4);
    return index;
  }

  // GELATINOUS-SLIME-PHYSICS: Real Velocity Handoff & SpringSimulation
  void _animateToPosition(double targetX, {double releaseVelocity = 0.0}) {
    _snapStartX = _dragPositionX;
    _snapTargetX = targetX;
    _snapController.stop();

    final distance = (targetX - _snapStartX).abs();
    final initialVelocity = distance > 0.1 ? (releaseVelocity / distance) : 0.0;

    final simulation = SpringSimulation(
      PandlyMotion.jellySpring,
      0.0,
      1.0,
      initialVelocity.clamp(-14.0, 14.0),
    );

    _snapController.animateWith(simulation);

    _morphController.forward(from: 0.0).then((_) {
      Future.delayed(const Duration(milliseconds: 140), () {
        if (mounted && !_isDragging) {
          _morphController.reverse();
        }
      });
    });
  }

  void _onPanStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
      _morphController.forward();
    });
  }

  IconData _iconForIndex(int index) {
    if (widget.destinations.isEmpty) return Icons.home_rounded;
    final safeIndex = index.clamp(0, widget.destinations.length - 1);
    return widget.destinations[safeIndex].activeIcon;
  }

  String _labelForIndex(int index) {
    if (widget.destinations.isEmpty) return '';
    final safeIndex = index.clamp(0, widget.destinations.length - 1);
    final destination = widget.destinations[safeIndex];
    return destination.semanticLabel ?? destination.label;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final oldTargetIndex = _calculateIndexFromX(_dragPositionX);

    final clampedDockWidth = (widget.screenWidth - 32.0).clamp(320.0, 420.0);
    final innerRowWidth = clampedDockWidth - 12.0;
    final step = innerRowWidth / 5.0;

    // Dynamic Thumb Slop: Outer bounds extended +6dp for ergonomic thumb reach
    final minX = 6.0 + (0.5 * step) - 6.0;
    final maxX = 6.0 + (4.5 * step) + 6.0;

    setState(() {
      _dragPositionX += details.delta.dx;

      // Enhanced Gelatinous Slime deformation physics (Cylindrical fluid stretch on lateral motion)
      final velocityMagnitude = details.delta.dx.abs();
      if (_dragPositionX < minX || _dragPositionX > maxX) {
        _stretchX = (velocityMagnitude * 2.2 - 14.0).clamp(-14.0, 32.0);
      } else {
        _stretchX = (velocityMagnitude * 5.2).clamp(0.0, 58.0);
      }
    });

    final newTargetIndex = _calculateIndexFromX(_dragPositionX);
    if (newTargetIndex != oldTargetIndex) {
      // Positional Haptic Tick per Icon Crossing
      HapticFeedback.selectionClick();

      // Update destination selection under lens (excluding index 2 during drag)
      if (widget.onDestinationSelected != null && newTargetIndex != 2) {
        widget.onDestinationSelected!(newTargetIndex);
      }
    }
  }

  void _onPanEnd(DragEndDetails details) {
    final nearestIndex = _calculateIndexFromX(_dragPositionX);
    final finalX = _calculateXForIndex(nearestIndex);

    // Trigger tab/composer mode upon finger release
    if (widget.onDestinationSelected != null) {
      widget.onDestinationSelected!(nearestIndex);
    }

    final releaseVelocity = details.velocity.pixelsPerSecond.dx;

    setState(() {
      _isDragging = false;
      _stretchX = 0.0;
    });

    // Magnetic spring snap to nearest icon center
    _animateToPosition(finalX, releaseVelocity: releaseVelocity);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isComposerMode) return const SizedBox.shrink();

    // Read once per State.build, not once per animation frame: keeps the
    // MediaQuery dependency registered at build scope instead of re-binding
    // inside every breathing/snap tick.
    final isReducedMotion = MediaQuery.disableAnimationsOf(context);

    final currentIndex = _calculateIndexFromX(_dragPositionX);
    final activeLensIcon = _iconForIndex(currentIndex);
    final activeLensLabel = _labelForIndex(currentIndex);

    return AnimatedBuilder(
      animation: Listenable.merge(
          [_morphController, _snapController, _breathingController]),
      builder: (context, child) {
        final expandFactor = _expandAnimation.value;

        // Steve Jobs Idle Breathing: Ultra-subtle refractive oscillation when resting at 14 breaths/min
        final breathValue = _breathingAnimation.value;
        final breathDeltaY = (!isReducedMotion && !_isDragging)
            ? (math.sin(breathValue * 2 * math.pi) * 0.4)
            : 0.0;
        final breathScale = (!isReducedMotion && !_isDragging)
            ? (1.0 + (math.sin(breathValue * 2 * math.pi) * 0.006))
            : 1.0;

        // Gelatinous Slime Cylindrical Dimensions (Volume-preserving fluid physics)
        final slimeCompressY = (_stretchX.abs() / 58.0) * 4.5;
        final baseWidth =
            (lerpDouble(50.0, 74.0, expandFactor)! + _stretchX) * breathScale;
        final baseHeight =
            (lerpDouble(36.0, 58.0, expandFactor)! - slimeCompressY)
                    .clamp(32.0, 60.0) *
                breathScale;
        final bottomOffset = lerpDouble(14.0, 3.0, expandFactor)! +
            breathDeltaY +
            (slimeCompressY * 0.5);

        final tiltOffset =
            isReducedMotion ? Offset.zero : _inertialController.offset;

        return Positioned(
          bottom: bottomOffset,
          left: _dragPositionX - (baseWidth / 2),
          // Selected-destination semantics live INSIDE the Positioned so the
          // Stack parent-data chain stays intact (ΩUX-F1 §35: role + label +
          // selected state for the active destination).
          child: Semantics(
            label: activeLensLabel,
            selected: true,
            button: true,
            excludeSemantics: true,
            child: GestureDetector(
              onPanStart: _onPanStart,
              onPanUpdate: _onPanUpdate,
              onPanEnd: _onPanEnd,
              onTapDown: (_) {
                _morphController.forward();
              },
              onTapUp: (_) {
                if (widget.onTap != null) widget.onTap!();
                Future.delayed(const Duration(milliseconds: 160), () {
                  if (mounted && !_isDragging) {
                    _morphController.reverse();
                  }
                });
              },
              onTapCancel: () {
                if (mounted && !_isDragging) {
                  _morphController.reverse();
                }
              },
              child: SizedBox(
                width: baseWidth,
                height: baseHeight,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    // Outer Ambient Glow & Soft Drop Shadow (100% Pure Crystal Glass Shadow)
                    if (expandFactor > 0.05)
                      Container(
                        width: baseWidth,
                        height: baseHeight,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(baseHeight * 0.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withAlpha((100 * expandFactor).round()),
                              blurRadius: 12 * expandFactor,
                              offset: const Offset(0, 4),
                            ),
                            BoxShadow(
                              color: Colors.white
                                  .withAlpha((35 * expandFactor).round()),
                              blurRadius: 14 * expandFactor,
                            ),
                          ],
                        ),
                      ),

                    // Liquid Glass Cylindrical Lens Surface (100% Completely Transparent Liquid Glass in Motion)
                    // Glass material depends only on expandFactor; the cache
                    // returns the SAME instance on breathing-only frames so
                    // the render object skips redundant paint invalidation.
                    LiquidGlassLens(
                      style: _styleCache.styleFor(expandFactor),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Top Rainbow / Prismatic Rim Highlight (Shifted by Inertial Sensor Tilt Offset <= 1.5mm)
                          Positioned(
                            top: (0.0 + tiltOffset.dy).clamp(-2.5, 2.5),
                            left: (12.0 + tiltOffset.dx).clamp(4.0, 20.0),
                            right: (12.0 - tiltOffset.dx).clamp(4.0, 20.0),
                            height: 1.5,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(1),
                                gradient: const LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    Color(0xCC00E5FF), // Prismatic Cyan
                                    Color(0xCCFFD700), // Prismatic Gold
                                    Color(0xCCFF2D20), // Prismatic Magenta/Red
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Bottom Rainbow / Spectral Dispersion Line (Shifted by Inertial Sensor Tilt Offset <= 1.5mm)
                          Positioned(
                            bottom: (0.0 - tiltOffset.dy).clamp(-2.5, 2.5),
                            left: (14.0 - tiltOffset.dx).clamp(6.0, 22.0),
                            right: (14.0 + tiltOffset.dx).clamp(6.0, 22.0),
                            height: 1.5,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(1),
                                gradient: const LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    Color(0xBBFF007F), // Violet/Pink
                                    Color(0xBB00E5FF), // Cyan
                                    Color(0xBB76FF03), // Lime
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Magnified White Active Icon Under Lens (Optical Magnifying Lens Effect)
                          Center(
                            child: Transform.scale(
                              scale: lerpDouble(1.0, 1.28, expandFactor)!,
                              child: Icon(
                                activeLensIcon,
                                color: PandlyColors.snowWhite,
                                size: lerpDouble(22.0, 26.0, expandFactor)!,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
