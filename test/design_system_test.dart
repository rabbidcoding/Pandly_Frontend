import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pandly/design_system/colors/pandly_colors.dart';
import 'package:pandly/design_system/geometry/pandly_geometry.dart';
import 'package:pandly/design_system/typography/pandly_typography.dart';
import 'package:pandly/localization/locale_controller.dart';
import 'package:pandly/localization/localized_formatters.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  group('Red Panda Premium Color System', () {
    test('verifies core brand color hex codes', () {
      expect(PandlyColors.graphiteMist, equals(const Color(0xFF17191D)));
      expect(PandlyColors.softGraphite, equals(const Color(0xFF1E2127)));
      expect(PandlyColors.slateGlass, equals(const Color(0xFF252A32)));
      expect(PandlyColors.mistLine, equals(const Color(0xFF313743)));
      expect(PandlyColors.redPandaEmber, equals(const Color(0xFFE6533C)));
      expect(PandlyColors.emberGlow, equals(const Color(0xFFFF6A4D)));
      expect(PandlyColors.burntRed, equals(const Color(0xFFC63D2F)));
      expect(PandlyColors.softFurOrange, equals(const Color(0xFFF08A5B)));
      expect(PandlyColors.snowWhite, equals(const Color(0xFFF5F7FA)));
    });
  });

  group('Rolu Superellipse Geometry System', () {
    test('verifies Twenty Pixels Radius philosophy standard value', () {
      expect(PandlyRadius.standard, equals(20.0));
      expect(PandlyRadius.compact, equals(16.0));
      expect(PandlyRadius.large, equals(24.0));
      expect(PandlyRadius.hero, equals(40.0));
    });

    test('generates valid superellipse path', () {
      const border = PandlySquircleBorder(
        cornerRadius: 20,
        exponent: 4.0,
      );
      final path = border.getOuterPath(const Rect.fromLTWH(0, 0, 100, 100));
      expect(path, isNotNull);
      expect(path.getBounds().width, equals(100.0));
      expect(path.getBounds().height, equals(100.0));
    });
  });

  group('Rolu Typography & Localized Formatters', () {
    test('verifies typography text theme setup', () {
      final theme = PandlyTypography.textTheme;
      expect(theme.headlineMedium, isNotNull);
      expect(theme.bodyMedium, isNotNull);
    });

    test('formats numbers and currencies according to locale', () {
      final formattedNum = RoluLocalizedFormatters.compactNumber(1500, 'en');
      expect(formattedNum, equals('1.5K'));

      final formattedCurrency = RoluLocalizedFormatters.currency(
        value: 49.99,
        locale: 'en_US',
        currencyCode: 'USD',
      );
      expect(formattedCurrency, contains('49.99'));
    });
  });

  group('LocaleController StateNotifier', () {
    test('switches locales correctly', () {
      final controller = LocaleController();
      expect(controller.currentLocale, isNull);

      controller.setLocale(const Locale('es'));
      expect(controller.currentLocale, equals(const Locale('es')));

      controller.setLocale(const Locale('fr'));
      expect(controller.currentLocale, equals(const Locale('fr')));

      controller.useSystemLocale();
      expect(controller.currentLocale, isNull);
    });
  });
}
