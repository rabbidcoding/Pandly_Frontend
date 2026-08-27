import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/theme/pandly_colors.dart';

/// Pandly Interactive Canvas Background
/// Combines dynamic reactive physics shape grid, gravity well touch influence,
/// and drop-wave impulse propagation with Pandly Cyber Red/Orange/Amber OLED palette.
class PandlyInteractiveCanvasBackground extends StatefulWidget {
  const PandlyInteractiveCanvasBackground({
    super.key,
    this.child,
    this.randomFactory,
  });

  final Widget? child;

  /// Injectable RNG source for deterministic tests. Production uses [math.Random].
  final math.Random Function()? randomFactory;

  @override
  State<PandlyInteractiveCanvasBackground> createState() =>
      _PandlyInteractiveCanvasBackgroundState();
}

class _PandlyInteractiveCanvasBackgroundState
    extends State<PandlyInteractiveCanvasBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _tickerController;
  final List<_WaveImpulse> _waves = [];
  Offset? _pointerPosition;
  double _activity = 0.0;
  double _elapsedTime = 0.0;
  double _lastTickValue = 0.0;
  double _nextDropAt = 0.6;

  @visibleForTesting
  double get debugElapsedTime => _elapsedTime;
  @visibleForTesting
  int get debugWaveCount => _waves.length;

  @override
  void initState() {
    super.initState();
    _tickerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1000),
    )..addListener(_onTick);
    _tickerController.repeat();
  }

  @override
  void dispose() {
    _tickerController.removeListener(_onTick);
    _tickerController.dispose();
    super.dispose();
  }

  void _onTick() {
    if (!mounted) return;

    // Real elapsed seconds from the ticker value delta (controller period is
    // 1000 s), so physics advance at designed speed on every refresh rate.
    // Handles the repeat() wrap from 1.0 back to 0.0.
    final value = _tickerController.value;
    var dt = (value - _lastTickValue) * 1000.0;
    if (dt < 0) dt += 1000.0;
    _lastTickValue = value;
    _elapsedTime += dt;

    _activity *= 0.94;
    if (_elapsedTime >= _nextDropAt) {
      _spawnDropWave();
    }
    _waves.removeWhere((w) => (_elapsedTime - w.startTime) > 2.8);
  }

  void _spawnDropWave() {
    final rand = widget.randomFactory?.call() ?? math.Random();
    _waves.add(_WaveImpulse(
      center: Offset(
        rand.nextDouble() * 400,
        rand.nextDouble() * 800,
      ),
      startTime: _elapsedTime,
      amplitude: 14.0 + rand.nextDouble() * 8.0,
      color: _pandlyPalette[rand.nextInt(_pandlyPalette.length)],
    ));
    _nextDropAt = _elapsedTime + 1.8 + rand.nextDouble() * 2.2;
  }

  void _triggerTapWave(Offset position) {
    _waves.add(_WaveImpulse(
      center: position,
      startTime: _elapsedTime,
      amplitude: 24.0,
      color: const Color(0xFFFF453A),
    ));
    _pointerPosition = position;
    _activity = 1.0;
  }

  static const List<Color> _pandlyPalette = [
    Color(0xFFFF453A), // Pandly Cyber Red
    Color(0xFFFF9500), // Pandly Orange
    Color(0xFFFFCC00), // Cyber Yellow
    Color(0xFF34D399), // Emerald
    Color(0xFF60A5FA), // Cyber Blue
    Color(0xFFEC4899), // Magenta
    Color(0xFFAF52DE), // Purple
  ];

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (e) {
        _triggerTapWave(e.localPosition);
      },
      onPointerMove: (e) {
        _pointerPosition = e.localPosition;
        _activity = 1.0;
      },
      onPointerUp: (_) {
        _activity = 0.0;
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Base OLED Dark Surface
          Container(color: PandlyColors.oledBase),

          // Restricted Hero Zone Canvas (Focused exclusively behind the Red Panda Hero)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 380,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Custom Painter for Interactive Physics Grid - 120Hz smooth zero-rebuild ticks
                AnimatedBuilder(
                  animation: _tickerController,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: _PandlyCanvasGridPainter(
                        elapsedTime: _elapsedTime,
                        pointer: _pointerPosition,
                        activity: _activity,
                        waves: _waves,
                        palette: _pandlyPalette,
                      ),
                    );
                  },
                ),

                // Downward Soft Grey / OLED Dark Fade Gradient Mask
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.15),
                        PandlyColors.oledBase.withValues(alpha: 0.75),
                        PandlyColors.oledBase,
                      ],
                      stops: const [0.0, 0.45, 0.80, 1.0],
                    ),
                  ),
                ),
              ],
            ),
          ),

          if (widget.child != null) widget.child!,
        ],
      ),
    );
  }
}

