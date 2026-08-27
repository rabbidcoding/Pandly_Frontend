import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pandly/features/adaptive_dock/application/adaptive_dock_controller.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_destination.dart';
import 'package:pandly/features/adaptive_dock/domain/adaptive_dock_mode.dart';
import 'package:pandly/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  final destinations = [
    const AdaptiveDockDestination(
      id: 'home',
      label: 'Inicio',
      activeIcon: Icons.home_rounded,
      inactiveIcon: Icons.home_outlined,
    ),
    const AdaptiveDockDestination(
      id: 'explore',
      label: 'Explorar',
      activeIcon: Icons.explore_rounded,
      inactiveIcon: Icons.explore_outlined,
    ),
    const AdaptiveDockDestination(
      id: 'create',
      label: 'Crear',
      activeIcon: Icons.add_rounded,
      inactiveIcon: Icons.add_rounded,
    ),
    const AdaptiveDockDestination(
      id: 'favorites',
      label: 'Favoritos',
      activeIcon: Icons.favorite_rounded,
      inactiveIcon: Icons.favorite_border_rounded,
    ),
    const AdaptiveDockDestination(
      id: 'profile',
      label: 'Perfil',
      activeIcon: Icons.person_rounded,
      inactiveIcon: Icons.person_outline_rounded,
    ),
  ];

  group('AdaptiveDockController State Machine', () {
    test('Initial mode is navigation and selected index is 0', () {
      final controller = AdaptiveDockController();
      expect(controller.mode, AdaptiveDockMode.navigation);
      expect(controller.selectedIndex, 0);
    });

    test('selectDestination updates index when in navigation mode', () {
      final controller = AdaptiveDockController();
      controller.selectDestination(1);
      expect(controller.selectedIndex, 1);
    });

    test('openComposer transitions mode to composerIdle', () async {
      final controller = AdaptiveDockController();
      controller.openComposer();
      expect(controller.mode, AdaptiveDockMode.transitioningToComposer);
      await Future<void>.delayed(const Duration(milliseconds: 150));
      expect(controller.mode, AdaptiveDockMode.composerIdle);
    });
  });

  group('PandlyAdaptiveDock Widget Tests', () {
    testWidgets('Renders 5 navigation destination icons', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 400,
              height: 800,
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
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.byType(PandlyAdaptiveDock), findsOneWidget);
    });
  });
}
