import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

/// PANDLY-SPEC: Maximum physical shift of the optical highlight specular center (1.5 mm).
/// 1.5 mm * 96 logical px / 25.4 mm = 5.6693 logical pixels.
const double kMaxInertialShiftMm = 1.5;
const double kReferenceLogicalPxPerMm = 96.0 / 25.4;
const double kMaxInertialShiftLogicalPx = kMaxInertialShiftMm * kReferenceLogicalPxPerMm;

/// Manages inertial device tilt motion and continuous spring physics for Liquid Glass highlights.
class InertialOpticsController extends ChangeNotifier {
  InertialOpticsController() {
    _initSensors();
  }

  // ---- Shared raw-source architecture (Ω2) -------------------------------
  // One physical accelerometer subscription feeds every glass/sticker
  // consumer. Each consumer holds its own controller-facing listeners and
  // spring state is per-consumer only in the sense of reading .offset from
  // the shared instance; the spring itself is identical for all consumers
  // by design (same calibration constants), so sharing preserves the exact
  // visible response while removing duplicate platform subscriptions.
  static InertialOpticsController? _sharedInstance;
  static int _sharedRefs = 0;

  /// Acquire the application-wide shared controller (ref-counted).
  factory InertialOpticsController.shared() {
    _sharedInstance ??= InertialOpticsController();
    _sharedRefs++;
    return _sharedInstance!;
  }

  /// Release one [InertialOpticsController.shared] acquisition.
  /// The underlying stream closes only when the count reaches zero.
  static void releaseShared() {
    if (_sharedRefs > 0) _sharedRefs--;
    if (_sharedRefs == 0 && _sharedInstance != null) {
      final instance = _sharedInstance;
      _sharedInstance = null;
      instance!.dispose();
    }
  }

  static int get debugSharedRefCount => _sharedRefs;

  /// Ω0-R diagnostic kill-switch: set to true to disable sensor callbacks
  /// entirely. Used for one-variable A/B experiment to prove whether the
  /// accelerometer → spring → notifyListeners chain is the root cause of
  /// the ~100% idle CPU consumption observed in simpleperf.
  static bool disableSensor = false;

  StreamSubscription<AccelerometerEvent>? _accelSub;

  Offset _targetOffset = Offset.zero;
  Offset _currentOffset = Offset.zero;
  Offset _velocity = Offset.zero;

  /// True once the spring has converged below perceptual thresholds and
  /// listeners have been informed of the final micro-state. While settled,
  /// repeated sensor events toward an unchanged target produce no further
  /// integration/notifications, eliminating idle CPU/GPU wakeups while a
  /// device rests. Any target change resumes normal stepping.
  bool _settledNotified = false;

  // Convergence thresholds: far below one physical pixel on any display.
  static const double _settlePositionEps = kMaxInertialShiftLogicalPx * 0.002;
  static const double _settleVelocityEps = kMaxInertialShiftLogicalPx * 0.02;

  bool _isAvailable = false;
  bool get isAvailable => _isAvailable;

  Offset get offset => _currentOffset;

  // PANDLY-CALIBRATED Spring Parameters: naturalFrequency = 26.0 rad/s, dampingRatio = 0.86
  static const double _wN = 26.0;
  static const double _zeta = 0.86;

  void _initSensors() {
    try {
      _accelSub = accelerometerEventStream(
        samplingPeriod: SensorInterval.gameInterval,
      ).listen(
        _onAccelerometerEvent,
        onError: (Object error) {
          _isAvailable = false;
          _targetOffset = Offset.zero;
        },
      );
      _isAvailable = true;
    } catch (_) {
      _isAvailable = false;
    }
  }

  void _onAccelerometerEvent(AccelerometerEvent event) {
    if (disableSensor) return;

    // Gravitational tilt projection: event.x -> dx, event.y -> dy
    final normX = (-event.x / 9.81).clamp(-1.0, 1.0);
    final normY = (event.y / 9.81).clamp(-1.0, 1.0);

    final rawVector = Offset(normX, normY);
    final magnitude = rawVector.distance;

    // Apply radial deadzone and clamp to 1.0
    if (magnitude < 0.05) {
      _targetOffset = Offset.zero;
    } else {
      final clampedMag = magnitude.clamp(0.0, 1.0);
      final direction = rawVector / magnitude;
      final scaledOffset = direction * clampedMag * kMaxInertialShiftLogicalPx;
      _targetOffset = scaledOffset;
    }

    _stepSpringPhysics(0.02);
  }

  void _stepSpringPhysics(double dt) {
    final diff = _currentOffset - _targetOffset;

    // Convergence gate: when already at rest at the current target and no
    // meaningful velocity remains, further sensor samples toward that same
    // target cannot change any visible pixel. Skip work and notifications
    // until the target moves again.
    if (_settledNotified &&
        diff.distance <= _settlePositionEps &&
        _velocity.distance <= _settleVelocityEps) {
      return;
    }

    // 2D Vector Spring ODE integration: x'' + 2*zeta*wN*x' + wN^2*(x - target) = 0
    final accel = (-diff * (_wN * _wN)) - (_velocity * (2.0 * _zeta * _wN));

    _velocity += accel * dt;
    _currentOffset += _velocity * dt;

    // Strict boundary enforcement: sqrt(dx^2 + dy^2) <= 5.6693 px (1.5 mm)
    if (_currentOffset.distance > kMaxInertialShiftLogicalPx) {
      _currentOffset = (_currentOffset / _currentOffset.distance) * kMaxInertialShiftLogicalPx;
    }

    final converged = diff.distance <= _settlePositionEps &&
        (_currentOffset - _targetOffset).distance <= _settlePositionEps &&
        _velocity.distance <= _settleVelocityEps;
    _settledNotified = converged;

    notifyListeners();
  }

  void updateMockTilt(double dx, double dy) {
    _targetOffset = Offset(dx, dy) * kMaxInertialShiftLogicalPx;
    _stepSpringPhysics(0.016);
  }

  @override
  void dispose() {
    _accelSub?.cancel();
    super.dispose();
  }
}
