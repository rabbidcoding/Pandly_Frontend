import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import '../../../../core/theme/pandly_typography.dart';

/// Linear feed section tabs — no background, consecutive white labels.
/// Selection grows the label with a soft physical spring; a short
/// minimalist white underline slides between tabs with the same spring.
class PandlyFeedTabs extends StatefulWidget {
  const PandlyFeedTabs({
    super.key,
    this.onTabSelected,
    this.initialIndex = 0,
  });

  final ValueChanged<int>? onTabSelected;
  final int initialIndex;

  static const tabs = <String>[
    'For You',
    'Latest',
    'From My Circle',
    'People I Follow',
  ];

  @override
  State<PandlyFeedTabs> createState() => _PandlyFeedTabsState();
}

class _PandlyFeedTabsState extends State<PandlyFeedTabs>
    with SingleTickerProviderStateMixin {
  // Soft critically-damped spring: smooth settle, no bounce.
  static const _spring = SpringDescription(
    mass: 0.8,
    stiffness: 380,
    damping: 28,
  );

  static const _lineWidth = 18.0;
  static const _lineHeight = 2.6;

  late final AnimationController _position; // fractional tab index
  late int _selected;
  bool _measured = false;
  final List<double> _centers = [];
  final GlobalKey _stackKey = GlobalKey();
  final List<GlobalKey> _tabKeys = List<GlobalKey>.generate(
    PandlyFeedTabs.tabs.length,
    (_) => GlobalKey(),
  );

  @override
  void initState() {
    super.initState();
    _selected = widget.initialIndex.clamp(0, PandlyFeedTabs.tabs.length - 1);
    _position = AnimationController.unbounded(
      vsync: this,
      value: _selected.toDouble(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  void _measure() {
    if (!mounted) return;
    // Measure relative to the Stack (not the outer SizedBox) so the
    // SingleChildScrollView padding and scroll offset never skew the
    // underline position.
    final stackBox =
        _stackKey.currentContext?.findRenderObject() as RenderBox?;
    if (stackBox == null || !stackBox.hasSize) return;
    final measured = List<double>.generate(_tabKeys.length, (i) {
      final tb = _tabKeys[i].currentContext?.findRenderObject() as RenderBox?;
      if (tb == null || !tb.hasSize) return 0.0;
      return tb.localToGlobal(Offset.zero, ancestor: stackBox).dx +
          tb.size.width / 2;
    });
    if (mounted && measured.any((c) => c > 0)) {
      setState(() {
        _centers
          ..clear()
          ..addAll(measured);
        _measured = true;
      });
    }
  }

  double _lineCenterX(double v) {
    final n = _centers.length;
    if (n < 2) return 0;
    final clamped = v.clamp(0.0, (n - 1).toDouble());
    final i = clamped.floor().clamp(0, n - 2);
    final t = clamped - i;
    return _centers[i] + ((_centers[i + 1] - _centers[i]) * t);
  }

  void _select(int i) {
    if (i == _selected) return;
    _position.animateWith(
      SpringSimulation(_spring, _position.value, i.toDouble(), 0),
    );
    setState(() => _selected = i);
    widget.onTabSelected?.call(i);
  }

  @override
  void dispose() {
    _position.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        physics: const ClampingScrollPhysics(),
        child: AnimatedBuilder(
          animation: _position,
          builder: (context, _) {
            final v = _position.value;
            return Stack(
              key: _stackKey,
              clipBehavior: Clip.none,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    for (var i = 0; i < PandlyFeedTabs.tabs.length; i++)
                      _tab(PandlyFeedTabs.tabs[i], i, v),
                  ],
                ),
                // Minimalist sliding underline — short, medium-small girth.
                if (_measured)
                  Positioned(
                    left: _lineCenterX(v) - _lineWidth / 2,
                    bottom: 1,
                    child: Container(
                      width: _lineWidth,
                      height: _lineHeight,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _tab(String label, int i, double v) {
    // Continuous physical depth: scale + fade follow the spring value.
    final d = (v - i).abs().clamp(0.0, 1.0);
    final scale = 1.0 - (0.16 * d); // 1.0 selected → 0.84 rest
    final opacity = 1.0 - (0.45 * d); // 1.0 selected → 0.55 rest
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _select(i),
      child: Padding(
        padding: EdgeInsets.only(right: i == PandlyFeedTabs.tabs.length - 1 ? 0 : 22),
        child: Transform.scale(
          scale: scale,
          alignment: Alignment.bottomCenter,
          child: Opacity(
            opacity: opacity,
            child: Text(
              // Key on the Text itself: the GestureDetector box includes the
              // trailing 22dp padding, which shifted the underline +11dp right.
              label,
              key: _tabKeys[i],
              style: PandlyTypography.diatypeBase.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
