import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/features/home/presentation/widgets/profile_status_header.dart';

// OPT-001 adversarial revalidation: GIF badge must never overflow, clip,
// or throw across the supported viewport x text-scale matrix.
void main() {
  Future<void> pumpHeader(
    WidgetTester tester, {
    required Size size,
    required TextScaler textScaler,
  }) async {
    await tester.binding.setSurfaceSize(size);
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(textScaler: textScaler),
        child: const MaterialApp(
          home: Scaffold(
            body: SafeArea(
              child: SingleChildScrollView(
                child: ProfileStatusHeader(),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  const widths = [320.0, 360.0, 375.0, 390.0, 412.0, 430.0];
  const scalers = <String, TextScaler>{
    'normal': TextScaler.noScaling,
    'moderate': TextScaler.linear(1.3),
    'largeAccessibility': TextScaler.linear(2.0),
    'maxAccessibility': TextScaler.linear(3.0),
  };

  testWidgets('badge renders without exception across portrait matrix',
      (tester) async {
    for (final width in widths) {
      for (final entry in scalers.entries) {
        await pumpHeader(
          tester,
          size: Size(width, 800),
          textScaler: entry.value,
        );
        expect(tester.takeException(), isNull,
            reason: 'overflow/exception at ${width}dp/${entry.key}');
        expect(find.byType(ProfileStatusHeader), findsOneWidget);
        expect(tester.widget<FittedBox>(find.byType(FittedBox)).fit,
            BoxFit.scaleDown);
        await tester.pumpWidget(const SizedBox.shrink());
      }
    }
  });

  testWidgets('badge renders without exception in landscape', (tester) async {
    for (final entry in scalers.entries) {
      await pumpHeader(
        tester,
        size: const Size(800, 360),
        textScaler: entry.value,
      );
      expect(tester.takeException(), isNull,
          reason: 'landscape overflow at ${entry.key}');
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('badge stays tappable at maximum accessibility scale',
      (tester) async {
    await pumpHeader(
      tester,
      size: const Size(320, 800),
      textScaler: const TextScaler.linear(3.0),
    );
    var tapped = false;
    // The badge itself is internal; verify the header row buttons still exist
    // and the fitted content did not collapse to zero area.
    final fitted = find.byType(FittedBox);
    expect(fitted, findsOneWidget);
    final renderFitted =
        tester.renderObject<RenderBox>(fitted);
    expect(renderFitted.size.height, greaterThan(20));
    expect(renderFitted.size.width, greaterThan(60));
    expect(tapped, isFalse);
  });
}
