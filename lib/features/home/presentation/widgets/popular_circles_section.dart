import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import '../../../../core/motion/pandly_motion.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../../../core/theme/pandly_typography.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../shared/widgets/asset_image_safe.dart';
import '../../../../shared/widgets/premium_glass_surface.dart';

/// Data model representing a Popular Circle / Community
class PopularCircleData {
  const PopularCircleData({
    required this.id,
    required this.name,
    required this.category,
    required this.membersCount,
    required this.imagePath,
    required this.badgeLabel,
    required this.accentColor,
    required this.avatarStack,
    this.isJoined = false,
  });

  final String id;
  final String name;
  final String category;
  final String membersCount;
  final String imagePath;
  final String badgeLabel;
  final Color accentColor;
  final List<String> avatarStack;
  final bool isJoined;
}

class PopularCirclesSection extends StatefulWidget {
  const PopularCirclesSection({
    super.key,
    this.onCircleTap,
    this.onSeeAllTap,
  });

  final ValueChanged<PopularCircleData>? onCircleTap;
  final VoidCallback? onSeeAllTap;

  @override
  State<PopularCirclesSection> createState() => _PopularCirclesSectionState();
}

class _PopularCirclesSectionState extends State<PopularCirclesSection> {
  late final List<PopularCircleData> _circles;

  @override
  void initState() {
    super.initState();
    _circles = [
      const PopularCircleData(
        id: 'arte_amino',
        name: 'Arte Amino!',
        category: 'Dibujo, OCs & Arte',
        membersCount: '4.8K',
        imagePath: 'assets/images/Arte_Amino.png',
        badgeLabel: '🎨 OFICIAL',
        accentColor: Color(0xFF007AFF),
        avatarStack: [
          'assets/images/MISS_HEED.jpg',
          'assets/images/PAU TECATE.jpg',
          'assets/images/Panda_Head.png',
        ],
      ),
      const PopularCircleData(
        id: 'don_comedia',
        name: 'La Banda de Don Comedia',
        category: 'Memes & Humor Latino',
        membersCount: '3.2K',
        imagePath: 'assets/images/Banda_de_Don_Comedia.jpg',
        badgeLabel: '🤡 HUMOR',
        accentColor: Color(0xFFFF9500),
        avatarStack: [
          'assets/images/Panda_Head.png',
          'assets/images/MISS_HEED.jpg',
          'assets/images/PAU TECATE.jpg',
        ],
      ),
      const PopularCircleData(
        id: 'chainsawman_esp',
        name: 'Chainsawman ESP',
        category: 'Anime & Manga Lore',
        membersCount: '5.1K',
        imagePath: 'assets/images/Chainsawman.jpg',
        badgeLabel: '🔥 POPULAR',
        accentColor: Color(0xFFFF2D55),
        avatarStack: [
          'assets/images/PAU TECATE.jpg',
          'assets/images/Panda_Head.png',
          'assets/images/MISS_HEED.jpg',
        ],
      ),
      const PopularCircleData(
        id: 'godzilla_la',
        name: 'Godzilla L.A',
        category: 'Kaiju & Sci-Fi Universe',
        membersCount: '1.9K',
        imagePath: 'assets/images/GLAA_AMINO.jpg',
        badgeLabel: '🦖 KAIJU',
        accentColor: Color(0xFF32D74B),
        avatarStack: [
          'assets/images/MISS_HEED.jpg',
          'assets/images/Panda_Head.png',
          'assets/images/PAU TECATE.jpg',
        ],
      ),
      const PopularCircleData(
        id: 'fnafhs_amino',
        name: 'FNAFHS Amino',
        category: 'Comunidad & Roleplay',
        membersCount: '2.7K',
        imagePath: 'assets/images/FnafHS_Amino.jpg',
        badgeLabel: '⭐ FANDOM',
        accentColor: Color(0xFFAF52DE),
        avatarStack: [
          'assets/images/PAU TECATE.jpg',
          'assets/images/MISS_HEED.jpg',
          'assets/images/Panda_Head.png',
        ],
      ),
    ];
  }

