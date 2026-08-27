import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import '../../../../core/motion/pandly_motion.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../../../core/theme/pandly_typography.dart';
import '../../../../shared/widgets/asset_image_safe.dart';
import '../../../../shared/widgets/glass_icon_button.dart';
import '../../../../shared/widgets/overlay_coordinator.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';

class ProfileStatusHeader extends StatelessWidget {
  const ProfileStatusHeader({
    super.key,
    this.userName = '✶✶ 𝙼𝚒𝚜𝚜 𝙷𝚎𝚎𝚍 ✶✶',
    this.profileImagePath = 'assets/images/MISS_HEED.jpg',
    this.genderSymbol = '♀',
    this.genderColor = const Color(0xFFFF2D55),
    this.onProfileTap,
    this.onSearchTap,
    this.onGifButtonTap,
    this.onMessagesTap,
    this.onGroupsTap,
    this.onNotificationsTap,
  });

  final String userName;
  final String profileImagePath;
  final String? genderSymbol;
  final Color? genderColor;
  final VoidCallback? onProfileTap;
  final VoidCallback? onSearchTap;
  final VoidCallback? onGifButtonTap;
  final VoidCallback? onMessagesTap;
  final VoidCallback? onGroupsTap;
  final VoidCallback? onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Header Row: User Profile (Left) & 4 Action Buttons (Right) PERFECTLY CENTER ALIGNED
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // User Profile & Online Status (Left - Dynamic Adaptive Name + Gender Symbol)
            Expanded(
              child: GestureDetector(
                onTap: onProfileTap,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Hero(
                      tag: OverlayCoordinator.profileAvatarHeroTag,
                      child: Container(
                        width: 42,
                        height: 42,
                        decoration: ShapeDecoration(
                          shape: PandlySquircleBorder(
                            cornerRadius: 21,
                            exponent: PandlyExponent.squircle,
                            side: BorderSide(
                              color: Colors.white.withAlpha(60),
                              width: 1.2,
                            ),
                          ),
                        ),
                        child: ClipPath(
                          clipper: const PandlySquircleClipper(
                            cornerRadius: 21,
                            exponent: PandlyExponent.squircle,
                          ),
                          child: AssetImageSafe(
                            assetPath: profileImagePath,
                            fit: BoxFit.cover,
                            // 42dp header avatar (square master, square box).
                            maxDecodeLogicalWidth: 42,
                            fallbackWidget: Container(
                              color: PandlyColors.slateGlass,
                              child: Center(
                                child: Text(
                                  userName.isNotEmpty ? userName[0].toUpperCase() : '🐼',
                                  style: PandlyTypography.userName.copyWith(fontSize: 18),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  userName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: PandlyTypography.userName,
                                ),
                              ),
                              if (genderSymbol != null) ...[
                                const SizedBox(width: 3),
                                Text(
                                  genderSymbol!,
                                  style: TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.bold,
                                    color: genderColor ?? const Color(0xFF29B6F6),
                                    height: 1.0,
                                    shadows: [
                                      Shadow(
                                        color: (genderColor ?? const Color(0xFF29B6F6)).withAlpha(180),
                                        blurRadius: 5.0,
                                      ),
                                      Shadow(
                                        color: (genderColor ?? const Color(0xFF29B6F6)).withAlpha(100),
                                        blurRadius: 10.0,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: const ShapeDecoration(
                                  color: Color(0xFF00E676), // Static Emerald Neon Indicator
                                  shape: PandlySquircleBorder(
                                    cornerRadius: 3.5,
                                    exponent: PandlyExponent.squircle,
                                  ),
                                  shadows: [
                                    BoxShadow(
                                      color: Color(0x8800E676),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  'En línea',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: PandlyTypography.diatypeBase.copyWith(
                                    fontSize: 12,
                                    color: PandlyColors.textSecondary,
                                  ),
                                ),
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
            const SizedBox(width: 6),

            // 3 Glass Action Buttons (Right)
            Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GlassIconButton(
                  size: 34,
                  icon: Icons.search_rounded,
                  onTap: onSearchTap ?? () {},
                  tooltip: 'Buscar',
                  tiltAngle: -0.08,
                ),
                const SizedBox(width: 3),
                GlassIconButton(
                  size: 34,
                  icon: Icons.chat_bubble_outline_rounded,
                  onTap: onMessagesTap ?? () {},
                  tooltip: 'Mensajes',
                  tiltAngle: -0.03,
                ),
                const SizedBox(width: 3),
                GlassIconButton(
                  size: 34,
                  icon: Icons.people_outline_rounded,
                  onTap: onGroupsTap ?? () {},
                  tooltip: 'Grupos',
                  tiltAngle: 0.03,
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 6),

        // Sub Row: GIF Glass Badge Button with Photonic Sticker Form (Spanning 145dp to Search Button)
        Align(
          alignment: Alignment.centerRight,
          child: _GifPhotonicBadgeButton(
            onTap: onGifButtonTap ?? () {},
          ),
        ),
      ],
    );
  }
}

class _GifPhotonicBadgeButton extends StatefulWidget {
  const _GifPhotonicBadgeButton({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_GifPhotonicBadgeButton> createState() => _GifPhotonicBadgeButtonState();
}

class _GifPhotonicBadgeButtonState extends State<_GifPhotonicBadgeButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController.unbounded(
      vsync: this,
      value: 0.0,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _animateWithSpring(double targetValue, {double velocity = 0.0}) {
    final simulation = SpringSimulation(
      PandlyMotion.jellySpring,
      _controller.value,
      targetValue,
      velocity,
    );
    _controller.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final rawBloom = _controller.value;
        final bloom = rawBloom.clamp(0.0, 1.0);
        return GestureDetector(
          onTapDown: (_) {
            setState(() => _isPressed = true);
            _animateWithSpring(1.0, velocity: 1.8);
          },
          onTapUp: (_) {
            setState(() => _isPressed = false);
            _animateWithSpring(1.0, velocity: 2.0);
            Future.delayed(const Duration(milliseconds: 130), () {
              if (mounted && !_isPressed) _animateWithSpring(0.0, velocity: -1.4);
            });
          },
          onTapCancel: () {
            setState(() => _isPressed = false);
            _animateWithSpring(0.0, velocity: -1.0);
          },
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onTap();
          },
          child: Transform.scale(
            scale: (1.0 - (0.05 * rawBloom)).clamp(0.90, 1.05),
            child: Container(
              width: 145,
              height: 34,
              decoration: ShapeDecoration(
                color: PandlyColors.slateGlass.withAlpha(200),
                shape: PandlySquircleBorder(
                  cornerRadius: 17,
                  exponent: PandlyExponent.button,
                  side: BorderSide(
                    color: Colors.white.withAlpha((30 + (25 * bloom)).toInt()),
                    width: 0.8,
                  ),
                ),
                shadows: [
                  BoxShadow(
                    color: const Color(0xFFFF453A).withAlpha((30 + (30 * bloom)).toInt()),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: ShapeDecoration(
                  color: Color.lerp(
                    Colors.white.withAlpha(25),
                    Colors.white.withAlpha(50),
                    bloom,
                  ),
                  shape: const PandlySquircleBorder(
                    cornerRadius: 17,
                    exponent: PandlyExponent.button,
                  ),
                ),
                child: const FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.gif_box_rounded,
                        color: Color(0xFFFF453A),
                        size: 16,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'GIF STICKERS ✨',
                        style: TextStyle(
                          color: PandlyColors.snowWhite,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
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
