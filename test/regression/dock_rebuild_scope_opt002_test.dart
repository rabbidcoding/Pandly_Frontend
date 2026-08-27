import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pandly/main.dart';

// OPT-002 adversarial revalidation: proves that dock-controller notifications
// (typing / focus) rebuild ONLY the dock subtree and never unrelated Home
// sections, using the framework's dirty-rebuild instrumentation.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final forbiddenTypes = <String>{
    'HomeScreen',
    'ProfileStatusHeader',
    'PandaHero',
    'PandlySurpriseCardsDeck',
    'PopularPostsSection',
    'PopularCirclesSection',
    'PandlyInteractiveCanvasBackground',
  };

  final rebuiltTypes = <String>{};

  void record(Element element, bool builtOnce) {
    final t = element.widget.runtimeType.toString();
    if (forbiddenTypes.contains(t) || t == 'PandlyAdaptiveDock') {
      rebuiltTypes.add(t);
    }
  }

  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async => null);
  });

  tearDown(() {
    debugOnRebuildDirtyWidget = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
    rebuiltTypes.clear();
  });

  Future<void> pumpApp(WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: PandlyApp()));
    // Fixed pumps (never pumpAndSettle: perpetual breathing tickers exist).
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  }

  testWidgets('typing rebuilds dock subtree, never Home sections',
      (tester) async {
    await pumpApp(tester);

    debugOnRebuildDirtyWidget = record;

    // Open composer via middle '+' destination.
    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.pump(const Duration(milliseconds: 200)); // covers 100ms delay

    final textField = find.byType(TextField);
    expect(textField, findsOneWidget);

    rebuiltTypes.clear();
    await tester.enterText(textField, 'hola');
    await tester.pump(const Duration(milliseconds: 50));

    expect(rebuiltTypes.contains('PandlyAdaptiveDock'), isTrue,
        reason: 'dock subtree must rebuild on controller notifications');
    for (final forbidden in forbiddenTypes) {
      expect(rebuiltTypes.contains(forbidden), isFalse,
          reason: '$forbidden must NOT rebuild while typing');
    }

    // Multi-character + deletion burst stays contained.
    rebuiltTypes.clear();
    await tester.enterText(textField, 'hola mundo cruel y largo');
    await tester.pump(const Duration(milliseconds: 30));
    expect(rebuiltTypes.contains('HomeScreen'), isFalse);

    rebuiltTypes.clear();
    await tester.enterText(textField, '');
    await tester.pump(const Duration(milliseconds: 30));
    expect(rebuiltTypes.contains('HomeScreen'), isFalse);
  });

  testWidgets('focus/unfocus notifications stay scoped to dock', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byType(TextField), findsOneWidget);

    debugOnRebuildDirtyWidget = record;
    rebuiltTypes.clear();

    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 50));

    for (final forbidden in forbiddenTypes) {
      expect(rebuiltTypes.contains(forbidden), isFalse,
          reason: '$forbidden must NOT rebuild on focus change');
    }
  });
}
