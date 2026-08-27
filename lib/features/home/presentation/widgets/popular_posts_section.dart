import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import '../../../../core/motion/pandly_motion.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../../../core/theme/pandly_typography.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../shared/widgets/asset_image_safe.dart';
import '../../../../shared/widgets/premium_glass_surface.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';

/// Data model representing a Live Room ("Sala en Vivo")
class LiveRoom {
  const LiveRoom({
    required this.id,
    required this.title,
    required this.category,
    required this.categoryLabel,
    required this.typeIcon,
    required this.accentColor,
    required this.imagePath,
    required this.listenersCount,
    required this.isLive,
    this.hostName = 'Host Steve',
  });

  final String id;
  final String title;
  final String category;
  final String categoryLabel;
  final IconData typeIcon;
  final Color accentColor;
  final String imagePath;
  final String listenersCount;
  final bool isLive;
  final String hostName;
}

class PopularPostsSection extends StatefulWidget {
  const PopularPostsSection({
    super.key,
    this.onRoomTap,
    this.onAshStationTap,
    this.onStoryNightTap,
  });

  final ValueChanged<LiveRoom>? onRoomTap;
  final VoidCallback? onAshStationTap;
  final VoidCallback? onStoryNightTap;

  @override
  State<PopularPostsSection> createState() => _PopularPostsSectionState();
}

class _PopularPostsSectionState extends State<PopularPostsSection> {
  int _selectedFilterIndex = 0;

  static const List<String> _filters = [
    'Populares',
    'Recientes',
    'Roleplay',
    'Conversaciones',
    'Cine',
    'Juegos',
  ];

  static const List<LiveRoom> _allRooms = [
    // 1. Roleplay Hero Stage (Project Z / Amino Hazbin Helluva)
    LiveRoom(
      id: 'room_hazbin',
      title: 'ʜᴇʟʟᴜᴠᴀ-ʜᴀᴢʙɪɴ\nᴍᴜʟᴛɪᴠᴇʀꜱᴇ ʀᴏʟᴇᴘʟᴀʏ 💫',
      category: 'Roleplay',
      categoryLabel: 'Roleplay 💫',
      typeIcon: Icons.auto_awesome_rounded,
      accentColor: Color(0xFFFF2D55),
      imagePath: 'assets/images/Hazbin_Helluva_Multiverse_Roleplay.webp',
      listenersCount: '2.8K',
      isLive: true,
      hostName: 'Charlie & Alastor',
    ),
    // 2. Roleplay Multiverse (Project Z / Amino Fnaf)
    LiveRoom(
      id: 'room_fnaf',
      title: '𝔽𝕟𝕒𝕗 𝕄𝕦𝕝𝕥𝕚𝕧𝕖𝕣𝕤𝕖\nℝ𝕠𝕝𝕖𝕡𝕝𝕒𝕪',
      category: 'Roleplay',
      categoryLabel: 'Multiverso 🐻',
      typeIcon: Icons.auto_awesome_rounded,
      accentColor: Color(0xFFFF9500),
      imagePath: 'assets/images/Fnaf_Multiverse.jpg',
      listenersCount: '1.9K',
      isLive: true,
      hostName: 'FazbearHost',
    ),
    // 3. Sala de Voz en Vivo (Pau Tecate)
    LiveRoom(
      id: 'room_pau',
      title: '｡* ﾟ.*.｡PAU TECATE',
      category: 'Conversaciones',
      categoryLabel: 'Sala de Voz 🎙️',
      typeIcon: Icons.spatial_audio_rounded,
      accentColor: Color(0xFF34C759),
      imagePath: 'assets/images/PAU TECATE.jpg',
      listenersCount: '1.2K',
      isLive: true,
      hostName: 'Pau Tecate',
    ),
    // 4. Cine / Magic Roleplay (Harry Potter)
    LiveRoom(
      id: 'room_harry',
      title: '𝐻𝒶𝓇𝓇𝓎 𝒫𝑜𝓉𝓉𝑒𝓇 𝑅𝑜𝓁\n(𝒩𝑜 𝒞𝒶𝓃𝑜𝓃)',
      category: 'Cine',
      categoryLabel: 'Magic Rol 🪄',
      typeIcon: Icons.movie_creation_rounded,
      accentColor: Color(0xFF007AFF),
      imagePath: 'assets/images/Harry Potter.jpg',
      listenersCount: '845',
      isLive: true,
      hostName: 'HogwartsExpress',
    ),
    // 5. Juegos & Speed Roleplay (Sonic New Worlds)
    LiveRoom(
      id: 'room_sonic',
      title: '𝕊𝕠𝕟𝕚𝕔 ℝ𝕠𝕝𝕖𝕡𝕝𝕒𝕪\nℕ𝕖𝕨 𝕎𝕠𝕣𝕝𝕕𝕤 🌪️',
      category: 'Juegos',
      categoryLabel: 'Sonic Worlds 🌪️',
      typeIcon: Icons.sports_esports_rounded,
      accentColor: Color(0xFFAF52DE),
      imagePath: 'assets/images/Sonic_Roleplay_New Worlds.webp',
      listenersCount: '730',
      isLive: true,
      hostName: 'SonicHost',
    ),
  ];

