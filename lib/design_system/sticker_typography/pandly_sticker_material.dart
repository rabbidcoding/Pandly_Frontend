import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_shaders/flutter_shaders.dart';
import '../../core/motion/inertial_optics_controller.dart';

class PandlyStickerMaterial extends StatefulWidget {
  const PandlyStickerMaterial({
    super.key,
    required this.child,
    this.enabled = true,
    this.interactiveLight = true,
    this.useInertialSensors = true,
    this.animateGrain = false,
    this.bevelStrength = 9,
    this.specularPower = 62,
    this.specularStrength = 0.38,
    this.grainStrength = 0.018,
    this.noiseScale = 118,
    this.lightZ = 0.34,
  })  : assert(bevelStrength >= 0),
        assert(specularPower >= 1),
        assert(specularStrength >= 0),
        assert(grainStrength >= 0),
        assert(noiseScale > 0),
        assert(lightZ > 0);

  final Widget child;
  final bool enabled;
  final bool interactiveLight;
  final bool useInertialSensors;
  final bool animateGrain;

  final double bevelStrength;
  final double specularPower;
  final double specularStrength;
  final double grainStrength;
  final double noiseScale;
  final double lightZ;

  @override
  State<PandlyStickerMaterial> createState() =>
      _PandlyStickerMaterialState();
}

class _PandlyStickerMaterialState
    extends State<PandlyStickerMaterial>
    with SingleTickerProviderStateMixin {
  static const _shaderAsset =
      'shaders/pandly_sticker_material.frag';

  late final AnimationController _clock;
  InertialOpticsController? _inertialController;

  Offset? _pointerLocal;

  @override
  void initState() {
    super.initState();

    _clock = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    );

    if (widget.useInertialSensors) {
      _initInertialSensors();
    }

    _syncClock();
  }

  void _initInertialSensors() {
    _inertialController = InertialOpticsController.shared();
    _inertialController?.addListener(_onInertialUpdate);
  }

  void _onInertialUpdate() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void didUpdateWidget(
    covariant PandlyStickerMaterial oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.useInertialSensors != widget.useInertialSensors) {
      if (widget.useInertialSensors) {
        _initInertialSensors();
      } else {
        _inertialController?.removeListener(_onInertialUpdate);
        InertialOpticsController.releaseShared();
        _inertialController = null;
      }
    }

    if (oldWidget.enabled != widget.enabled ||
        oldWidget.animateGrain != widget.animateGrain) {
      _syncClock();
    }
  }

  void _syncClock() {
    if (widget.enabled && widget.animateGrain) {
      if (!_clock.isAnimating) {
        _clock.repeat();
      }
    } else {
      _clock.stop();
      _clock.value = 0;
    }
  }

  void _updatePointer(PointerEvent event) {
    if (!widget.interactiveLight) return;

    final next = event.localPosition;

    if (_pointerLocal == next) return;

    setState(() {
      _pointerLocal = next;
    });
  }

  void _clearPointer(PointerExitEvent event) {
    if (!widget.interactiveLight) return;

    setState(() {
      _pointerLocal = null;
    });
  }

  @override
  void dispose() {
    _inertialController?.removeListener(_onInertialUpdate);
    InertialOpticsController.releaseShared();
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;

    final tiltOffset = widget.useInertialSensors
        ? (_inertialController?.offset ?? Offset.zero)
        : Offset.zero;

    return MouseRegion(
      onExit: _clearPointer,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: _updatePointer,
        onPointerMove: _updatePointer,
        onPointerHover: _updatePointer,
        child: ShaderBuilder(
          (
            BuildContext context,
            ui.FragmentShader shader,
            Widget? child,
          ) {
            return AnimatedBuilder(
              animation: _clock,
              child: child,
              builder: (
                BuildContext context,
                Widget? sampledChild,
              ) {
                return AnimatedSampler(
                  (
                    ui.Image image,
                    Size size,
                    Canvas canvas,
                  ) {
                    // Physical device tilt shifts light center dynamically
                    final tiltShiftX = tiltOffset.dx * 8.0;
                    final tiltShiftY = tiltOffset.dy * 8.0;

                    final basePointerX = size.width * 0.30 + tiltShiftX;
                    final basePointerY = size.height * 0.22 + tiltShiftY;

                    final pointer = _pointerLocal != null
                        ? (_pointerLocal! + Offset(tiltShiftX * 0.5, tiltShiftY * 0.5))
                        : Offset(basePointerX, basePointerY);

                    shader
                      ..setFloat(0, size.width)
                      ..setFloat(1, size.height)
                      ..setFloat(2, pointer.dx)
                      ..setFloat(3, pointer.dy)
                      ..setFloat(4, _clock.value * 16)
                      ..setFloat(5, widget.bevelStrength)
                      ..setFloat(6, widget.specularPower)
                      ..setFloat(7, widget.specularStrength)
                      ..setFloat(8, widget.grainStrength)
                      ..setFloat(9, widget.noiseScale)
                      ..setFloat(10, widget.lightZ)
                      ..setImageSampler(0, image);

                    canvas.drawRect(
                      Offset.zero & size,
                      Paint()..shader = shader,
                    );
                  },
                  child: sampledChild!,
                );
              },
            );
          },
          assetKey: _shaderAsset,
          child: widget.child,
        ),
      ),
    );
  }
}
