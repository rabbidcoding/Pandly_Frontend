import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_destination.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_mode.dart';
import 'package:pandly/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart';
import 'package:pandly/main.dart';

// OPT-003 + OPT-004 adversarial revalidation.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async => null);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: PandlyApp()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  }

  group('OPT-003 pull-to-search pill', () {
    testWidgets('overscroll produces pill/search state and resets on release',
        (tester) async {
      await pumpApp(tester);

      final scrollCenter = tester.getCenter(find.byType(Scrollable).first);
      final gesture = await tester.startGesture(scrollCenter);

      // Phase A: modest overscroll — tension pill must appear.
      await gesture.moveBy(const Offset(0, 60));
      await tester.pump();
      await gesture.moveBy(const Offset(0, 30));
      await tester.pump();

      final pillText = find.text('Buscar en Pandly...');
      final searchHint = find.text('Busca mundos, personas o historias...');

      // Physics friction can land raw overscroll either inside the pill
      // window or already past the -38px search trigger; both are valid
      // outcomes of the same gesture. Neither-state is a defect.
      expect(
        pillText.evaluate().isNotEmpty || searchHint.evaluate().isNotEmpty,
        isTrue,
        reason: 'overscroll must produce pill or search trigger',
      );

      // Phase B: deep pull — search overlay must be up.
      await gesture.moveBy(const Offset(0, 220));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      expect(searchHint, findsOneWidget,
          reason: 'deep overscroll must open search');

      // Release: bounce back; pill must not remain.
      await gesture.up();
      await tester.pump(const Duration(milliseconds: 800));
      await tester.pump(const Duration(milliseconds: 400));
      expect(pillText.evaluate().isEmpty, isTrue,
          reason: 'pill must reset after release');
      expect(tester.takeException(), isNull);
    });

    testWidgets('rapid pull-release cycles stay stable', (tester) async {
      await pumpApp(tester);
      final scrollCenter = tester.getCenter(find.byType(Scrollable).first);

      for (var i = 0; i < 3; i++) {
        final g = await tester.startGesture(scrollCenter);
        await g.moveBy(const Offset(0, 40));
        await tester.pump();
        await g.up();
        await tester.pump(const Duration(milliseconds: 300));
      }
      await tester.pump(const Duration(milliseconds: 600));
      expect(tester.takeException(), isNull);
      expect(find.byType(Scrollable), findsWidgets);
    });
  });

  group('OPT-004 MediaQuery slices', () {
    testWidgets('dock repositions from viewInsets/padding slices',
        (tester) async {
      const destinations = <AdaptiveDockDestination>[];

      Widget host(MediaQueryData data) => Directionality(
            textDirection: TextDirection.ltr,
            child: MediaQuery(
              data: data,
              child: Stack(
                children: [
                  PandlyAdaptiveDock(
                    mode: AdaptiveDockMode.navigation,
                    currentIndex: 0,
                    destinations: destinations,
                    onDestinationSelected: (_) {},
                  ),
                ],
              ),
            ),
          );

      Positioned outerPositioned(WidgetTester tester) =>
          tester.widget<Positioned>(find.byWidgetPredicate(
            (w) => w is Positioned && w.top == null && w.left == 16.0,
          ));

      // Keyboard open: bottom = keyboardInset + 8.
      await tester.pumpWidget(host(const MediaQueryData(
        viewInsets: EdgeInsets.only(bottom: 300),
        size: Size(412, 900),
      )));
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(outerPositioned(tester).bottom, 308.0);

      // Keyboard closed, safe-area inset present: bottom = inset + 4.
      await tester.pumpWidget(host(const MediaQueryData(
        viewInsets: EdgeInsets.zero,
        padding: EdgeInsets.only(bottom: 20),
        size: Size(412, 900),
      )));
      await tester.pump();
      expect(outerPositioned(tester).bottom, 24.0);

      // Neither: default 12.
      await tester.pumpWidget(host(const MediaQueryData(size: Size(412, 900))));
      await tester.pump();
      expect(outerPositioned(tester).bottom, 12.0);
    });
  });
}