class _WaveImpulse {
  const _WaveImpulse({
    required this.center,
    required this.startTime,
    required this.amplitude,
    required this.color,
  });

  final Offset center;
  final double startTime;
  final double amplitude;
  final Color color;
}

class _PandlyCanvasGridPainter extends CustomPainter {
  _PandlyCanvasGridPainter({
    required this.elapsedTime,
    required this.pointer,
    required this.activity,
    required this.waves,
    required this.palette,
  });

  final double elapsedTime;
  final Offset? pointer;
  final double activity;
  final List<_WaveImpulse> waves;
  final List<Color> palette;

  @override
  void paint(Canvas canvas, Size size) {
    const double spacing = 46.0;
    const double baseRadius = 6.0;
    const double gravityRadius = 180.0;
    const double waveSpeed = 280.0;
    const double waveWidth = 120.0;

    final cols = (size.width / spacing).ceil() + 1;
    final rows = (size.height / spacing).ceil() + 1;
    final offsetX = (size.width - (cols - 1) * spacing) / 2;
    final offsetY = (size.height - (rows - 1) * spacing) / 2;

    final paint = Paint()..style = PaintingStyle.fill;

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final bx = offsetX + c * spacing;
        final by = offsetY + r * spacing;

        double dx = bx;
        double dy = by;
        double scale = 0.16;
        Color color = palette[(c + r) % palette.length].withValues(alpha: 0.25);

        // 1. Gravity Well Influence from Pointer Touch
        if (pointer != null && activity > 0.001) {
          final dist = math.sqrt(
              (bx - pointer!.dx) * (bx - pointer!.dx) + (by - pointer!.dy) * (by - pointer!.dy));
          if (dist < gravityRadius && dist > 1) {
            final pull = math.pow(1.0 - (dist / gravityRadius), 2.0).toDouble();
            final off = pull * 18.0 * activity;
            final angle = math.atan2(pointer!.dy - by, pointer!.dx - bx);
            dx += math.cos(angle) * off;
            dy += math.sin(angle) * off;
            scale += pull * 0.70 * activity;
            color = Color.lerp(color, palette[(c * 3 + r) % palette.length], pull * activity)!;
          }
        }

        // 2. Drop Wave Impulse Propagation
        for (final wave in waves) {
          final wDist = math.sqrt((bx - wave.center.dx) * (bx - wave.center.dx) +
              (by - wave.center.dy) * (by - wave.center.dy));
          final wRadius = (elapsedTime - wave.startTime) * waveSpeed;
          final t = 1.0 - ((wDist - wRadius).abs() / waveWidth);
          if (t > 0) {
            final waveInf = math.sin(math.pi * t);
            scale += waveInf * 0.45;
            dy += math.sin(elapsedTime * 8.0 + r) * waveInf * 4.0;
            color = Color.lerp(color, wave.color, waveInf * 0.75)!;
          }
        }

        scale = scale.clamp(0.1, 1.2);
        final curRadius = baseRadius * scale;

        canvas.save();
        canvas.translate(dx, dy);

        paint.color = color;
        final shapeIndex = (c * 7 + r * 13) % 4;

        if (shapeIndex == 0) {
          // Circle dot
          canvas.drawCircle(Offset.zero, curRadius, paint);
        } else if (shapeIndex == 1) {
          // Squircle Pill
          final w = curRadius * 0.7;
          final h = curRadius * 1.3;
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset.zero, width: w * 2, height: h * 2),
              Radius.circular(w),
            ),
            paint,
          );
        } else if (shapeIndex == 2) {
          // Mini Star
          _drawStar(canvas, curRadius, 4, paint);
        } else {
          // Squircle Mini Box
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(center: Offset.zero, width: curRadius * 1.6, height: curRadius * 1.6),
              Radius.circular(curRadius * 0.5),
            ),
            paint,
          );
        }

        canvas.restore();
      }
    }
  }

  void _drawStar(Canvas canvas, double radius, int points, Paint paint) {
    // NOTE(Ω2): a cached unit-star drawn under canvas.scale() produces
    // sub-pixel antialiasing deltas versus constructing the path at the
    // exact radius — rejected by the frozen motion goldens. Per-frame
    // construction retained deliberately (bit-parity over micro-alloc).
    final path = Path();
    final step = math.pi / points;
    for (int i = 0; i < points * 2; i++) {
      final r = (i % 2 == 0) ? radius : radius * 0.4;
      final angle = i * step - math.pi / 2;
      final x = math.cos(angle) * r;
      final y = math.sin(angle) * r;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _PandlyCanvasGridPainter oldDelegate) {
    return oldDelegate.elapsedTime != elapsedTime ||
        oldDelegate.pointer != pointer ||
        oldDelegate.activity != activity ||
        oldDelegate.waves != waves;
  }
}
