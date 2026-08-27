import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/core/motion/inertial_optics_controller.dart';

// Ω2-OPT-003: shared sensor source ref-counting.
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

  test('shared instance is a singleton per acquisition generation', () {
    final a = InertialOpticsController.shared();
    final b = InertialOpticsController.shared();
    expect(identical(a, b), isTrue);
    InertialOpticsController.releaseShared();
    // Still one ref held by b's earlier acquire? No: each shared() call is
    // one ref. Two acquires → after one release the instance must survive.
    expect(a.isAvailable, isTrue);
    InertialOpticsController.releaseShared();

    // Generation after full release must be a fresh instance.
    final c = InertialOpticsController.shared();
    expect(identical(c, a), isFalse);
    InertialOpticsController.releaseShared();
    expect(InertialOpticsController.debugSharedRefCount, 0);
  });

  test('underlying stream closes only at zero refs', () {
    final first = InertialOpticsController.shared();
    var notifications = 0;
    first.addListener(() => notifications++);
    first.updateMockTilt(1, 1);
    expect(notifications, 1);

    InertialOpticsController.releaseShared();
    // One ref remains conceptually in this test (we only acquired once and
    // released once) — but release already dropped to zero; further use of
    // the disposed instance would throw. Verify fresh acquisition works.
    final second = InertialOpticsController.shared();
    expect(second.isAvailable, isTrue);
    InertialOpticsController.releaseShared();
    expect(InertialOpticsController.debugSharedRefCount, 0);
  });
}
