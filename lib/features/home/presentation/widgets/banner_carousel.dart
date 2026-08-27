import 'dart:async';

import 'package:flutter/material.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../shared/widgets/asset_image_safe.dart';

/// Apple-style full-bleed banner carousel.
/// One superellipse banner centered per turn; neighbors peek as a thin
/// strip flush against the screen edges. Continuous physics motion:
/// BouncingScrollPhysics rubber-band + PageScrollPhysics spring settle,
/// with a live depth-scale driven by the raw page offset (no steps).
class PandlyBannerCarousel extends StatefulWidget {
  const PandlyBannerCarousel({super.key});

  static const _banners = <String>[
    'assets/images/BANNER_1.png',
    'assets/images/BANNER_2.png',
    'assets/images/BANNER_3.jpeg',
    'assets/images/BANNER_4.jpg',
  ];

  @override
  State<PandlyBannerCarousel> createState() => _PandlyBannerCarouselState();
}

class _PandlyBannerCarouselState extends State<PandlyBannerCarousel> {
  late final PageController _controller;
  Timer? _autoTimer;

  /// Virtual start page: multiple of the banner count so BANNER_1 opens
  /// centered, with neighbors peeking on BOTH sides from the first frame.
  static const _kInitialPage = 1000;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.88, initialPage: _kInitialPage);
    _startAutoAdvance();
  }

  /// Gentle auto-advance; any user touch resets the cadence so the
  /// carousel never fights the finger.
  void _startAutoAdvance() {
    _autoTimer?.cancel();
    _autoTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_controller.hasClients) return;
      _controller.nextPage(
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 122,
      child: Listener(
        onPointerDown: (_) => _startAutoAdvance(),
        child: PageView.builder(
        controller: _controller,
        // Infinite loop: always one banner centered, always neighbors on
        // both sides — no first/last dead ends.
        itemCount: null,
        // Continuous Apple feel: iOS rubber-band at edges + spring page snap.
        physics: const BouncingScrollPhysics(parent: PageScrollPhysics()),
        clipBehavior: Clip.none,
        itemBuilder: (context, index) {
          final asset = PandlyBannerCarousel
              ._banners[index % PandlyBannerCarousel._banners.length];
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              // Physical depth: scale follows the continuous page offset so
              // banners grow/shrink fluidly during the drag and settle —
              // no discrete states, it just moves.
              var scale = 0.94;
              if (_controller.hasClients && _controller.position.haveDimensions) {
                final page = _controller.page ?? index.toDouble();
                final delta = (page - index).abs().clamp(0.0, 1.0);
                // Smoothstep for buttery continuity.
                final t = Curves.easeOutCubic.transform(1.0 - delta);
                scale = 0.94 + (0.06 * t);
              }
              return Transform.scale(
                scale: scale,
                child: child,
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: ClipPath(
                clipper: const PandlySquircleClipper(
                  cornerRadius: 22,
                  exponent: PandlyExponent.squircle,
                ),
                child: AssetImageSafe(
                  assetPath: asset,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  maxDecodeLogicalWidth: 420,
                ),
              ),
            ),
          );
        },
        ),
      ),
    );
  }
}