  void _toggleJoin(int index) {
    HapticFeedback.mediumImpact();
    setState(() {
      final old = _circles[index];
      _circles[index] = PopularCircleData(
        id: old.id,
        name: old.name,
        category: old.category,
        membersCount: old.membersCount,
        imagePath: old.imagePath,
        badgeLabel: old.badgeLabel,
        accentColor: old.accentColor,
        avatarStack: old.avatarStack,
        isJoined: !old.isJoined,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header Row with Live Badge & "Ver todos" Action
        Padding(
          padding: const EdgeInsets.only(left: 2, right: 4, bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        'Círculos destacados',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PandlyTypography.sectionTitle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: PandlyColors.intenseRed.withAlpha(25),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: PandlyColors.intenseRed.withAlpha(70),
                          width: 0.8,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 5,
                            height: 5,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: PandlyColors.intenseRed,
                              boxShadow: [
                                BoxShadow(
                                  color: PandlyColors.intenseRed,
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'COMUNIDAD',
                            style: PandlyTypography.counterText.copyWith(
                              color: PandlyColors.intenseRed,
                              fontSize: 8.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  widget.onSeeAllTap?.call();
                },
                child: Text(
                  'Ver todos →',
                  style: PandlyTypography.editorialSub.copyWith(
                    color: PandlyColors.coolSilver,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Horizontal Apple Carousel of Community Circle Cards
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 2),
            itemCount: _circles.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final circle = _circles[index];
              return _CircleCardTile(
                circle: circle,
                onTap: () => widget.onCircleTap?.call(circle),
                onJoinTap: () => _toggleJoin(index),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Individual Community Circle Card with Apple Superellipse & Overlapping Member Avatars
class _CircleCardTile extends StatefulWidget {
  const _CircleCardTile({
    required this.circle,
    required this.onTap,
    required this.onJoinTap,
  });

  final PopularCircleData circle;
  final VoidCallback onTap;
  final VoidCallback onJoinTap;

  @override
  State<_CircleCardTile> createState() => _CircleCardTileState();
}

class _CircleCardTileState extends State<_CircleCardTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _springController;

  @override
  void initState() {
    super.initState();
    _springController = AnimationController.unbounded(vsync: this);
  }

  @override
  void dispose() {
    _springController.dispose();
    super.dispose();
  }

  void _animateSpring(double target, {double velocity = 0.0}) {
    final simulation = SpringSimulation(
      PandlyMotion.jellySpring,
      _springController.value,
      target,
      velocity,
    );
    _springController.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    final circle = widget.circle;

    return AnimatedBuilder(
      animation: _springController,
      builder: (context, child) {
        final pressAmount = _springController.value.clamp(0.0, 1.0);
        final scale = (1.0 - (0.035 * pressAmount)).clamp(0.93, 1.04);

        return GestureDetector(
          onTapDown: (_) => _animateSpring(1.0, velocity: 2.0),
          onTapUp: (_) => _animateSpring(0.0, velocity: -2.0),
          onTapCancel: () => _animateSpring(0.0, velocity: -1.0),
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onTap();
          },
          child: Transform.scale(
            scale: scale,
            child: SizedBox(
              width: 220,
              height: 115,
              child: ClipPath(
                clipper: const PandlySquircleClipper(
                  cornerRadius: 18.0,
                  exponent: PandlyExponent.card,
                ),
                child: PremiumGlassSurface(
                  level: GlassLevel.elevated,
                  borderRadius: 18.0,
                  useLiquidGlass: false,
                  padding: EdgeInsets.zero,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                    // 1. Full-Bleed Cover Image Background
                    AssetImageSafe(
                      assetPath: circle.imagePath,
                      fit: BoxFit.cover,
                      // 220×115 card; width axis governs for every mapped
                      // source aspect (portrait masters dominate here).
                      maxDecodeLogicalWidth: 220,
                        fallbackWidget: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topRight,
                              end: Alignment.bottomLeft,
                              colors: [
                                const Color(0xFF1E2127),
                                circle.accentColor.withAlpha(60),
                                PandlyColors.oledBase,
                              ],
                            ),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.groups_rounded,
                              color: circle.accentColor,
                              size: 32,
                            ),
                          ),
                        ),
                      ),

                      // 2. Dark Gradient Overlay for Editorial Legibility
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0x33000000),
                              Color(0x77000000),
                              Color(0xF807090C),
                            ],
                            stops: [0.0, 0.45, 1.0],
                          ),
                        ),
                      ),

                      // 3. Card Internal Layout Content
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Top Row: Glass Category/Badge Tag
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: ShapeDecoration(
                                    color: Colors.black.withAlpha(160),
                                    shape: PandlySquircleBorder(
                                      cornerRadius: 8,
                                      exponent: PandlyExponent.button,
                                      side: BorderSide(
                                        color: circle.accentColor.withAlpha(180),
                                        width: 0.8,
                                      ),
                                    ),
                                    shadows: [
                                      BoxShadow(
                                        color: circle.accentColor.withAlpha(60),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    circle.badgeLabel,
                                    style: PandlyTypography.counterText.copyWith(
                                      color: PandlyColors.snowWhite,
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Bottom Area: Title, Category Subtitle, Members Stack & Join Action
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  circle.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: PandlyTypography.diatypeBase.copyWith(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: PandlyColors.snowWhite,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  circle.category,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: PandlyTypography.editorialSub.copyWith(
                                    fontSize: 10,
                                    color: circle.accentColor.withAlpha(240),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    // Member Avatars Stack & Member Count Badge
                                    Expanded(
                                      child: Row(
                                        children: [
                                          _StackedAvatarGroup(
                                            avatarPaths: circle.avatarStack,
                                          ),
                                          const SizedBox(width: 6),
                                          Flexible(
                                            child: Text(
                                              '${circle.membersCount} miemb.',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: PandlyTypography.counterText.copyWith(
                                                color: PandlyColors.coolSilver,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),

                                    // iOS Glass "Unirse" / "Miembro ✓" Action Pill Button
                                    GestureDetector(
                                      onTap: widget.onJoinTap,
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 200),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        decoration: ShapeDecoration(
                                          color: circle.isJoined
                                              ? Colors.white.withAlpha(25)
                                              : circle.accentColor,
                                          shape: PandlySquircleBorder(
                                            cornerRadius: 10,
                                            exponent: PandlyExponent.button,
                                            side: BorderSide(
                                              color: circle.isJoined
                                                  ? Colors.white.withAlpha(40)
                                                  : Colors.white.withAlpha(100),
                                              width: 0.8,
                                            ),
                                          ),
                                          shadows: circle.isJoined
                                              ? null
                                              : [
                                                  BoxShadow(
                                                    color: circle.accentColor.withAlpha(100),
                                                    blurRadius: 6,
                                                  ),
                                                ],
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (circle.isJoined) ...[
                                              const Icon(
                                                Icons.check_rounded,
                                                color: PandlyColors.snowWhite,
                                                size: 11,
                                              ),
                                              const SizedBox(width: 3),
                                            ],
                                            Text(
                                              circle.isJoined ? 'Miembro' : 'Unirse',
                                              style: PandlyTypography.diatypeBase.copyWith(
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w700,
                                                color: PandlyColors.snowWhite,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Overlapping Member Avatars Stack Widget (Estilo iOS App Store)
class _StackedAvatarGroup extends StatelessWidget {
  const _StackedAvatarGroup({
    required this.avatarPaths,
  });

  final List<String> avatarPaths;

  @override
  Widget build(BuildContext context) {
    const avatarSize = 20.0;
    const overlapOffset = 13.0;

    return SizedBox(
      height: avatarSize,
      width: avatarSize + (avatarPaths.length - 1) * overlapOffset,
      child: Stack(
        children: List.generate(avatarPaths.length, (index) {
          return Positioned(
            left: index * overlapOffset,
            child: Container(
              width: avatarSize,
              height: avatarSize,
              decoration: ShapeDecoration(
                shape: const PandlySquircleBorder(
                  cornerRadius: 6,
                  exponent: PandlyExponent.squircle,
                  side: BorderSide(
                    color: Color(0x66FFFFFF),
                    width: 0.9,
                  ),
                ),
                shadows: [
                  BoxShadow(
                    color: Colors.black.withAlpha(120),
                    blurRadius: 4,
                    offset: const Offset(0, 1.5),
                  ),
                ],
              ),
              child: ClipPath(
                clipper: const PandlySquircleClipper(
                  cornerRadius: 6,
                  exponent: PandlyExponent.squircle,
                ),
                child: AssetImageSafe(
                  assetPath: avatarPaths[index],
                  fit: BoxFit.cover,
                  // 20dp stacked avatar; width governs (square box).
                  maxDecodeLogicalWidth: 20,
                  fallbackWidget: Container(
                    color: PandlyColors.slateGlass,
                    child: const Icon(
                      Icons.person,
                      size: 12,
                      color: PandlyColors.coolSilver,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

