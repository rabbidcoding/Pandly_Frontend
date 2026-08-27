import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/features/home/presentation/widgets/pandly_interactive_canvas_background.dart';

// Ω2-00: deterministic motion-keyframe baselines for the canvas background.
// Captured BEFORE the Ω2 painter optimizations; must remain BIT-IDENTICAL
// afterwards (16 ms pump steps keep legacy fixed-dt and real-dt equivalent).
void main() {
  testWidgets('canvas wave keyframes stay deterministic across refactor',
      (tester) async {
    const goldenPrefix = 'goldens/canvas_wave';

    await tester.binding.setSurfaceSize(const Size(412, 380));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    var call = 0;
    final seeded = List.generate(8, (_) => math.Random(7));
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: PandlyInteractiveCanvasBackground(
            randomFactory: () => seeded[call++ % seeded.length],
          ),
        ),
      ),
    );
    // Every pump is an exact multiple of 16ms so the legacy fixed-dt
    // implementation and the real-dt implementation accumulate IDENTICAL
    // simulated time — making this golden a valid parity contract across
    // the Ω2 refactor.
    for (var i = 0; i < 39; i++) {
      await tester.pump(const Duration(milliseconds: 16)); // 624ms warmup
    }

    // Deterministic tap wave at a fixed position.
    final center = tester.getCenter(find.byType(PandlyInteractiveCanvasBackground));
    final gesture = await tester.startGesture(center);
    await gesture.up();
    await tester.pump(const Duration(milliseconds: 16));

    const keyframes = [48, 192, 384, 656];
    var elapsedAfterTap = 0;
    for (var i = 0; i < keyframes.length; i++) {
      final step = keyframes[i] - (i == 0 ? 16 : keyframes[i - 1]);
      await tester.pump(Duration(milliseconds: step));
      elapsedAfterTap = keyframes[i];
      await expectLater(
        find.byType(PandlyInteractiveCanvasBackground),
        matchesGoldenFile('$goldenPrefix/tap+${elapsedAfterTap}ms.png'),
      );
    }
    expect(tester.takeException(), isNull);

    // Clock-exactness guard: simulated time must equal pumped wall time.
    // Catches any future regression to fixed-step ticking (which also ran
    // background physics 2x fast on 120Hz displays).
    final state = tester.state<State>(find.byType(PandlyInteractiveCanvasBackground));
    // ignore: avoid_dynamic_calls
    final elapsed = (state as dynamic).debugElapsedTime as double;
    expect(elapsed, moreOrLessEquals(0.624 + 0.016 + 0.032 + 0.144 + 0.192 + 0.272, epsilon: 1e-9));
  });
}
