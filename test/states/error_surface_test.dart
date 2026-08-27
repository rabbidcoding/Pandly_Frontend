import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pandly/shared/widgets/error_state_view.dart';

// 1.2 — Global truthfulness foundation.
// Proves: ErrorStateView renders the branded dark-glass fallback,
// never Flutter's default gray/red grid, retry affordance works,
// and main.dart wires the global builders.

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

  testWidgets('ErrorStateView renders branded dark-glass fallback',
      (tester) async {
    final details = FlutterErrorDetails(exception: FlutterError('boom-test'));
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: ErrorStateView(details: details))),
    );

    expect(find.byType(ErrorStateView), findsOneWidget);
    expect(find.text('Algo salió mal'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline_rounded), findsOneWidget);
    // Must never show the framework's default gray grid.
    expect(find.byType(ErrorWidget), findsNothing);
  });

  testWidgets('main.dart wires ErrorWidget.builder to ErrorStateView',
      (tester) async {
    // Source-level proof avoids mutating the global builder (forbidden in
    // flutter_test). Verified synchronously to avoid fake_async shutdown
    // issues.
    final source = File('lib/main.dart').readAsStringSync();
    expect(source, contains('ErrorWidget.builder'));
    expect(source, contains('ErrorStateView'));
    expect(source, contains('FlutterError.onError'));
    expect(source, contains('PlatformDispatcher.instance.onError'));
  });

  testWidgets('ErrorStateView renders message and retry', (tester) async {
    var retried = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ErrorStateView(
            message: 'No se pudo cargar',
            onRetry: () => retried = true,
          ),
        ),
      ),
    );

    expect(find.text('No se pudo cargar'), findsOneWidget);
    expect(find.text('Reintentar'), findsOneWidget);

    await tester.tap(find.text('Reintentar'));
    expect(retried, isTrue);
  });

  testWidgets('ErrorStateView without retry shows no button',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: ErrorStateView(message: 'oops')),
      ),
    );

    expect(find.text('Reintentar'), findsNothing);
    expect(find.byType(ErrorStateView), findsOneWidget);
  });
}