  List<LiveRoom> get _filteredRooms {
    final selectedFilter = _filters[_selectedFilterIndex];
    if (selectedFilter == 'Populares') {
      return _allRooms;
    } else if (selectedFilter == 'Recientes') {
      return List<LiveRoom>.from(_allRooms.reversed);
    } else {
      final matches = _allRooms.where((r) => r.category == selectedFilter).toList();
      if (matches.length >= 5) return matches.take(5).toList();
      // Fill remaining with other rooms to maintain exact 5-bento structure
      final result = List<LiveRoom>.from(matches);
      for (final room in _allRooms) {
        if (!result.contains(room)) {
          result.add(room);
        }
        if (result.length == 5) break;
      }
      return result;
    }
  }

  void _onSelectFilter(int index) {
    if (_selectedFilterIndex != index) {
      HapticFeedback.selectionClick();
      setState(() {
        _selectedFilterIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final rooms = _filteredRooms;
    final room1 = rooms[0];
    final room2 = rooms[1];
    final room3 = rooms[2];
    final room4 = rooms[3];
    final room5 = rooms[4];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title Header
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 8),
          child: Text(
            'Salas en vivo',
            style: PandlyTypography.sectionTitle,
          ),
        ),

        // Apple Liquid Glass Segmented Filter Pills (Populares, Recientes, Roleplay...)
        SizedBox(
          height: 34,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: _filters.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final isSelected = index == _selectedFilterIndex;
              return RepaintBoundary(
                child: GestureDetector(
                  onTap: () => _onSelectFilter(index),
                  child: isSelected
                      ? LiquidGlassLens(
                          style: const LiquidGlassStyle(
                            shape: LiquidGlassShape.continuousRoundedRectangle(
                              cornerRadius: 16,
                              borderWidth: 1.2,
                              lightIntensity: 1.5,
                              lightDirection: 80,
                              borderType: OpticalBorder(
                                borderSaturation: 1.3,
                                ambientIntensity: 1.4,
                                borderSolidity: 0.3,
                              ),
                            ),
                            refraction: LiquidGlassRefraction(
                              magnification: 1.04,
                              distortion: 0.12,
                              distortionWidth: 20,
                            ),
                            appearance: LiquidGlassAppearance(
                              saturation: 1.3,
                              color: Color(0x33FFFFFF),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            alignment: Alignment.center,
                            child: Text(
                              _filters[index],
                              style: PandlyTypography.diatypeBase.copyWith(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      : Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                          alignment: Alignment.center,
                          decoration: ShapeDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            shape: PandlySquircleBorder(
                              cornerRadius: 16,
                              exponent: PandlyExponent.button,
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.12),
                                width: 0.8,
                              ),
                            ),
                          ),
                          child: Text(
                            _filters[index],
                            style: PandlyTypography.diatypeBase.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: PandlyColors.coolSilver,
                            ),
                          ),
                        ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),

        // Dynamic 5-Room Apple Bento Composition with Smooth Cross-fade Switcher
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: Column(
            key: ValueKey<int>(_selectedFilterIndex),
            children: [
              // 1. HERO ROOM: Full-Width Wide Horizontal Rectangle
              SizedBox(
                height: 120,
                width: double.infinity,
                child: _RoomBentoCard(
                  room: room1,
                  isHero: true,
                  onTap: () {
                    widget.onAshStationTap?.call();
                    widget.onRoomTap?.call(room1);
                  },
                ),
              ),
              const SizedBox(height: 8),

              // ROW 1: 2 Horizontal Rectangular Rooms (50% / 50% Width)
              SizedBox(
                height: 72,
                child: Row(
                  children: [
                    // 2. ROOM 2 (Top Left Rectangle)
                    Expanded(
                      child: _RoomBentoCard(
                        room: room2,
                        isHero: false,
                        onTap: () {
                          widget.onStoryNightTap?.call();
                          widget.onRoomTap?.call(room2);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),

                    // 3. ROOM 3 (Top Right Rectangle)
                    Expanded(
                      child: _RoomBentoCard(
                        room: room3,
                        isHero: false,
                        onTap: () {
                          widget.onRoomTap?.call(room3);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),

              // ROW 2: 2 Horizontal Rectangular Rooms (50% / 50% Width)
              SizedBox(
                height: 72,
                child: Row(
                  children: [
                    // 4. ROOM 4 (Bottom Left Rectangle)
                    Expanded(
                      child: _RoomBentoCard(
                        room: room4,
                        isHero: false,
                        onTap: () {
                          widget.onRoomTap?.call(room4);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),

                    // 5. ROOM 5 (Bottom Right Rectangle)
                    Expanded(
                      child: _RoomBentoCard(
                        room: room5,
                        isHero: false,
                        onTap: () {
                          widget.onRoomTap?.call(room5);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Card Component for a single Live Room with Spring Press Dynamics, Apple Superellipse Rectangles & Vertical Glass Badge
class _RoomBentoCard extends StatefulWidget {
  const _RoomBentoCard({
    required this.room,
    required this.isHero,
    required this.onTap,
  });

  final LiveRoom room;
  final bool isHero;
  final VoidCallback onTap;

  @override
  State<_RoomBentoCard> createState() => _RoomBentoCardState();
}

class _RoomBentoCardState extends State<_RoomBentoCard>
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
    final room = widget.room;
    final isHero = widget.isHero;
    final cornerRadius = isHero ? 20.0 : 16.0;

    return Semantics(
      button: true,
      label: 'Sala en vivo: ${room.title}, oyentes ${room.listenersCount}',
      child: AnimatedBuilder(
        animation: _springController,
        builder: (context, child) {
          final pressAmount = _springController.value.clamp(0.0, 1.0);
          final scale = (1.0 - (0.04 * pressAmount)).clamp(0.92, 1.05);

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
              child: ClipPath(
                clipper: PandlySquircleClipper(
                  cornerRadius: cornerRadius,
                  exponent: PandlyExponent.card,
                ),
                child: PremiumGlassSurface(
                  level: GlassLevel.elevated,
                  borderRadius: cornerRadius,
                  useLiquidGlass: false,
                  padding: EdgeInsets.zero,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // ⚡ John Carmack Parallax Depth Cover Image
                      Transform.scale(
                        scale: 1.08,
                        child: AssetImageSafe(
                          assetPath: room.imagePath,
                          fit: BoxFit.cover,
                          // Hero card spans up to the full 460dp column cap;
                          // ×1.08 permanent parallax ⇒ ceil(460×1.08)=497
                          // logical required width. Row cards ≈211dp.
                          // Width axis governs cover scale for every mapped
                          // source aspect.
                          maxDecodeLogicalWidth: widget.isHero ? 497 : 220,
                          fallbackWidget: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topRight,
                                end: Alignment.bottomLeft,
                                colors: [
                                  const Color(0xFF1E2127),
                                  room.accentColor.withAlpha(50),
                                  PandlyColors.oledBase,
                                ],
                              ),
                            ),
                            child: Center(
                              child: Icon(
                                room.typeIcon,
                                color: room.accentColor.withAlpha(180),
                                size: isHero ? 36 : 24,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Gradient Dark Overlay for Editorial Legibility
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0x22000000),
                              Color(0x66000000),
                              Color(0xF807090C),
                            ],
                            stops: [0.0, 0.45, 1.0],
                          ),
                        ),
                      ),

                      // VERTICAL GLASS TYPE BADGE WITH BREATHING PULSE (Steve Jobs Requirement)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: _VerticalGlassTypeBadge(
                          typeIcon: room.typeIcon,
                          accentColor: room.accentColor,
                          isHero: isHero,
                          isLive: room.isLive,
                        ),
                      ),

                      // TOP RIGHT: LIVE Viewer / Listener Counter Badge with Audio Pulse (Luke Wroblewski Requirement)
                      Positioned(
                        top: 8,
                        right: 8,
                        child: _LiveAudioPulseCounter(
                          listenersCount: room.listenersCount,
                          isHero: isHero,
                          isLive: room.isLive,
                          accentColor: room.accentColor,
                        ),
                      ),

                      // BOTTOM EDITORIAL CONTENT
                      Positioned(
                        left: isHero ? 12 : 8,
                        right: isHero ? 12 : 8,
                        bottom: isHero ? 12 : 8,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              room.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: isHero
                                  ? PandlyTypography.editorialHero.copyWith(fontSize: 16)
                                  : PandlyTypography.diatypeBase.copyWith(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      height: 1.15,
                                      color: PandlyColors.snowWhite,
                                    ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              room.categoryLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: PandlyTypography.editorialSub.copyWith(
                                fontSize: isHero ? 11 : 9.5,
                                color: room.accentColor.withAlpha(230),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Vertical Glass Type Badge with Steve Jobs Breathing Pulse (Cuadro/Banner Chico Vertical con Asset/Icono por Tipo de Sala)
class _VerticalGlassTypeBadge extends StatefulWidget {
  const _VerticalGlassTypeBadge({
    required this.typeIcon,
    required this.accentColor,
    required this.isHero,
    required this.isLive,
  });

  final IconData typeIcon;
  final Color accentColor;
  final bool isHero;
  final bool isLive;

  @override
  State<_VerticalGlassTypeBadge> createState() => _VerticalGlassTypeBadgeState();
}

class _VerticalGlassTypeBadgeState extends State<_VerticalGlassTypeBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = widget.isHero ? 28.0 : 24.0;
    final height = widget.isHero ? 36.0 : 30.0;

    // Static icon column prefix hoisted out of the per-frame builder.
    final Widget staticPrefix = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          widget.typeIcon,
          color: widget.accentColor,
          size: widget.isHero ? 14 : 12,
        ),
        const SizedBox(height: 2),
      ],
    );

    return AnimatedBuilder(
      animation: _pulseController,
      child: staticPrefix,
      builder: (context, child) {
        final pulse = _pulseController.value;
        final scale = 0.90 + (pulse * 0.20); // 0.90x to 1.10x pulse scale

        return Container(
          width: width,
          height: height,
          decoration: ShapeDecoration(
            color: Colors.black.withAlpha(170),
            shape: PandlySquircleBorder(
              cornerRadius: 8,
              exponent: PandlyExponent.card,
              side: BorderSide(
                color: widget.accentColor.withAlpha((140 + (100 * pulse)).toInt()),
                width: 0.9,
              ),
            ),
            shadows: [
              BoxShadow(
                color: widget.accentColor.withAlpha((60 + (60 * pulse)).toInt()),
                blurRadius: 8 + (4 * pulse),
                spreadRadius: -1,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (child != null) child,
              Transform.scale(
                scale: widget.isLive ? scale : 1.0,
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: ShapeDecoration(
                    color: widget.isLive ? const Color(0xFFFF2D55) : widget.accentColor,
                    shape: const PandlySquircleBorder(
                      cornerRadius: 2,
                      exponent: PandlyExponent.squircle,
                    ),
                    shadows: [
                      BoxShadow(
                        color: widget.isLive ? const Color(0xFFFF2D55) : widget.accentColor,
                        blurRadius: 4 + (3 * pulse),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Luke Wroblewski Spatial Audio Pulse Counter Badge
class _LiveAudioPulseCounter extends StatefulWidget {
  const _LiveAudioPulseCounter({
    required this.listenersCount,
    required this.isHero,
    required this.isLive,
    required this.accentColor,
  });

  final String listenersCount;
  final bool isHero;
  final bool isLive;
  final Color accentColor;

  @override
  State<_LiveAudioPulseCounter> createState() => _LiveAudioPulseCounterState();
}

class _LiveAudioPulseCounterState extends State<_LiveAudioPulseCounter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Static icon+label row hoisted out of the per-frame builder.
    final Widget staticRow = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          widget.isLive ? Icons.spatial_audio_rounded : Icons.person_outline_rounded,
          color: widget.isLive ? const Color(0xFFFF2D55) : PandlyColors.coolSilver,
          size: widget.isHero ? 12 : 10,
        ),
        const SizedBox(width: 4),
        Text(
          widget.listenersCount,
          style: PandlyTypography.counterText.copyWith(
            color: PandlyColors.snowWhite,
            fontSize: widget.isHero ? 10.5 : 9.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );

    return AnimatedBuilder(
      animation: _glowController,
      child: staticRow,
      builder: (context, child) {
        final glow = _glowController.value;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3.5),
          decoration: ShapeDecoration(
            color: Colors.black.withAlpha(175),
            shape: PandlySquircleBorder(
              cornerRadius: 8,
              exponent: PandlyExponent.button,
              side: BorderSide(
                color: widget.isLive
                    ? const Color(0xFFFF2D55).withAlpha((70 + (70 * glow)).toInt())
                    : Colors.white.withAlpha(35),
                width: 0.6,
              ),
            ),
            shadows: widget.isLive
                ? [
                    BoxShadow(
                      color: const Color(0xFFFF2D55).withAlpha((40 + (50 * glow)).toInt()),
                      blurRadius: 8,
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (child != null) child,
            ],
          ),
        );
      },
    );
  }
}
