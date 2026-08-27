import 'dart:async';
import 'package:flutter/material.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import '../../design_system/liquid_glass/rolu_glass_styles.dart';

/// Pre-warms GPU Shader Pipelines (Vulkan / Skia / Impeller) during app launch.
/// Eliminates initial 8ms-16ms shader compilation jank on low-end devices.
class ShaderWarmupService {
  ShaderWarmupService._();

  static final ShaderWarmupService instance = ShaderWarmupService._();

  bool _isWarmedUp = false;
  bool get isWarmedUp => _isWarmedUp;

  /// Pre-warms Liquid Glass shaders offscreen before the main UI is presented.
  Future<void> warmUpShaders(BuildContext context) async {
    if (_isWarmedUp) return;

    try {
      final overlayState = Overlay.of(context, rootOverlay: true);
      late OverlayEntry entry;

      final completer = Completer<void>();

      entry = OverlayEntry(
        builder: (context) {
          // Offscreen 1x1 pixel warm-up pass forcing GPU driver compilation
          return const Positioned(
            left: -100,
            top: -100,
            width: 1,
            height: 1,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.01,
                child: LiquidGlassLens(
                  style: RoluLiquidGlassStyles.adaptiveDock,
                  child: SizedBox(width: 1, height: 1),
                ),
              ),
            ),
          );
        },
      );

      overlayState.insert(entry);

      // Allow 2 frames to flush GPU rasterizer pipeline
      await WidgetsBinding.instance.endOfFrame;
      await Future<void>.delayed(const Duration(milliseconds: 32));

      entry.remove();
      _isWarmedUp = true;
      completer.complete();
    } catch (_) {
      // Graceful fallback if overlay is unavailable
      _isWarmedUp = true;
    }
  }
}

/// A wrapper widget that triggers GPU Shader Warmup on launch.
class ShaderWarmupOverlay extends StatefulWidget {
  const ShaderWarmupOverlay({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  State<ShaderWarmupOverlay> createState() => _ShaderWarmupOverlayState();
}

class _ShaderWarmupOverlayState extends State<ShaderWarmupOverlay> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ShaderWarmupService.instance.warmUpShaders(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
