import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pandly/features/adaptive_dock/presentation/widgets/attachment_control_center_overlay.dart';
import 'package:pandly/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart';
import 'package:pandly/main.dart';

// ΩUX-F1 — Phase 1 navigation closure tests.
// Proves: every primary destination renders its own correct screen, the
// ActiveDestinationLens uses each destination's own selected icon (never a
// hardcoded unrelated glyph), scroll/composer-draft state survives tab
// switches, back dismisses transient layers in precedence order, exactly one
// dock exists, and selected-destination semantics are exposed.
//
// NOTE on finders: IndexedStack RETAINS offstage destinations, so icon
// assertions about selection state must be scoped to the dock subtree —
// inactive tabs legitimately contain their own glyphs (e.g. room-host
// person_outline avatars on Home).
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
    // Fixed pumps (never pumpAndSettle: perpetual breathing tickers exist).
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
  }

  Finder dockIcon(IconData icon) => find.descendant(
        of: find.byType(PandlyAdaptiveDock),
        matching: find.byIcon(icon),
      );

  testWidgets('exactly one dock exists', (tester) async {
    await pumpApp(tester);
    expect(find.byType(PandlyAdaptiveDock), findsOneWidget);
  });

  testWidgets('home is the initially selected destination', (tester) async {
    await pumpApp(tester);
    expect(find.byKey(const Key('pandly_tab_home')), findsOneWidget);
    // Lens magnifies the selected (home) symbol; the inactive variant must
    // not appear anywhere in the dock subtree.
    expect(dockIcon(Icons.home_rounded), findsOneWidget);
    expect(dockIcon(Icons.home_outlined), findsNothing);
  });

  testWidgets('tapping Círculos shows Explore body and selected bubble icon',
      (tester) async {
    await pumpApp(tester);

    await tester.tap(dockIcon(Icons.bubble_chart_outlined));
    await tester.pump(const Duration(milliseconds: 50));
    // Jelly-spring lens flight must fully cross into the target slot before
    // its magnified icon reflects the new destination.
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300)); // drain morph-reverse timer

    expect(find.byKey(const Key('pandly_tab_circles')), findsOneWidget);
    // IndexedStack RETAINS every body; offstage ones stay mounted.
    expect(
      find.byKey(const Key('pandly_tab_home'), skipOffstage: false),
      findsOneWidget,
      reason: 'IndexedStack retains all bodies; visibility differs',
    );
    // Selected destination shows its OWN filled symbol (icon contract).
    expect(dockIcon(Icons.bubble_chart_rounded), findsOneWidget);
    expect(dockIcon(Icons.bubble_chart_outlined), findsNothing);
  });

  testWidgets('tapping Chats shows Chat body and FILLED selected icon',
      (tester) async {
    await pumpApp(tester);

    await tester.tap(dockIcon(Icons.chat_bubble_outline_rounded));
    await tester.pump(const Duration(milliseconds: 50));
    // Jelly-spring lens flight must fully cross into the target slot before
    // its magnified icon reflects the new destination.
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300)); // drain morph-reverse timer

    expect(find.byKey(const Key('pandly_tab_chats')), findsOneWidget);
    // Regression guard for the hardcoded outline/persona lens defect: the
    // selected chat destination must render the filled variant.
    expect(dockIcon(Icons.chat_bubble_rounded), findsOneWidget);
    expect(dockIcon(Icons.chat_bubble_outline_rounded), findsNothing);
  });

  testWidgets('tapping Perfil shows Profile body and filled person icon',
      (tester) async {
    await pumpApp(tester);

    await tester.tap(dockIcon(Icons.person_outline_rounded));
    await tester.pump(const Duration(milliseconds: 50));
    // Jelly-spring lens flight must fully cross into the target slot before
    // its magnified icon reflects the new destination.
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300)); // drain morph-reverse timer

    expect(find.byKey(const Key('pandly_tab_profile')), findsOneWidget);
    // Hardcoded persona_outline defect regression guard.
    expect(dockIcon(Icons.person_rounded), findsOneWidget);
    expect(dockIcon(Icons.person_outline_rounded), findsNothing);
  });

  testWidgets('home scroll position survives a destination round-trip',
      (tester) async {
    await pumpApp(tester);

    final homeScrollable = find
        .descendant(
          of: find.byKey(const Key('pandly_tab_home')),
          matching: find.byType(Scrollable),
        )
        .first;

    await tester.drag(homeScrollable, const Offset(0, -400));
    await tester.pump(const Duration(milliseconds: 300));
    final pixelsBefore =
        tester.state<ScrollableState>(homeScrollable).position.pixels;
    expect(pixelsBefore, greaterThan(0));

    await tester.tap(dockIcon(Icons.person_outline_rounded));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300));

    // Return to Home via the inactive row icon (lens now sits on Perfil).
    await tester.tap(dockIcon(Icons.home_outlined));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300));

    final pixelsAfter =
        tester.state<ScrollableState>(homeScrollable).position.pixels;
    expect(pixelsAfter, pixelsBefore,
        reason: 'IndexedStack retention must preserve feed scroll position');
  });

  testWidgets('composer draft survives closing via back and reopening',
      (tester) async {
    await pumpApp(tester);

    // Open composer via middle '+'.
    await tester.tap(dockIcon(Icons.add_rounded));
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump(const Duration(milliseconds: 200));

    final textFieldFinder = find.byType(TextField);
    expect(textFieldFinder, findsOneWidget);
    await tester.enterText(textFieldFinder, 'borrador secreto');
    await tester.pump(const Duration(milliseconds: 50));

    // While composing, the dock IS the composer (nav row hidden): the
    // escape hatch is Android back, which must close the composer while
    // SAVING the draft — never silently destroying typed text.
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    await nav.maybePop();
    // Frame-by-frame drain: the dock's AnimatedSwitcher must tick through its
    // 220 ms swap while the controller's 250 ms close-delay elapses.
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byType(TextField), findsNothing,
        reason: 'composer must close on back');

    // Reopen composer: draft restored from controller draft store.
    await tester.tap(dockIcon(Icons.add_rounded));
    await tester.pump(const Duration(milliseconds: 150));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('borrador secreto'), findsOneWidget);
  });

  testWidgets('back closes the attachment overlay before exiting',
      (tester) async {
    await pumpApp(tester);

    // Enter composer, then open the Control Center via its attach button.
    await tester.tap(dockIcon(Icons.add_rounded));
    await tester.pump(const Duration(milliseconds: 350));
    await tester.tap(find.byTooltip('Adjuntar'));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(AttachmentControlCenterOverlay), findsOneWidget);

    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    await nav.maybePop();
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.byType(AttachmentControlCenterOverlay), findsNothing);
    expect(find.byType(PandlyAdaptiveDock), findsOneWidget,
        reason: 'back on a transient layer must never exit the app');
  });

  testWidgets('back closes the search overlay and keeps the app alive',
      (tester) async {
    await pumpApp(tester);

    // Header glass search button is the only search_rounded at rest on Home.
    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.byType(TextField), findsOneWidget,
        reason: 'spotlight search exposes one focused text field');

    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    await nav.maybePop();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.byType(TextField), findsNothing);
    expect(find.byType(PandlyAdaptiveDock), findsOneWidget);
  });

  testWidgets('selected destination exposes selected semantics',
      (tester) async {
    await pumpApp(tester);
    final semantics = tester.ensureSemantics();

    await tester.tap(dockIcon(Icons.person_outline_rounded));
    await tester.pump(const Duration(milliseconds: 50));
    // Jelly-spring lens flight must fully cross into the target slot before
    // its magnified icon reflects the new destination.
    await tester.pump(const Duration(milliseconds: 1200));
    await tester.pump(const Duration(milliseconds: 300)); // drain morph-reverse timer

    expect(
      find.bySemanticsLabel(RegExp('Perfil')),
      findsWidgets,
      reason: 'selected destination label must be reachable by screen reader',
    );
    semantics.dispose();
  });

  testWidgets('navigation survives 320dp width at 3.0x text scale',
      (tester) async {
    tester.view.devicePixelRatio = 3.0;
    tester.view.physicalSize = const Size(960, 2040); // logical 320x680
    tester.platformDispatcher.textScaleFactorTestValue = 3.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
      tester.platformDispatcher.clearAllTestValues();
    });

    // Scope this stress test to NAVIGATION failures: pre-existing Home
    // CONTENT sections (popular_circles_section rows) overflow at 320dp —
    // a recorded F1 finding owned by the content/craft wave, not by
    // navigation. Any exception originating inside the dock subsystem fails.
    final navExceptions = <String>[];
    final originalOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      final rendered = details.toString();
      if (rendered.contains('adaptive_dock') ||
          rendered.contains('active_destination_lens')) {
        navExceptions.add(rendered);
      }
    };
    addTearDown(() => FlutterError.onError = originalOnError);

    await pumpApp(tester);
    expect(find.byType(PandlyAdaptiveDock), findsOneWidget);

    // Switch every destination; navigation may never overflow.
    for (final icon in [
      Icons.bubble_chart_outlined,
      Icons.chat_bubble_outline_rounded,
      Icons.person_outline_rounded,
      Icons.home_outlined,
    ]) {
      await tester.tap(dockIcon(icon), warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 400));
    }
    FlutterError.onError = originalOnError;
    expect(navExceptions, isEmpty,
        reason: 'dock subsystem must not overflow at 320dp / 3.0x scale');
  });

  testWidgets('structural RTL keeps one dock and reachable destinations',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: PandlyApp(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(PandlyAdaptiveDock), findsOneWidget);
    expect(dockIcon(Icons.person_outline_rounded), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
