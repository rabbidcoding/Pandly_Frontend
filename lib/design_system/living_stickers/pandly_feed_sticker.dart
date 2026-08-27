import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';

import 'pandly_feed_sticker_shadow.dart';
import 'pandly_feed_sticker_style.dart';

class PandlyFeedSticker extends StatefulWidget {
  const PandlyFeedSticker({
    super.key,
    required this.assetPath,
    required this.style,
    this.semanticLabel,
    this.decorative = false,
    this.enabled = true,
    this.onTap,
    this.onLongPress,
    this.errorFallback,
    this.focusColor,
    this.precache = false,
  }) : assert(
          decorative || semanticLabel != null,
          'Un sticker no decorativo necesita semanticLabel.',
        );

  final String assetPath;
  final PandlyFeedStickerStyle style;

  final String? semanticLabel;
  final bool decorative;
  final bool enabled;

  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  final Widget? errorFallback;
  final Color? focusColor;

  /// Precargar únicamente cuando el sticker aparecerá pronto.
  final bool precache;

  bool get interactive =>
      enabled && (onTap != null || onLongPress != null);

  @override
  State<PandlyFeedSticker> createState() => _PandlyFeedStickerState();
}

class _PandlyFeedStickerState extends State<PandlyFeedSticker>
    with TickerProviderStateMixin {
  late final AnimationController _pressController;
  late final AnimationController _tiltReturnController;

  int? _activePointerId;

  bool _mouseInside = false;
  bool _showFocus = false;
  bool _didPrecache = false;
  bool _pointerFrameScheduled = false;

  Offset _liveTilt = Offset.zero;
  Offset _tiltReturnStart = Offset.zero;
  Offset? _pendingNormalizedPointer;

  bool get _hasTouchPointer => _activePointerId != null;

  bool get _pointerControlsTilt => _hasTouchPointer || _mouseInside;

  @override
  void initState() {
    super.initState();

    _pressController = AnimationController.unbounded(
      vsync: this,
      value: 0,
      debugLabel: 'PandlyFeedSticker.press',
    );

    _tiltReturnController = AnimationController.unbounded(
      vsync: this,
      value: 1,
      debugLabel: 'PandlyFeedSticker.tiltReturn',
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (widget.precache && !_didPrecache) {
      _didPrecache = true;

      unawaited(
        precacheImage(
          AssetImage(widget.assetPath),
          context,
        ),
      );
    }
  }

  @override
  void didUpdateWidget(covariant PandlyFeedSticker oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.assetPath != widget.assetPath) {
      _didPrecache = false;

      if (widget.precache) {
        didChangeDependencies();
      }
    }

    if (oldWidget.enabled && !widget.enabled) {
      _activePointerId = null;
      _mouseInside = false;
      _snapToRest();
    }
  }

  bool _motionDisabled(BuildContext context) {
    switch (widget.style.motionPolicy) {
      case PandlyStickerMotionPolicy.full:
        return false;
      case PandlyStickerMotionPolicy.reduced:
        return false;
      case PandlyStickerMotionPolicy.none:
        return true;
      case PandlyStickerMotionPolicy.system:
        return MediaQuery.disableAnimationsOf(context);
    }
  }

  bool get _reducedMotion =>
      widget.style.motionPolicy == PandlyStickerMotionPolicy.reduced;

  void _snapToRest() {
    _pressController
      ..stop()
      ..value = 0;

    _tiltReturnController
      ..stop()
      ..value = 1;

    _liveTilt = Offset.zero;
    _tiltReturnStart = Offset.zero;

    if (mounted) {
      setState(() {});
    }
  }

  void _beginPress(
    PointerDownEvent event,
    Size interactiveSize,
  ) {
    if (!widget.interactive) return;
    if (_activePointerId != null) return;

    _activePointerId = event.pointer;

    _queuePointer(
      event.localPosition,
      interactiveSize,
      isTouch: event.kind != PointerDeviceKind.mouse,
    );

    if (_motionDisabled(context)) {
      _pressController.value = 1;
    } else {
      _pressController.stop();

      _pressController.animateWith(
        SpringSimulation(
          widget.style.pressSpring,
          _pressController.value,
          1,
          0.45,
          snapToEnd: true,
        ),
      );
    }

    if (widget.style.enableHaptics) {
      unawaited(HapticFeedback.selectionClick());
    }
  }

  void _endPress({
    int? pointer,
    bool canceled = false,
  }) {
    if (pointer != null && pointer != _activePointerId) {
      return;
    }

    if (_activePointerId == null && _pressController.value <= 0) {
      return;
    }

    _activePointerId = null;

    if (_motionDisabled(context)) {
      _pressController.value = 0;
    } else {
      final releaseVelocity =
          canceled ? -0.65 : (_reducedMotion ? -0.35 : -1.20);

      final spring = _reducedMotion
          ? const SpringDescription(
              mass: 0.75,
              stiffness: 500,
              damping: 40,
            )
          : widget.style.releaseSpring;

      _pressController.stop();

      _pressController.animateWith(
        SpringSimulation(
          spring,
          _pressController.value,
          0,
          releaseVelocity,
          snapToEnd: true,
        ),
      );
    }

    if (!_mouseInside) {
      _returnTiltToCenter();
    }
  }

  void _returnTiltToCenter() {
    if (_liveTilt == Offset.zero) {
      _tiltReturnController.value = 1;
      return;
    }

    _tiltReturnStart = _liveTilt;

    if (_motionDisabled(context)) {
      _liveTilt = Offset.zero;
      _tiltReturnController.value = 1;
      return;
    }

    _tiltReturnController
      ..stop()
      ..value = 0;

    _tiltReturnController.animateWith(
      SpringSimulation(
        widget.style.tiltReturnSpring,
        0,
        1,
        _reducedMotion ? 0.25 : 0.65,
        snapToEnd: true,
      ),
    );
  }

  void _queuePointer(
    Offset localPosition,
    Size interactiveSize, {
    required bool isTouch,
  }) {
    if (!widget.style.enableTilt) return;

    if (isTouch && !widget.style.enableTouchTilt) {
      return;
    }

    if (!isTouch && !widget.style.enableMouseTilt) {
      return;
    }

    if (interactiveSize.isEmpty) return;

    _pendingNormalizedPointer = Offset(
      (localPosition.dx / interactiveSize.width).clamp(0.0, 1.0),
      (localPosition.dy / interactiveSize.height).clamp(0.0, 1.0),
    );

    if (_pointerFrameScheduled) return;

    _pointerFrameScheduled = true;

    SchedulerBinding.instance.scheduleFrameCallback(
      (_) {
        _pointerFrameScheduled = false;

        if (!mounted) return;

        final normalized = _pendingNormalizedPointer;

        if (normalized == null) return;

        final centered = Offset(
          (normalized.dx * 2) - 1,
          (normalized.dy * 2) - 1,
        );

        final nextTilt = Offset(
          -centered.dy,
          centered.dx,
        );

        if ((nextTilt - _liveTilt).distanceSquared < 0.00001) {
          return;
        }

        _tiltReturnController.stop();

        setState(() {
          _liveTilt = nextTilt;
        });
      },
    );
  }

  void _handlePointerMove(
    PointerMoveEvent event,
    Size size,
  ) {
    if (event.pointer != _activePointerId) return;

    _queuePointer(
      event.localPosition,
      size,
      isTouch: true,
    );
  }

  void _handlePointerHover(
    PointerHoverEvent event,
    Size size,
  ) {
    if (!widget.interactive) return;

    _queuePointer(
      event.localPosition,
      size,
      isTouch: false,
    );
  }

  void _handleMouseEnter(
    PointerEnterEvent event,
    Size size,
  ) {
    if (!widget.interactive) return;

    setState(() {
      _mouseInside = true;
    });

    _queuePointer(
      event.localPosition,
      size,
      isTouch: false,
    );
  }

  void _handleMouseExit(
    PointerExitEvent event,
  ) {
    if (!_mouseInside) return;

    setState(() {
      _mouseInside = false;
    });

    if (!_hasTouchPointer) {
      _returnTiltToCenter();
    }
  }

  void _activateFromKeyboard() {
    if (!widget.interactive) return;

    if (!_motionDisabled(context)) {
      _pressController
        ..stop()
        ..value = math.max(
          _pressController.value,
          _reducedMotion ? 0.32 : 0.55,
        );

      _pressController.animateWith(
        SpringSimulation(
          _reducedMotion
              ? const SpringDescription(
                  mass: 0.75,
                  stiffness: 500,
                  damping: 40,
                )
              : widget.style.releaseSpring,
          _pressController.value,
          0,
          _reducedMotion ? -0.25 : -0.90,
          snapToEnd: true,
        ),
      );
    }

    widget.onTap?.call();
  }

  double _lerp(
    double begin,
    double end,
    double t,
  ) {
    return begin + ((end - begin) * t);
  }

  int _decodeDimension(
    double logicalDimension,
    double devicePixelRatio,
  ) {
    final requested = (logicalDimension *
            devicePixelRatio *
            widget.style.decodeOversample)
        .ceil();

    return requested.clamp(1, widget.style.maxDecodeDimension).toInt();
  }

  Matrix4 _buildTransform({
    required double scaleX,
    required double scaleY,
    required double rotateX,
    required double rotateY,
  }) {
    final matrix = Matrix4.identity()
      ..setEntry(
        3,
        2,
        widget.style.perspective,
      )
      ..rotateX(rotateX)
      ..rotateY(rotateY);

    matrix.multiply(
      Matrix4.diagonal3Values(
        scaleX,
        scaleY,
        1,
      ),
    );

    return matrix;
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style;
    final theme = Theme.of(context);

    final visualSize = Size(
      style.visualWidth,
      style.visualHeight,
    );

    final constrainedSize = Size(
      math.max(
        visualSize.width,
        style.minimumHitExtent,
      ),
      math.max(
        visualSize.height,
        style.minimumHitExtent,
      ),
    );

    final devicePixelRatio = MediaQuery.devicePixelRatioOf(context);

    final cacheWidth = _decodeDimension(
      style.logicalSize.width,
      devicePixelRatio,
    );

    final cacheHeight = _decodeDimension(
      style.logicalSize.height,
      devicePixelRatio,
    );

    final mergedAnimation = Listenable.merge(
      <Listenable>[
        _pressController,
        _tiltReturnController,
      ],
    );

    final content = FocusableActionDetector(
      enabled: widget.interactive,
      onShowFocusHighlight: (value) {
        if (_showFocus == value) return;

        setState(() {
          _showFocus = value;
        });
      },
      actions: <Type, Action<Intent>>{
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) {
            _activateFromKeyboard();
            return null;
          },
        ),
      },
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: widget.interactive ? widget.onTap : null,
        onTapCancel: widget.interactive ? () => _endPress(canceled: true) : null,
        onLongPress: widget.interactive ? widget.onLongPress : null,
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: widget.interactive
              ? (event) => _beginPress(
                    event,
                    constrainedSize,
                  )
              : null,
          onPointerMove: widget.interactive
              ? (event) => _handlePointerMove(
                    event,
                    constrainedSize,
                  )
              : null,
          onPointerUp: widget.interactive
              ? (event) => _endPress(
                    pointer: event.pointer,
                  )
              : null,
          onPointerCancel: widget.interactive
              ? (event) => _endPress(
                    pointer: event.pointer,
                    canceled: true,
                  )
              : null,
          onPointerHover: widget.interactive
              ? (event) => _handlePointerHover(
                    event,
                    constrainedSize,
                  )
              : null,
          child: MouseRegion(
            onEnter: widget.interactive
                ? (event) => _handleMouseEnter(
                      event,
                      constrainedSize,
                    )
                : null,
            onExit: widget.interactive ? _handleMouseExit : null,
            cursor: widget.interactive
                ? SystemMouseCursors.click
                : MouseCursor.defer,
            child: Padding(
              padding: style.hitPadding,
              child: SizedBox(
                width: constrainedSize.width,
                height: constrainedSize.height,
                child: AnimatedBuilder(
                  animation: mergedAnimation,
                  builder: (
                    BuildContext context,
                    Widget? staticImage,
                  ) {
                    final rawPressure = _pressController.value;

                    final press = rawPressure.clamp(0.0, 1.0);

                    final rebound = (-rawPressure).clamp(
                          0.0,
                          style.maxReboundMagnitude,
                        ) /
                        style.maxReboundMagnitude;

                    final reducedFactor = _reducedMotion ? 0.45 : 1.0;

                    final pressAmplitude =
                        _motionDisabled(context) ? 0.0 : press * reducedFactor;

                    final reboundAmplitude = _motionDisabled(context)
                        ? 0.0
                        : rebound * reducedFactor;

                    final scaleX = _lerp(
                          1,
                          style.pressScaleX,
                          pressAmplitude,
                        ) *
                        _lerp(
                          1,
                          style.reboundScaleX,
                          reboundAmplitude,
                        );

                    final scaleY = _lerp(
                          1,
                          style.pressScaleY,
                          pressAmplitude,
                        ) *
                        _lerp(
                          1,
                          style.reboundScaleY,
                          reboundAmplitude,
                        );

                    final translateY = (style.pressTranslateY * pressAmplitude) -
                        (style.reboundLift * reboundAmplitude);

                    final tiltReturnT =
                        _tiltReturnController.value.clamp(0.0, 1.0);

                    final normalizedTilt = _pointerControlsTilt
                        ? _liveTilt
                        : Offset.lerp(
                              _tiltReturnStart,
                              Offset.zero,
                              tiltReturnT,
                            ) ??
                            Offset.zero;

                    final tiltMultiplier = _lerp(
                      1,
                      style.pressTiltMultiplier,
                      pressAmplitude,
                    );

                    final rotateX = normalizedTilt.dx *
                        style.maxTiltRadians *
                        tiltMultiplier *
                        reducedFactor;

                    final rotateY = normalizedTilt.dy *
                        style.maxTiltRadians *
                        tiltMultiplier *
                        reducedFactor;

                    final pointerShadowX = normalizedTilt.dy *
                        style.shadowPointerShift *
                        reducedFactor;

                    final shadowOpacity = _lerp(
                      style.shadowOpacity,
                      style.shadowPressedOpacity,
                      pressAmplitude,
                    );

                    final shadowBlur = _lerp(
                      style.shadowBlurSigma,
                      style.shadowPressedBlurSigma,
                      pressAmplitude,
                    );

                    final shadowScaleX = _lerp(
                      style.shadowRestScale,
                      style.shadowPressedScaleX,
                      pressAmplitude,
                    );

                    final shadowScaleY = _lerp(
                      style.shadowRestScale,
                      style.shadowPressedScaleY,
                      pressAmplitude,
                    );

                    final leftCenter =
                        (constrainedSize.width - style.logicalSize.width) / 2;

                    final stickerTop = translateY +
                        (constrainedSize.height - visualSize.height) / 2;

                    final shadowSize = style.shadowCanvasSize;

                    final shadowLeft =
                        (constrainedSize.width - shadowSize.width) / 2;

                    final shadowCenterY = stickerTop +
                        (style.logicalSize.height *
                            style.shadowAnchorYFactor) +
                        style.shadowYOffset;

                    final shadowTop = shadowCenterY - (shadowSize.height / 2);

                    final focusColor =
                        widget.focusColor ?? theme.colorScheme.primary;

                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        if (_showFocus)
                          Positioned.fill(
                            child: IgnorePointer(
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    style.focusRadius,
                                  ),
                                  border: Border.all(
                                    color: focusColor,
                                    width: style.focusStrokeWidth,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        Positioned(
                          left: shadowLeft + pointerShadowX,
                          top: shadowTop,
                          width: shadowSize.width,
                          height: shadowSize.height,
                          child: Transform.scale(
                            scaleX: shadowScaleX,
                            scaleY: shadowScaleY,
                            child: RepaintBoundary(
                              child: CustomPaint(
                                painter: PandlyFeedStickerShadowPainter(
                                  color: style.shadowColor,
                                  opacity: shadowOpacity,
                                  blurSigma: shadowBlur,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          left: leftCenter,
                          top: stickerTop,
                          width: style.logicalSize.width,
                          height: style.logicalSize.height,
                          child: Transform(
                            alignment: Alignment.center,
                            transform: _buildTransform(
                              scaleX: scaleX,
                              scaleY: scaleY,
                              rotateX: rotateX,
                              rotateY: rotateY,
                            ),
                            child: staticImage,
                          ),
                        ),
                      ],
                    );
                  },
                  child: RepaintBoundary(
                    child: Image.asset(
                      widget.assetPath,
                      width: style.logicalSize.width,
                      height: style.logicalSize.height,
                      fit: style.fit,
                      alignment: style.alignment,
                      filterQuality: style.filterQuality,
                      gaplessPlayback: true,
                      excludeFromSemantics: true,
                      cacheWidth: cacheWidth,
                      cacheHeight: cacheHeight,
                      errorBuilder: (
                        BuildContext context,
                        Object error,
                        StackTrace? stackTrace,
                      ) {
                        return widget.errorFallback ?? const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    if (widget.decorative) {
      return ExcludeSemantics(child: content);
    }

    return Semantics(
      label: widget.semanticLabel,
      button: widget.interactive,
      enabled: widget.enabled,
      onTap: widget.onTap,
      onLongPress: widget.onLongPress,
      child: ExcludeSemantics(child: content),
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    _tiltReturnController.dispose();
    super.dispose();
  }
}
