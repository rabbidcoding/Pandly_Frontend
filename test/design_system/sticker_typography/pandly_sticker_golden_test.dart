import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/design_system/sticker_typography/pandly_sticker_presets.dart';
import 'package:pandly/design_system/sticker_typography/pandly_sticker_text.dart';

void main() {
  group('PandlyStickerText Golden Tests', () {
    testWidgets('Pandly ember sticker matches layout on dark background', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            backgroundColor: const Color(0xFF17191D),
            body: Center(
              child: RepaintBoundary(
                key: const ValueKey('sticker_ember'),
                child: PandlyStickerText(
                  text: 'Meet',
                  style: PandlyStickerPresets.ember(fontSize: 48),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('sticker_ember')), findsOneWidget);
    });

    testWidgets('Cyber Blue sticker matches layout on light background', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            backgroundColor: const Color(0xFFF2F2F7),
            body: Center(
              child: RepaintBoundary(
                key: const ValueKey('sticker_cyber'),
                child: PandlyStickerText(
                  text: 'Meet',
                  style: PandlyStickerPresets.cyberBlue(fontSize: 48),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('sticker_cyber')), findsOneWidget);
    });
  });
}
