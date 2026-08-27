import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_destination.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_mode.dart';
import 'package:pandly/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart';

// OPT-005 adversarial lifecycle matrix for controller/focus ownership.
void main() {
  const destinations = <AdaptiveDockDestination>[];

  Widget host({
    TextEditingController? textController,
    FocusNode? focusNode,
    Key? key,
  }) =>
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(size: Size(412, 900)),
          child: Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                Stack(
                  children: [
                    PandlyAdaptiveDock(
                      key: key,
                      mode: AdaptiveDockMode.composerIdle,
                      currentIndex: 0,
                      destinations: destinations,
                      onDestinationSelected: (_) {},
                      textController: textController,
                      focusNode: focusNode,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );

  testWidgets('externally-owned controller survives unmount untouched',
      (tester) async {
    final external = TextEditingController();
    final externalFocus = FocusNode();

    await tester.pumpWidget(host(
      textController: external,
      focusNode: externalFocus,
    ));
    await tester.pump();
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();

    // If the widget had disposed non-owned resources these would throw.
    external.text = 'still alive';
    expect(external.text, 'still alive');

    // Owner disposes exactly once.
    expect(() => external.dispose(), returnsNormally);
    expect(() => externalFocus.dispose(), returnsNormally);
  });

  testWidgets('controller swap migrates binding without leaking the old one',
      (tester) async {
    final a = TextEditingController();
    final b = TextEditingController();

    await tester.pumpWidget(host(textController: a));
    await tester.pump();

    await tester.pumpWidget(host(textController: b));
    await tester.pump();

    final field = find.byType(TextField);
    expect(field, findsOneWidget);
    await tester.enterText(field, 'ping');
    expect(b.text, 'ping');
    expect(a.text, isEmpty, reason: 'old controller must be detached');

    // Unmount then dispose both: proves neither was disposed internally
    // (a double-dispose would throw here).
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(() => a.dispose(), returnsNormally);
    expect(() => b.dispose(), returnsNormally);
  });

  testWidgets('focus node swap detaches old node', (tester) async {
    var aEvents = 0;
    final a = FocusNode()..addListener(() => aEvents++);
    final b = FocusNode();

    await tester.pumpWidget(host(focusNode: a));
    await tester.pump();

    await tester.pumpWidget(host(focusNode: b));
    await tester.pump();

    // Drive events through the new node via the attached TextField.
    await tester.enterText(find.byType(TextField), 'x');
    await tester.pump();

    expect(a.hasFocus, isFalse);
    expect(aEvents, 0, reason: 'replaced node must receive no new events');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(() => a.dispose(), returnsNormally);
    expect(() => b.dispose(), returnsNormally);
  });

  testWidgets('internal fallback creation and self-disposal', (tester) async {
    // No injection: widget creates its own; unmount must dispose them
    // (indirect proof: no exception, and a fresh identical mount works).
    await tester.pumpWidget(host());
    await tester.pump();
    expect(find.byType(TextField), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(host());
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
