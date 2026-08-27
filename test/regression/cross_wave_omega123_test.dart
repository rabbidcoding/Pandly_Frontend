import 'dart:async' show unawaited;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/core/motion/inertial_optics_controller.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_destination.dart';
import 'package:pandly/features/adaptive_dock/presentation/widgets/active_destination_lens.dart';
import 'package:pandly/features/home/presentation/widgets/pandly_interactive_canvas_background.dart';
import 'package:pandly/features/home/presentation/widgets/popular_posts_section.dart';
import 'package:pandly/shared/widgets/asset_image_safe.dart';

// Ω123 — cross-wave adversarial closure tests.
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
  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('dev.fluttercommunity.plus/sensors/method'),
      null,
    );
  });

  group('Ω123-CROSS-01 hoisted child × inherited dependency freshness', () {
    testWidgets(
        'identical AnimatedBuilder child still re-resolves decode '
        'bound when devicePixelRatio changes', (tester) async {
      final ticker = AnimationController(
        vsync: tester,
        duration: const Duration(seconds: 1),
      );
      unawaited(ticker.repeat());

      Future<int> boundAt(double dpr) async {
        await tester.pumpWidget(
          MediaQuery(
            data: MediaQueryData(devicePixelRatio: dpr),
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: AnimatedBuilder(
                animation: ticker,
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: AssetImageSafe(
                    assetPath: 'assets/images/Panda_Head.png',
                    fit: BoxFit.contain,
                    maxDecodeLogicalWidth: 40,
                  ),
                ),
                builder: (context, child) =>
                    Transform.translate(offset: Offset.zero, child: child),
              ),
            ),
          ),
        );
        await tester.pump();
        final provider =
            tester.widget<Image>(find.byType(Image)).image as ResizeImage;
        return provider.width!;
      }

      expect(await boundAt(2.0), 80);
      // The hoisted child widget instance is IDENTICAL across parent rebuilds,
      // but its own MediaQuery dependency must still wake it independently.
      expect(await boundAt(3.0), 120,
          reason: 'hoisting must never freeze an inherited dependency');
      expect(await boundAt(4.0), 160);

      ticker.dispose();
    });
  });

  group('Ω123-CROSS-05 canvas real-dt refresh-rate independence', () {
    Future<double> elapsedForTickRate(WidgetTester tester, int hz) async {
      await tester.binding.setSurfaceSize(const Size(412, 380));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      var call = 0;
      final seeded = List.generate(8, (_) => math.Random(7));
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PandlyInteractiveCanvasBackground(
              randomFactory: () => seeded[call++ % seeded.length],
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 1));
      final state =
          tester.state<State>(find.byType(PandlyInteractiveCanvasBackground));
      // NOTE: debugElapsedTime is CUMULATIVE for the living element; the
      // widget survives pumpWidget replacement of identical type, so each
      // phase measures its own DELTA.
      // ignore: avoid_dynamic_calls
      final start = (state as dynamic).debugElapsedTime as double;
      final frameMs = 1000 ~/ hz;
      final frames = 1000 ~/ frameMs; // ≈ one simulated wall-clock second
      for (var i = 0; i < frames; i++) {
        await tester.pump(Duration(milliseconds: frameMs));
      }
      // ignore: avoid_dynamic_calls
      final end = (state as dynamic).debugElapsedTime as double;
      return end - start;
    }

    testWidgets('equal wall time produces equal simulation state at 30-120Hz',
        (tester) async {
      final results = <int, double>{};
      for (final hz in [30, 60, 90, 120]) {
        results[hz] = await elapsedForTickRate(tester, hz);
      }
      // Integer frame division truncates the final partial frame:
      // pumped wall time per phase lies in [1s − frameMs + 1ms, 1s].
      const maxRemaiderS = 33 / 1000; // worst case at 30 Hz
      for (final entry in results.entries) {
        expect(entry.value, closeTo(1.0, maxRemaiderS),
            reason: '${entry.key}Hz accumulated ${entry.value}s '
                'for one wall-clock second');
      }
    });
  });

  group('Ω123-CROSS-06 precache ↔ hero display key identity', () {
    testWidgets('hero image resolves exactly boundedProvider(497, dpr)',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(520, 900));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      tester.view.devicePixelRatio = 3.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        const MediaQuery(
          data: MediaQueryData(devicePixelRatio: 3.0),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(width: 520, child: PopularPostsSection()),
          ),
        ),
      );
      await tester.pump();

      final images = tester.widgetList<Image>(find.byType(Image)).toList();
      expect(images, isNotEmpty);
      final heroProvider = images.first.image;
      final warmupProvider = AssetImageSafe.boundedProvider(
        'assets/images/Hazbin_Helluva_Multiverse_Roleplay.webp',
        logicalWidth: 497,
        devicePixelRatio: 3.0,
      );
      expect(heroProvider, equals(warmupProvider),
          reason: 'startup warm-up and hero display must share one cache key');
    });
  });

  group('Ω123-CROSS-03 sensor source × ownership interleave', () {
    testWidgets('standalone + shared controllers coexist without ref leaks',
        (tester) async {
      Widget lensHost() => MaterialApp(
            home: Scaffold(
              body: Stack(children: [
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
              ]),
            ),
          );

      // A standalone (legacy-semantics) instance coexists with the shared source.
      final standalone = InertialOpticsController();
      expect(() => standalone.updateMockTilt(1, 1), returnsNormally);

      await tester.pumpWidget(lensHost());
      await tester.pump(const Duration(milliseconds: 30));
      expect(InertialOpticsController.debugSharedRefCount, 1,
          reason: 'exactly one acquisition while lens is mounted');

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 30));
      expect(InertialOpticsController.debugSharedRefCount, 0,
          reason: 'lens unmount must release exactly its own acquisition');

      // Remount after full release must produce a fresh working source.
      await tester.pumpWidget(lensHost());
      await tester.pump(const Duration(milliseconds: 30));
      expect(InertialOpticsController.debugSharedRefCount, 1);

      // Standalone lifecycle unaffected by shared machinery throughout.
      expect(() => standalone.updateMockTilt(-1, 1), returnsNormally);
      expect(() => standalone.dispose(), returnsNormally);

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(milliseconds: 30));
      expect(InertialOpticsController.debugSharedRefCount, 0);
    });
  });
}
