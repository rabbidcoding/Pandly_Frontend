import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:lottie/lottie.dart';

/// Universal cylindrical reaction pill: [emoji] + [count].
/// Renders the emoji as a static Lottie frame; tapping toggles the
/// reaction and fires a physical spring pop while the emoji plays once.
/// Deliberately blur-free (plain translucent fill) — dozens of these
/// render per feed, so every pixel must be cheap.
class ReactionPill extends StatefulWidget {
  const ReactionPill({
    super.key,
    required this.emojiAsset,
    required this.count,
    required this.selected,
    required this.onToggle,
    this.compact = false,
  });

  final String emojiAsset;
  final int count;
  final bool selected;
  final VoidCallback onToggle;

  /// Personal (user-only) pills render slightly smaller.
  final bool compact;

  @override
  State<ReactionPill> createState() => _ReactionPillState();
}

class _ReactionPillState extends State<ReactionPill>
    with SingleTickerProviderStateMixin {
  static const _spring = SpringDescription(
    mass: 0.45,
    stiffness: 420,
    damping: 22, // underdamped → one playful overshoot, then settle
  );

  late final AnimationController _pop;
  int _playToken = 0; // bumps on tap → rebuilds Lottie → plays once

  @override
  void initState() {
    super.initState();
    _pop = AnimationController.unbounded(vsync: this);
  }

  @override
  void dispose() {
    _pop.dispose();
    super.dispose();
  }

  void _tap() {
    _pop
      ..value = 0
      ..animateWith(SpringSimulation(_spring, 0, 1, 6.5));
    setState(() => _playToken++);
    widget.onToggle();
  }

  @override
  Widget build(BuildContext context) {
    final h = widget.compact ? 24.0 : 26.0;
    final emoji = widget.compact ? 13.0 : 14.0;

    return AnimatedBuilder(
      animation: _pop,
      builder: (context, child) {
        // 0→1 spring with overshoot: scale = 1 + 0.22·sin-like curve.
        final s = 1.0 + (0.22 * _pop.value * (1.0 - _pop.value) * 4.0);
        return Transform.scale(
          scale: s,
          child: child,
        );
      },
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _tap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          height: h,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            // Light glass — almost-white translucent, NO BackdropFilter.
            color: widget.selected
                ? const Color(0x2EFFFFFF)
                : const Color(0x14FFFFFF),
            borderRadius: BorderRadius.circular(h / 2),
            shape: BoxShape.rectangle,
            border: Border.all(
              color: widget.selected
                  ? const Color(0x66FFFFFF)
                  : const Color(0x1AFFFFFF),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Lottie.asset(
                widget.emojiAsset,
                key: ValueKey('emoji-$_playToken'),
                width: emoji,
                height: emoji,
                repeat: false,
                // Static first frame until tapped; then plays once.
                animate: _playToken > 0,
              ),
              const SizedBox(width: 3),
              Text(
                _formatCount(widget.count),
                style: TextStyle(
                  fontSize: widget.compact ? 10 : 10.5,
                  height: 1.0,
                  fontWeight: FontWeight.w600,
                  color: widget.selected
                      ? Colors.white
                      : Colors.white.withAlpha(0xD9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _formatCount(int n) {
    if (n >= 1000000) {
      final v = n / 1000000;
      return '${v.toStringAsFixed(v < 10 ? 1 : 0)}M';
    }
    if (n >= 1000) {
      final v = n / 1000;
      return '${v.toStringAsFixed(v < 10 ? 1 : 0)}K';
    }
    return '$n';
  }
}
