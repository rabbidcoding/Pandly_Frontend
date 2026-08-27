import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandly/design_system/sticker_typography/pandly_sticker_painter.dart';
import 'package:pandly/design_system/sticker_typography/pandly_sticker_presets.dart';
import 'package:pandly/design_system/sticker_typography/pandly_sticker_text.dart';

void main() {
  group('PandlyStickerStyle Tests', () {
    test('Style instantiates with valid parameters and metrics', () {
      final style = PandlyStickerPresets.ember(fontSize: 72);
      expect(style.fontSize, equals(72));
      expect(style.whiteBorderWidth, greaterThan(0));
      expect(style.outerStrokeWidth, equals(style.whiteBorderWidth + (style.outerKeylineWidth * 2)));
      expect(style.paintPadding.top, greaterThan(0));
      expect(style.paintPadding.left, greaterThan(0));
    });

    test('copyWith updates properties accurately', () {
      final style = PandlyStickerPresets.cyberBlue(fontSize: 64);
      final modified = style.copyWith(fontSize: 80, whiteBorderColor: Colors.yellow);
      expect(modified.fontSize, equals(80));
      expect(modified.whiteBorderColor, equals(Colors.yellow));
      expect(modified.fontFamily, equals(style.fontFamily));
    });

    test('equality and hashCode contract', () {
      final s1 = PandlyStickerPresets.lilac(fontSize: 50);
      final s2 = PandlyStickerPresets.lilac(fontSize: 50);
      expect(s1, equals(s2));
      expect(s1.hashCode, equals(s2.hashCode));
    });
  });

  group('PandlyStickerText Widget & Accessibility Tests', () {
    testWidgets('renders semantic text by default', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: PandlyStickerText(
                text: 'Meet',
                style: PandlyStickerPresets.ember(fontSize: 48),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(PandlyStickerText), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(PandlyStickerText),
          matching: find.byType(CustomPaint),
        ),
        findsOneWidget,
      );

      final semantics = tester.getSemantics(find.byType(PandlyStickerText));
      expect(semantics.label, equals('Meet'));
    });

    testWidgets('empty text renders SizedBox.shrink', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PandlyStickerText(
              text: '',
              style: PandlyStickerPresets.ember(fontSize: 48),
            ),
          ),
        ),
      );

      expect(
        find.descendant(
          of: find.byType(PandlyStickerText),
          matching: find.byType(CustomPaint),
        ),
        findsNothing,
      );
    });

    testWidgets('respects text scaling when enabled', (WidgetTester tester) async {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
          child: MaterialApp(
            home: Scaffold(
              body: PandlyStickerText(
                text: 'PANDLY',
                style: PandlyStickerPresets.mint(fontSize: 40),
                respectTextScale: true,
              ),
            ),
          ),
        ),
      );

      final customPaint = tester.widget<CustomPaint>(
        find.descendant(
          of: find.byType(PandlyStickerText),
          matching: find.byType(CustomPaint),
        ),
      );
      final painter = customPaint.painter as PandlyStickerPainter;
      expect(painter.textScaler, equals(const TextScaler.linear(1.5)));
    });

    testWidgets('handles Spanish punctuation and special characters', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: PandlyStickerText(
                text: '¡Hola! ¿Jugamos?',
                style: PandlyStickerPresets.cyberBlue(fontSize: 32),
              ),
            ),
          ),
        ),
      );

      expect(find.byType(PandlyStickerText), findsOneWidget);
    });
  });
}
