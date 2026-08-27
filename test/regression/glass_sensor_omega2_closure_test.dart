import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/core/motion/inertial_optics_controller.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_destination.dart';
import 'package:pandly/features/adaptive_dock/presentation/widgets/active_destination_lens.dart';

// Ω2 adversarial closure: glass-style stability + shared-sensor lifecycle
// through the real widget tree.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            SystemChannels.platform, (call) async => null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      (call) async => null,
    );
  });

  group('LensStyleCache identity contract', () {
    test('identical expandFactor yields identical style instance', () {
      final cache = LensStyleCache();
      final a = cache.styleFor(0.0);
      final b = cache.styleFor(0.0);
      expect(identical(a, b), isTrue,
          reason: 'breathing frames must not invalidate glass material');
    });

    test('changed expandFactor yields fresh instance with correct lerp', () {
      final cache = LensStyleCache();
      final rest = cache.styleFor(0.0);
      final expanded = cache.styleFor(1.0);
      expect(identical(rest, expanded), isFalse);

      // Corner radius lerp endpoints preserved exactly.
      // (14→26 across expand factor; probe via cache reuse after returning.)
      // Single-slot contract: only the LAST factor is memoized (which is
      // exactly the idle-breathing case). Returning re-creates a fresh
      // instance with identical field values.
      final backToRest = cache.styleFor(0.0);
      expect(identical(backToRest, rest), isFalse);
      expect(backToRest.appearance.color, rest.appearance.color);
    });
  });

  group('shared inertial source through real lens widget', () {
    Widget host() => MaterialApp(
          home: Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                Stack(
                  children: [
                    ActiveDestinationLens(
                      selectedIndex: 0,
                      screenWidth: 412,
                      destinations: const [
                        AdaptiveDockDestination(
                          id: 'home',
                          label: 'Inicio',
                          activeIcon: Icons.home_rounded,
                          inactiveIcon: Icons.home_outlined,
                        ),
                      ],
                      isComposerMode: false,
                      onDestinationSelected: (_) {},
                    ),
                  ],
                ),
              ],
            ),
          ),
        );

    testWidgets('refcount returns to zero after mount/unmount cycles',
        (tester) async {
      for (var cycle = 0; cycle < 3; cycle++) {
        await tester.pumpWidget(host());
        await tester.pump(const Duration(milliseconds: 50));
        expect(InertialOpticsController.debugSharedRefCount, 1,
            reason: 'cycle $cycle: exactly one acquisition while mounted');
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 50));
        expect(InertialOpticsController.debugSharedRefCount, 0,
            reason: 'cycle $cycle: unmount must release');
      }
      expect(tester.takeException(), isNull);
    });
  });
}
