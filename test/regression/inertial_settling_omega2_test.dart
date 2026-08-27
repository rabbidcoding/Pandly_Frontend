import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:pandly/core/motion/inertial_optics_controller.dart';

// Ω2-OPT-002: spring convergence must stop idle notification churn while
// preserving immediate response to every real target change.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      (call) async => null,
    );
  });
  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      null,
    );
  });
  test('notifications cease after convergence at a held tilt target', () {
    final c = InertialOpticsController();
    var notifications = 0;
    c.addListener(() => notifications++);

    // Drive toward a fixed non-zero target for well past settling time.
    const target = 0.5;
    for (var i = 0; i < 120; i++) {
      c.updateMockTilt(target, target * 0.6);
    }
    final duringDrive = notifications;
    expect(duringDrive, greaterThan(0),
        reason: 'approach phase must notify');

    // Continue sampling the SAME physical tilt: converged spring must go
    // silent instead of notifying at sensor rate forever.
    for (var i = 0; i < 240; i++) {
      c.updateMockTilt(target, target * 0.6);
    }
    final afterHold = notifications;
    expect(afterHold - duringDrive, lessThan(10),
        reason: 'held target must converge to silence, got '
            '${afterHold - duringDrive} extra notifications');
    final targetVec = const Offset(0.5, 0.6 * 0.5) * kMaxInertialShiftLogicalPx;
    expect((c.offset - targetVec).distance,
        lessThan(kMaxInertialShiftLogicalPx * 0.002),
        reason: 'freeze residual must stay within the settle epsilon');
    c.dispose();
  });

  test('any target change resumes notifications immediately', () {
    final c = InertialOpticsController();
    var notifications = 0;
    c.addListener(() => notifications++);

    for (var i = 0; i < 120; i++) {
      c.updateMockTilt(0.5, 0.3);
    }
    for (var i = 0; i < 240; i++) {
      c.updateMockTilt(0.5, 0.3);
    }
    final before = notifications;

    c.updateMockTilt(-0.4, 0.2); // opposite direction
    expect(notifications, greaterThan(before),
        reason: 'new target must produce fresh output');
    c.dispose();
  });

  test('deadzone return settles and stays silent', () {
    final c = InertialOpticsController();
    var notifications = 0;
    c.addListener(() => notifications++);

    for (var i = 0; i < 120; i++) {
      c.updateMockTilt(0.8, 0.8);
    }
    // Return device to rest: target becomes zero via the accelerometer
    // deadzone path; mock path drives the same spring to zero target.
    for (var i = 0; i < 300; i++) {
      c.updateMockTilt(0, 0);
    }
    final steady = notifications;
    for (var i = 0; i < 200; i++) {
      c.updateMockTilt(0, 0);
    }
    expect(notifications - steady, lessThan(5));
    expect(c.offset.distance, closeTo(0, kMaxInertialShiftLogicalPx * 0.002));
    c.dispose();
  });
}
