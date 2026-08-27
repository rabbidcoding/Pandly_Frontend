import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart' hide LinearGradient;

/// Space animation Rive widget.
class SpaceRiveHero extends StatelessWidget {
  const SpaceRiveHero({super.key});

  /// Rive's native FFI (rive_common) is unavailable inside the Flutter
  /// test runner (flutter_tester does not export the `init` symbol), so
  /// widget tests would crash on every HomeScreen pump. Tests get a
  /// layout-equivalent placeholder instead.
  static final bool _isTestEnv =
      !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');

  @override
  Widget build(BuildContext context) {
    if (_isTestEnv) {
      return const SizedBox(height: 300);
    }
    return SizedBox(
      height: 300,
      child: Column(
        children: [
          // "PANDLY SPACE" sticker — top center, decorative
          Transform.rotate(
            angle: -0.05,
            child: const _PandlySpaceSticker(),
          ),
          // Rive animation — fills the rest, no overlap
          Expanded(
            child: Transform.scale(
              scale: 1.3,
              child: const RiveAnimation.asset(
                'assets/rive/SPACE_ANIMATION.riv',
                artboard: 'Hero Demo Listeners Resize',
                stateMachines: ['State Machine 1'],
                fit: BoxFit.contain,
                antialiasing: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "PANDLY SPACE" sticker — Cherry Bomb One, thick white stroke,
/// red gradient fill (40deg sweep), crisp red outline via 4-way shadows.
class _PandlySpaceSticker extends StatelessWidget {
  const _PandlySpaceSticker();

  static const _red = Color(0xFFFF453A);
  static const _redLight = Color(0xFFFFB3AE);

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(
      fontSize: 30,
      fontFamily: 'CherryBombOne',
      fontWeight: FontWeight.w400,
      height: 1.1,
    );

    return Stack(
      children: [
        // White stroke layer (thick) + crisp red outline shadows
        Text(
          'PANDLY SPACE',
          style: textStyle.copyWith(
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 12
              ..color = Colors.white,
            shadows: const [
              Shadow(color: _red, offset: Offset(1.2, 0)),
              Shadow(color: _red, offset: Offset(-1.2, 0)),
              Shadow(color: _red, offset: Offset(0, 1.2)),
              Shadow(color: _red, offset: Offset(0, -1.2)),
            ],
          ),
        ),
        // Red gradient fill layer (40deg sweep)
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [_red, _redLight, _red],
            stops: [0.3, 0.5, 0.7],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: Text(
            'PANDLY SPACE',
            style: textStyle.copyWith(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
