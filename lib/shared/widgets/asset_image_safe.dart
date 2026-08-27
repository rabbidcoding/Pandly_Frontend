import 'package:flutter/material.dart';
import '../../core/theme/pandly_colors.dart';

class AssetImageSafe extends StatelessWidget {
  const AssetImageSafe({
    required this.assetPath,
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallbackWidget,
    this.maxDecodeLogicalWidth,
  });

  final String assetPath;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? fallbackWidget;

  /// Largest logical width this image can legitimately occupy on screen,
  /// including any transform headroom (e.g. parallax/press scale).
  ///
  /// When set, decode is bounded to `ceil(value * devicePixelRatio)` physical
  /// pixels along the width axis; height follows the source aspect ratio.
  /// For every current call site the width axis provably governs the
  /// BoxFit.cover/contain scale factor (mapped in PERFORMANCE_AUDIT_PANDLY.md),
  /// so a single-axis bound never under-decodes. Null keeps legacy unbounded
  /// full-master decode behavior.
  final double? maxDecodeLogicalWidth;

  /// Exact [ImageProvider] equivalent to what this widget resolves for
  /// [assetPath] under a [logicalWidth] bound at [devicePixelRatio].
  ///
  /// Use it for precacheImage calls so warmed entries and displayed widgets
  /// share one cache key instead of holding duplicate decodes.
  static ImageProvider boundedProvider(
    String assetPath, {
    required double logicalWidth,
    required double devicePixelRatio,
  }) {
    return ResizeImage(
      AssetImage(assetPath),
      width: (logicalWidth * devicePixelRatio).ceil(),
      allowUpscaling: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bound = maxDecodeLogicalWidth;
    final int? cacheWidth = bound == null
        ? null
        : (bound * MediaQuery.devicePixelRatioOf(context)).ceil();

    return Image.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      cacheWidth: cacheWidth,
      errorBuilder: (context, error, stackTrace) {
        if (fallbackWidget != null) return fallbackWidget!;
        return Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                PandlyColors.slateGlass,
                PandlyColors.softGraphite,
                Color(0x33FF2D20),
              ],
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.image_outlined,
              color: PandlyColors.coolSilver,
              size: 24,
            ),
          ),
        );
      },
    );
  }
}
