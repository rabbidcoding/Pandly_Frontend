import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';

/// Superellipse category chips (ALL / VIDEOS / POLL / AUDIOS).
/// All chips share the same neutral fill; the selected one lights up with a
/// subtle red tint and springs slightly bigger. Smaller than the filter tabs.
class FeedCategoryChips extends StatefulWidget {
  const FeedCategoryChips({super.key});

  static const categories = <String>['All', 'Videos', 'Poll', 'Audios'];

  @override
  State<FeedCategoryChips> createState() => _FeedCategoryChipsState();
}

class _FeedCategoryChipsState extends State<FeedCategoryChips>
    with TickerProviderStateMixin {
  static const _spring = SpringDescription(
    mass: 0.5,
    stiffness: 400,
    damping: 24,
  );

  static const _selectedScale = 1.08;
  static const _accent = Color(0xFFFF453A);

  int _selected = 0;
  late final List<AnimationController> _scaleControllers;

  @override
  void initState() {
    super.initState();
    _scaleControllers = List.generate(
      FeedCategoryChips.categories.length,
      (_) => AnimationController.unbounded(vsync: this),
    );
    _scaleControllers[0].value = _selectedScale;
  }

  @override
  void dispose() {
    for (final c in _scaleControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _select(int index) {
    if (index == _selected) return;
    setState(() => _selected = index);
    for (var i = 0; i < _scaleControllers.length; i++) {
      final target = i == index ? _selectedScale : 1.0;
      _scaleControllers[i].animateWith(
        SpringSimulation(_spring, _scaleControllers[i].value, target, 0),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < FeedCategoryChips.categories.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          _buildChip(i),
        ],
      ],
    );
  }

  Widget _buildChip(int i) {
    final selected = i == _selected;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _select(i),
      child: AnimatedBuilder(
        animation: _scaleControllers[i],
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleControllers[i].value,
            child: child,
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
          decoration: ShapeDecoration(
            color: selected ? _accent.withAlpha(0x26) : const Color(0x14FFFFFF),
            shape: PandlySquircleBorder(
              cornerRadius: 11,
              exponent: PandlyExponent.button,
              side: selected
                  ? BorderSide(color: _accent.withAlpha(0x55), width: 1)
                  : BorderSide(color: Colors.white.withAlpha(0x1E), width: 1),
            ),
          ),
          child: Text(
            FeedCategoryChips.categories[i],
            style: TextStyle(
              fontSize: 10,
              height: 1.0,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.2,
              color: selected
                  ? const Color(0xFFFF8A80)
                  : Colors.white.withAlpha(0xD9),
            ),
          ),
        ),
      ),
    );
  }
}
