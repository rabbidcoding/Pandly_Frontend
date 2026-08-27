import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/design_system/living_stickers/living_stickers.dart';

void main() {
  Widget buildSubject({
    VoidCallback? onTap,
    bool decorative = false,
  }) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: PandlyFeedSticker(
            assetPath: 'assets/images/MEET.png',
            style: PandlyFeedStickerPresets.feedSmall,
            semanticLabel: decorative ? null : 'Sticker Meet',
            decorative: decorative,
            enabled: !decorative,
            onTap: onTap,
          ),
        ),
      ),
    );
  }

  testWidgets('ejecuta onTap una sola vez', (tester) async {
    var taps = 0;

    await tester.pumpWidget(
      buildSubject(
        onTap: () => taps++,
      ),
    );

    await tester.tap(
      find.byType(PandlyFeedSticker),
    );

    await tester.pumpAndSettle();

    expect(taps, 1);
  });

  testWidgets('no ejecuta tap después de drag en ListView', (tester) async {
    var taps = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ListView(
            children: [
              const SizedBox(height: 300),
              PandlyFeedSticker(
                assetPath: 'assets/images/MEET.png',
                style: PandlyFeedStickerPresets.feedSmall,
                semanticLabel: 'Sticker Meet',
                onTap: () => taps++,
              ),
              const SizedBox(height: 1200),
            ],
          ),
        ),
      ),
    );

    await tester.drag(
      find.byType(PandlyFeedSticker),
      const Offset(0, -180),
    );

    await tester.pumpAndSettle();

    expect(taps, 0);
  });

  testWidgets('expone semántica accesible', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(
      buildSubject(onTap: () {}),
    );

    expect(
      find.bySemanticsLabel('Sticker Meet'),
      findsOneWidget,
    );

    handle.dispose();
  });

  testWidgets('sticker decorativo no se anuncia', (tester) async {
    final handle = tester.ensureSemantics();

    await tester.pumpWidget(
      buildSubject(decorative: true),
    );

    expect(
      find.bySemanticsLabel('Sticker Meet'),
      findsNothing,
    );

    handle.dispose();
  });
}
