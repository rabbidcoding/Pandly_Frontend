import 'package:flutter/material.dart';
import '../../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../../shared/widgets/asset_image_safe.dart';
import 'post_models.dart';

/// Adaptive square-superellipse image grid for posts.
/// Cell arrangement is INTELLIGENT by image count:
///
///   1 → single square (capped height)
///   2 → 2 columns
///   3 → 3 columns, one row
///   4 → 2×2
///   5 → 3 + 2
///   6 → 3 + 3   (the canonical Pandly post grid)
///
/// All cells are square with superellipse corners; images crop with
/// BoxFit.cover. Grid format requires 2..6 images — single images are
/// routed to cover/vertical layouts by [detectPostFormat].
class PostImageGrid extends StatelessWidget {
  const PostImageGrid({super.key, required this.images});

  final List<PostImage> images;

  static const double _gap = 6;
  static const double _radius = 18;

  @override
  Widget build(BuildContext context) {
    // Defensive cap — server should never send >6 (see detectPostFormat).
    final imgs = images.take(6).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        switch (imgs.length) {
          case 1:
            return _cell(imgs[0], w, w.clamp(0.0, 320.0));
          case 2:
            return _row(imgs, w, 2);
          case 3:
            return _row(imgs, w, 3);
          case 4:
            return Column(
              children: [
                _row(imgs.sublist(0, 2), w, 2),
                const SizedBox(height: _gap),
                _row(imgs.sublist(2, 4), w, 2),
              ],
            );
          case 5:
            return Column(
              children: [
                _row(imgs.sublist(0, 3), w, 3),
                const SizedBox(height: _gap),
                _row(imgs.sublist(3, 5), w, 3),
              ],
            );
          default: // 6 → 3 + 3
            return Column(
              children: [
                _row(imgs.sublist(0, 3), w, 3),
                const SizedBox(height: _gap),
                _row(imgs.sublist(3, 6), w, 3),
              ],
            );
        }
      },
    );
  }

  Widget _row(List<PostImage> imgs, double w, int cols) {
    final cell = (w - _gap * (cols - 1)) / cols;
    return Row(
      children: [
        for (var i = 0; i < imgs.length; i++) ...[
          if (i > 0) const SizedBox(width: _gap),
          _cell(imgs[i], cell, cell),
        ],
      ],
    );
  }

  Widget _cell(PostImage img, double width, double height) {
    return ClipPath(
      clipper: const PandlySquircleClipper(
        cornerRadius: _radius,
        exponent: PandlyExponent.squircle,
      ),
      child: SizedBox(
        width: width,
        height: height,
        child: AssetImageSafe(
          assetPath: img.asset,
          fit: BoxFit.cover,
          // Decode bound ≈ cell width ×2 (crispness on 2x DPR), capped.
          maxDecodeLogicalWidth: (width * 2).clamp(120.0, 500.0),
        ),
      ),
    );
  }
}
