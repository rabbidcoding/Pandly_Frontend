import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import '../../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../../shared/widgets/asset_image_safe.dart';
import 'post_models.dart';

/// ─────────────────────────────────────────────────────────────────────────
/// COVER IMAGE — forced-horizontal banner (16:9) with superellipse corners.
///
/// SMART ADAPTATION (per spec):
/// The cover layout is ALWAYS horizontal regardless of the source image.
/// If the source is vertical/square, BoxFit.cover crops it centered.
/// TODO(UI): when the source is vertical, surface an "Ajustar imagen"
/// action (focal-point picker / keep-vertical option) before publishing.
/// TODO(BACKEND): the crop/focal metadata should persist with the post
/// (e.g. `coverFocal: {x, y}` on PostDto) so every client crops alike.
/// ─────────────────────────────────────────────────────────────────────────
class PostCoverImage extends StatelessWidget {
  const PostCoverImage({super.key, required this.image});

  final PostImage image;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = w / (16 / 9);
        return ClipPath(
          clipper: const PandlySquircleClipper(
            cornerRadius: 22,
            exponent: PandlyExponent.squircle,
          ),
          child: SizedBox(
            width: w,
            height: h,
            child: AssetImageSafe(
              assetPath: image.asset,
              fit: BoxFit.cover,
              maxDecodeLogicalWidth: 500,
            ),
          ),
        );
      },
    );
  }
}

/// ─────────────────────────────────────────────────────────────────────────
/// VERTICAL IMAGE — single portrait image with TRUE runtime dimension
/// detection: the slot aspect ratio is resolved from the actual decoded
/// image via ImageStream (frontend detects the real measurements, per
/// spec), clamped to a sane portrait range. Fallback 3:4 while loading.
/// ─────────────────────────────────────────────────────────────────────────
class PostVerticalImage extends StatefulWidget {
  const PostVerticalImage({super.key, required this.image});

  final PostImage image;

  @override
  State<PostVerticalImage> createState() => _PostVerticalImageState();
}

class _PostVerticalImageState extends State<PostVerticalImage> {
  double? _detectedRatio; // width / height, resolved at runtime
  ImageStream? _stream;
  ImageStreamListener? _listener;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant PostVerticalImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.image.asset != widget.image.asset) _resolve();
  }

  void _resolve() {
    _stream?.removeListener(_listener!);
    final provider = AssetImage(widget.image.asset);
    final stream = provider.resolve(createLocalImageConfiguration(context));
    _listener = ImageStreamListener((info, _) {
      final ui.Image img = info.image;
      if (mounted && (img.width / img.height) != _detectedRatio) {
        setState(() => _detectedRatio = img.width / img.height);
      }
    });
    _stream = stream..addListener(_listener!);
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;

        // Runtime-detected ratio wins; declared dims are the fallback;
        // 3:4 portrait is the last-resort placeholder while decoding.
        final ratio = _detectedRatio ??
            (widget.image.width > 0
                ? widget.image.width / widget.image.height
                : 3 / 4);
        // Clamp: never flatter than square, never taller than 9:16.
        final clamped = ratio.clamp(9 / 16, 1.0);
        final h = (w / clamped).clamp(0.0, 460.0);

        return ClipPath(
          clipper: const PandlySquircleClipper(
            cornerRadius: 22,
            exponent: PandlyExponent.squircle,
          ),
          child: SizedBox(
            width: w,
            height: h,
            child: AssetImageSafe(
              assetPath: widget.image.asset,
              fit: BoxFit.cover,
              maxDecodeLogicalWidth: 500,
            ),
          ),
        );
      },
    );
  }
}
