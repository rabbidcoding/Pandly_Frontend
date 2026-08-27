import 'package:flutter/material.dart';

abstract final class PandlyMotion {
  PandlyMotion._();

  static const Duration pressDown = Duration(milliseconds: 95);
  static const Duration pressUp = Duration(milliseconds: 145);
  static const Duration iconMorph = Duration(milliseconds: 210);
  static const Duration lensMove = Duration(milliseconds: 330);
  static const Duration dockMorph = Duration(milliseconds: 340);
  static const Duration composerResize = Duration(milliseconds: 190);
  static const Duration sendFeedback = Duration(milliseconds: 240);
  static const Duration errorFeedback = Duration(milliseconds: 200);

  // [PANDLY-CALIBRATED] Apple-style Spring Physics Parameters
  // Pill travel spring: m=1.0, k=320, ratio=0.81 (Elastic, contained)
  static final SpringDescription pillTravelSpring = SpringDescription.withDampingRatio(
    mass: 1.0,
    stiffness: 320.0,
    ratio: 0.81,
  );

  // Dock morph spring: m=1.25, k=260, ratio=0.92 (More mass, near critical)
  static final SpringDescription dockMorphSpring = SpringDescription.withDampingRatio(
    mass: 1.25,
    stiffness: 260.0,
    ratio: 0.92,
  );

  // Press feedback spring: m=1.0, k=500, ratio=1.00 (Immediate, no overshoot)
  static final SpringDescription pressFeedbackSpring = SpringDescription.withDampingRatio(
    mass: 1.0,
    stiffness: 500.0,
    ratio: 1.00,
  );

  // Jelly deformation spring: m=1.0, k=260, ratio=0.76 (Subtle visual energy)
  static final SpringDescription jellySpring = SpringDescription.withDampingRatio(
    mass: 1.0,
    stiffness: 260.0,
    ratio: 0.76,
  );
}

abstract final class PandlyCurves {
  PandlyCurves._();

  static const Curve expressive = Cubic(0.22, 1.0, 0.36, 1.0);
  static const Curve emphasizedDecelerate = Cubic(0.05, 0.7, 0.1, 1.0);
  static const Curve standardExit = Cubic(0.4, 0.0, 1.0, 1.0);
  static const Curve appleSpringOverShoot = Cubic(0.175, 0.885, 0.32, 1.15);
}

