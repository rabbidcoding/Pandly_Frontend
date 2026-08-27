import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/shared/widgets/asset_image_safe.dart';

// Ω3 adversarial suite: bounded decode policy of AssetImageSafe.
void main() {
  int? boundWidthOf(WidgetTester tester) {
    final provider = tester.widget<Image>(find.byType(Image)).image;
    return (provider as ResizeImage).width;
  }

  Future<void> pumpBound(
    WidgetTester tester, {
    required double dpr,
    required double bound,
    String path = 'assets/images/Miss_Heed_Rule.png',
  }) async {
    await tester.binding.setSurfaceSize(const Size(200, 200));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(devicePixelRatio: dpr),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: bound,
              height: bound,
              child: AssetImageSafe(
                assetPath: path,
                fit: BoxFit.cover,
                maxDecodeLogicalWidth: bound,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('decode bound tracks DPR exactly across the matrix',
      (tester) async {
    final cases = <double, int>{
      1.0: 36,
      1.5: 54,
      2.0: 72,
      2.5: 90,
      3.0: 108,
      3.5: 126,
      4.0: 144,
    };
    for (final entry in cases.entries) {
      await pumpBound(tester, dpr: entry.key, bound: 36);
      expect(tester.takeException(), isNull,
          reason: 'exception at DPR ${entry.key}');
      expect(boundWidthOf(tester), entry.value,
          reason: 'decode width must equal ceil(36 × ${entry.key})');
      // Height axis intentionally unbounded (follows source aspect).
      expect((tester.widget<Image>(find.byType(Image)).image as ResizeImage)
          .height, isNull);
    }
  });

  testWidgets('widget provider equals static boundedProvider (one cache key)',
      (tester) async {
    await pumpBound(tester, dpr: 3.0, bound: 82);
    final widgetProvider = tester.widget<Image>(find.byType(Image)).image;
    final helperProvider = AssetImageSafe.boundedProvider(
      'assets/images/Miss_Heed_Rule.png',
      logicalWidth: 82,
      devicePixelRatio: 3.0,
    );
    expect(widgetProvider, equals(helperProvider),
        reason: 'precache warm-up must hit the identical cache key');
  });

  testWidgets('provider identity is stable across rebuilds at constant DPR',
      (tester) async {
    await pumpBound(tester, dpr: 2.0, bound: 42);
    final first = tester.widget<Image>(find.byType(Image)).image;
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(devicePixelRatio: 2.0),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: 42,
              height: 42,
              child: AssetImageSafe(
                assetPath: 'assets/images/Miss_Heed_Rule.png',
                fit: BoxFit.cover,
                maxDecodeLogicalWidth: 42,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    final second = tester.widget<Image>(find.byType(Image)).image;
    expect(second, equals(first), reason: 'no cache-key churn on rebuild');
  });

  testWidgets('unbounded call sites keep legacy behavior (raw AssetImage)',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(120, 120));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 50,
            height: 50,
            child: AssetImageSafe(assetPath: 'assets/images/MISS_HEED.jpg'),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(tester.widget<Image>(find.byType(Image)).image, isA<AssetImage>(),
        reason: 'no ResizeImage wrapper without an explicit bound');
  });

  testWidgets('bounded decode preserves missing-asset fallback UI',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(120, 120));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(devicePixelRatio: 3.0),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: 36,
              height: 36,
              child: AssetImageSafe(
                assetPath: 'assets/images/__does_not_exist__.png',
                fit: BoxFit.cover,
                maxDecodeLogicalWidth: 36,
                fallbackWidget:
                    ColoredBox(color: Color(0xFF00FF00)),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(ColoredBox), findsOneWidget,
        reason: 'errorBuilder path must survive decode bounding');
  });
}
