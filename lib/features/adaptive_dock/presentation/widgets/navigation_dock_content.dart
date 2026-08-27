import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../domain/adaptive_dock_destination.dart';

class NavigationDockContent extends StatelessWidget {
  const NavigationDockContent({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    super.key,
  });

  final List<AdaptiveDockDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(destinations.length, (index) {
        final isSelected = selectedIndex == index;
        final item = destinations[index];

        // Active tab slot is rendered in stack overlay (ActiveDestinationLens)
        if (isSelected) {
          return const SizedBox(width: 52);
        }

        // Special Styling for Middle '+' Button (Index 2)
        if (index == 2) {
          return Semantics(
            label: item.semanticLabel ?? item.label,
            selected: false,
            button: true,
            child: IconButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                onDestinationSelected(index);
              },
              icon: Container(
                padding: const EdgeInsets.all(5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0x1AFFFFFF),
                  border: Border.fromBorderSide(
                    BorderSide(color: Color(0x33FFFFFF), width: 1),
                  ),
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: PandlyColors.snowWhite,
                  size: 20,
                ),
              ),
              tooltip: item.label,
            ),
          );
        }

        return Semantics(
          label: item.semanticLabel ?? item.label,
          selected: false,
          button: true,
          child: IconButton(
            onPressed: () {
              HapticFeedback.selectionClick();
              onDestinationSelected(index);
            },
            icon: Icon(
              item.inactiveIcon,
              color: PandlyColors.coolSilver,
              size: 24,
            ),
            tooltip: item.label,
          ),
        );
      }),
    );
  }
}
