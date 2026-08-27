import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/theme/pandly_typography.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../localization/rolu_localization.dart';
import '../../../../shared/widgets/asset_image_safe.dart';
import '../../../../shared/widgets/overlay_coordinator.dart';

/// Control Center Style Transparent Overlay (Triggered by Profile Tap or '+' Attachment Button)
/// Renders an iOS/Post-Frontier inspired Control Center Bento Grid overlay with backdrop blur,
/// connectivity tiles, media controls, sliders, and interactive action buttons.
class AttachmentControlCenterOverlay extends StatefulWidget {
  const AttachmentControlCenterOverlay({
    required this.onClose,
    this.userName = '✶✶ 𝙼𝚒𝚜𝚜 𝙷𝚎𝚎𝚍 ✶✶',
    this.profileImagePath = 'assets/images/MISS_HEED.jpg',
    this.onSettingsTap,
    super.key,
  });

  final VoidCallback onClose;
  final String userName;
  final String profileImagePath;
  final VoidCallback? onSettingsTap;

  @override
  State<AttachmentControlCenterOverlay> createState() =>
      _AttachmentControlCenterOverlayState();
}

class _AttachmentControlCenterOverlayState
    extends State<AttachmentControlCenterOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  // Swipe-down-to-dismiss drag translation state
  double _dragOffsetY = 0.0;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );

    _fadeAnim = CurvedAnimation(
      parent: _animController,
      curve: const Cubic(0.16, 1.0, 0.3, 1.0), // Apple iOS Control Center Fluid Spring Curve
      reverseCurve: Curves.easeInCubic,
    );

    _scaleAnim = Tween<double>(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Cubic(0.175, 0.885, 0.32, 1.12), // Fluid Overshoot Spring Physics
        reverseCurve: Curves.easeInBack,
      ),
    );

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _dismiss({double velocity = 0.0}) {
    HapticFeedback.lightImpact();
    final reverseDuration = velocity > 400
        ? const Duration(milliseconds: 160)
        : const Duration(milliseconds: 240);
    _animController.animateTo(0.0, duration: reverseDuration, curve: Curves.easeInCubic).then((_) {
      if (mounted) {
        widget.onClose();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return AnimatedBuilder(
      animation: _animController,
      builder: (context, child) {
        final progress = _animController.value;
        final slideTranslateY = (1.0 - progress) * 24.0;

        return FadeTransition(
          opacity: _fadeAnim,
          child: Transform.scale(
            scale: _scaleAnim.value,
            alignment: const Alignment(-0.75, -0.85), // Originating directly from Profile Avatar
            child: LiquidGlassView(
              // Single-pass fast GPU glass backdrop to eliminate double-blur overhead
              backgroundWidget: GestureDetector(
                onTap: () => _dismiss(),
                child: Container(
                  color: Colors.black.withAlpha((140 * progress).toInt()),
                ),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // 1. Transparent Backdrop Barrier
                  GestureDetector(
                    onTap: () => _dismiss(),
                    child: Container(
                      color: Colors.transparent,
                    ),
                  ),

                  // 2. Control Center Content with Apple-grade Fluid Swipe Dismissal
                  GestureDetector(
                    onVerticalDragUpdate: (details) {
                      if (details.delta.dy > 0 || _dragOffsetY > 0) {
                        setState(() {
                          _dragOffsetY =
                              (_dragOffsetY + details.delta.dy).clamp(0.0, 300.0);
                        });
                      }
                    },
                    onVerticalDragEnd: (details) {
                      final vY = details.primaryVelocity ?? 0.0;
                      if (_dragOffsetY > 80 || vY > 300) {
                        _dismiss(velocity: vY);
                      } else {
                        setState(() {
                          _dragOffsetY = 0.0;
                        });
                      }
                    },
                    child: Transform.translate(
                      offset: Offset(0, _dragOffsetY + slideTranslateY),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              const SizedBox(height: 8),

                              // Header Bar with Animated Rotating (+) -> (×) Close Button
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  AnimatedRotation(
                                    turns: _animController.value * 0.125, // Rotates + 45° into ×
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeOutBack,
                                    child: IconButton(
                                      onPressed: _dismiss,
                                      tooltip: 'Cerrar panel de control',
                                      icon: const Icon(
                                        Icons.add_rounded,
                                        color: Colors.white,
                                        size: 28,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 12),

                              // Scrollable Bento Control Grid
                              Expanded(
                                child: SingleChildScrollView(
                                  physics: const BouncingScrollPhysics(),
                                  child: Column(
                                    children: [
                                      Column(
                                        children: [
                                          // Row 1: Diamonds, Coins & Upgrades Asset Bento Modules
                                          const Row(
                                            children: [
                                              Expanded(
                                                child: _DiamondBentoTile(targetCount: 12),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                child: _CoinsBentoTile(targetCount: 1500),
                                              ),
                                              SizedBox(width: 10),
                                              Expanded(
                                                child: _UpgradesBentoTile(targetCount: 42),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 14),

                                          // Row 2: User Profile/Settings (Left) & Media Player (Right)
                                          Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: _ProfileAndSettingsBentoColumn(
                                                  userName: widget.userName,
                                                  profileImagePath: widget.profileImagePath,
                                                  onSettingsTap: widget.onSettingsTap,
                                                  onDismissOverlay: _dismiss,
                                                ),
                                              ),
                                              const SizedBox(width: 14),
                                              const Expanded(
                                                child: _MediaPlayerBentoTile(),
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 14),

                                          // Row 3: Bamboo Storage Progress Bar
                                          const _BambooStorageGlassTile(
                                            usedGb: 250,
                                            totalGb: 1000,
                                            tierName: 'FREE TIER',
                                          ),
                                        ],
                                      ),

                                      SizedBox(height: bottomPadding + 20),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Helper to build authentic Apple-style LiquidGlassLens styling with ROLU Superellipse Geometry
LiquidGlassStyle _bentoGlassStyle({
  double cornerRadius = 42,
  Color? tintColor,
  double distortion = 0.14,
}) {
  return LiquidGlassStyle(
    shape: LiquidGlassShape.continuousRoundedRectangle(
      cornerRadius: cornerRadius,
      borderWidth: 1.0,
      lightIntensity: 1.2,
      lightDirection: 80,
      borderType: const OpticalBorder(
        borderSaturation: 0.8,
        ambientIntensity: 4.0,
        borderSolidity: 0.4,
      ),
    ),
    refraction: LiquidGlassRefraction(
      magnification: 1.0,
      distortion: distortion,
      distortionWidth: 36,
      chromaticAberration: 0.001,
    ),
    appearance: LiquidGlassAppearance(
      saturation: 1.25,
      color: tintColor ?? Colors.white.withAlpha(45),
    ),
  );
}

/// 2x2 Bento Tile for Diamonds (Lottie Diamond.json + Touch Reactive + TickerProviderStateMixin Fix)
class _DiamondBentoTile extends StatefulWidget {
  const _DiamondBentoTile({
    this.targetCount = 12,
  });

  final int targetCount;

  @override
  State<_DiamondBentoTile> createState() => _DiamondBentoTileState();
}

class _DiamondBentoTileState extends State<_DiamondBentoTile>
    with TickerProviderStateMixin { // Fixed: Changed from SingleTickerProviderStateMixin
  late AnimationController _lottieController;
  late AnimationController _bounceController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  void _onTap() {
    HapticFeedback.mediumImpact();
    _bounceController.forward().then((_) => _bounceController.reverse());
    _lottieController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    const diamondAccent = Color(0xFF00F2FE);

    return Semantics(
      button: true,
      label: '${widget.targetCount} Diamantes acumulados',
      child: GestureDetector(
        onTap: _onTap,
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnim.value,
              child: LiquidGlassLens(
                style: _bentoGlassStyle(
                  cornerRadius: 38,
                  tintColor: diamondAccent.withAlpha(35),
                ),
                child: Container(
                  height: 145,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 58,
                        height: 58,
                        child: Lottie.asset(
                          'assets/Animations/Diamond.json',
                          controller: _lottieController,
                          onLoaded: (composition) {
                            _lottieController.duration = composition.duration;
                          },
                          animate: false,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                            begin: 0, end: widget.targetCount.toDouble()),
                        duration: const Duration(milliseconds: 1400),
                        curve: Curves.easeOutCubic,
                        builder: (context, val, child) {
                          return Text(
                            '${val.toInt()}',
                            style: PandlyTypography.sectionTitle.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              shadows: const [
                                Shadow(
                                  color: diamondAccent,
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// 2x2 Bento Tile for Coins (Lottie COINS.json + Touch Reactive + TickerProviderStateMixin Fix)
class _CoinsBentoTile extends StatefulWidget {
  const _CoinsBentoTile({
    this.targetCount = 1500,
  });

  final int targetCount;

  @override
  State<_CoinsBentoTile> createState() => _CoinsBentoTileState();
}

class _CoinsBentoTileState extends State<_CoinsBentoTile>
    with TickerProviderStateMixin { // Fixed: Changed from SingleTickerProviderStateMixin
  late AnimationController _lottieController;
  late AnimationController _bounceController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  void _onTap() {
    HapticFeedback.mediumImpact();
    _bounceController.forward().then((_) => _bounceController.reverse());
    _lottieController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    const coinsAccent = Color(0xFFFFD700);

    return Semantics(
      button: true,
      label: '${widget.targetCount} Monedas de oro acumuladas',
      child: GestureDetector(
        onTap: _onTap,
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnim.value,
              child: LiquidGlassLens(
                style: _bentoGlassStyle(
                  cornerRadius: 38,
                  tintColor: coinsAccent.withAlpha(35),
                ),
                child: Container(
                  height: 145,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 58,
                        height: 58,
                        child: Lottie.asset(
                          'assets/Animations/COINS.json',
                          controller: _lottieController,
                          onLoaded: (composition) {
                            _lottieController.duration = composition.duration;
                          },
                          animate: false,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                            begin: 0, end: widget.targetCount.toDouble()),
                        duration: const Duration(milliseconds: 1600),
                        curve: Curves.easeOutCubic,
                        builder: (context, val, child) {
                          return Text(
                            '${val.toInt()}',
                            style: PandlyTypography.sectionTitle.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              shadows: const [
                                Shadow(
                                  color: coinsAccent,
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// 2x2 Bento Tile for Upgrades (Lottie UPGRADE.json + Touch Reactive + TickerProviderStateMixin Fix)
class _UpgradesBentoTile extends StatefulWidget {
  const _UpgradesBentoTile({
    this.targetCount = 42,
  });

  final int targetCount;

  @override
  State<_UpgradesBentoTile> createState() => _UpgradesBentoTileState();
}

class _UpgradesBentoTileState extends State<_UpgradesBentoTile>
    with TickerProviderStateMixin { // Fixed: Changed from SingleTickerProviderStateMixin
  late AnimationController _lottieController;
  late AnimationController _bounceController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  void _onTap() {
    HapticFeedback.mediumImpact();
    _bounceController.forward().then((_) => _bounceController.reverse());
    _lottieController.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    const upgradeAccent = Color(0xFFAF52DE);

    return Semantics(
      button: true,
      label: '${widget.targetCount} Nivel de Upgrades',
      child: GestureDetector(
        onTap: _onTap,
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnim.value,
              child: LiquidGlassLens(
                style: _bentoGlassStyle(
                  cornerRadius: 38,
                  tintColor: upgradeAccent.withAlpha(35),
                  distortion: 0.14,
                ),
                child: Container(
                  height: 145,
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 58,
                        height: 58,
                        child: Lottie.asset(
                          'assets/Animations/UPGRADE.json',
                          controller: _lottieController,
                          onLoaded: (composition) {
                            _lottieController.duration = composition.duration;
                          },
                          animate: false,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                            begin: 0, end: widget.targetCount.toDouble()),
                        duration: const Duration(milliseconds: 1400),
                        curve: Curves.easeOutCubic,
                        builder: (context, val, child) {
                          return Text(
                            '${val.toInt()}',
                            style: PandlyTypography.sectionTitle.copyWith(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              shadows: const [
                                Shadow(
                                  color: upgradeAccent,
                                  blurRadius: 12,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// NOTE: Mockup audio player demonstration with safety lifecycle cleanup.
/// 2x2 Media Player Bento Tile with real audio playback, dynamic cover color adaptation & superellipse artwork
class _MediaPlayerBentoTile extends StatefulWidget {
  const _MediaPlayerBentoTile();

  final String songTitle = 'Poker Face';
  final String artistName = 'Lady Gaga';
  final String coverAsset = 'assets/images/Miss_Heed_Rule.png';
  final String audioAsset = 'Audios/Lady Gaga - Poker Face (1).mp3';

  @override
  State<_MediaPlayerBentoTile> createState() => _MediaPlayerBentoTileState();
}

class _MediaPlayerBentoTileState extends State<_MediaPlayerBentoTile>
    with SingleTickerProviderStateMixin {
  late AudioPlayer _audioPlayer;
  late AnimationController _bounceController;
  late Animation<double> _scaleAnim;

  bool _isPlaying = false;
  Duration _duration = const Duration(seconds: 237); // Poker Face ~3:57
  Duration _position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeOutCubic),
    );

    _initAudio();
  }

  void _initAudio() {
    _audioPlayer.onPositionChanged.listen((p) {
      if (mounted) setState(() => _position = p);
    });
    _audioPlayer.onDurationChanged.listen((d) {
      if (mounted) setState(() => _duration = d);
    });
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() => _isPlaying = state == PlayerState.playing);
      }
    });
  }

  @override
  void dispose() {
    // Guaranteed Audio Memory Leak Prevention: Stop and release player hardware resources
    try {
      _audioPlayer.stop();
      _audioPlayer.dispose();
    } catch (_) {}
    _bounceController.dispose();
    super.dispose();
  }

  Future<void> _togglePlayPause() async {
    await HapticFeedback.mediumImpact();
    await _bounceController.forward();
    await _bounceController.reverse();
    if (_isPlaying) {
      try {
        await _audioPlayer.pause();
      } catch (_) {}
      if (mounted) setState(() => _isPlaying = false);
    } else {
      try {
        await _audioPlayer.play(AssetSource(widget.audioAsset));
      } catch (_) {
        // Fallback for widget testing
      }
      if (mounted) setState(() => _isPlaying = true);
    }
  }

  Future<void> _seekRelative(int seconds) async {
    await HapticFeedback.lightImpact();
    var target = _position + Duration(seconds: seconds);
    if (target < Duration.zero) target = Duration.zero;
    if (target > _duration) target = _duration;
    try {
      await _audioPlayer.seek(target);
    } catch (_) {}
    if (mounted) setState(() => _position = target);
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final progress = _duration.inMilliseconds > 0
        ? (_position.inMilliseconds / _duration.inMilliseconds).clamp(0.0, 1.0)
        : 0.0;

    const accentColor = Color(0xFFFF2D55);

    return Semantics(
      button: true,
      label: 'Reproductor de música: ${widget.songTitle} de ${widget.artistName}',
      child: AnimatedBuilder(
        animation: _scaleAnim,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnim.value,
            child: LiquidGlassLens(
              style: _bentoGlassStyle(
                cornerRadius: 38,
                tintColor: accentColor.withAlpha(40),
                distortion: 0.15,
              ),
              child: Container(
                height: 145,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Top Header: Superellipse Artwork (Left) & Title/Artist & AirPlay (Right)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            // Small Superellipse Cover Image
                            GestureDetector(
                              onTap: _togglePlayPause,
                              child: Container(
                                width: 36,
                                height: 36,
                                decoration: ShapeDecoration(
                                  shape: const PandlySquircleBorder(
                                    cornerRadius: 12,
                                    exponent: PandlyExponent.card,
                                  ),
                                  shadows: [
                                    BoxShadow(
                                      color: accentColor.withAlpha(_isPlaying ? 140 : 60),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: ClipPath(
                                  clipper: const PandlySquircleClipper(
                                    cornerRadius: 12,
                                    exponent: PandlyExponent.card,
                                  ),
                                  child: AssetImageSafe(
                                    assetPath: widget.coverAsset,
                                    fit: BoxFit.cover,
                                    // 36dp tile, BoxFit.cover square master,
                                    // press spring only shrinks (1.0→0.94):
                                    // width axis governs; no enlargement.
                                    maxDecodeLogicalWidth: 36,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 7),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 72,
                                  child: Text(
                                    widget.songTitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: PandlyTypography.sectionTitle.copyWith(
                                      color: Colors.white,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 72,
                                  child: Text(
                                    widget.artistName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: PandlyTypography.userName.copyWith(
                                      color: accentColor.withAlpha(230),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // AirPlay Icon
                        Icon(
                          Icons.airplay_rounded,
                          color: _isPlaying
                              ? accentColor
                              : Colors.white.withAlpha(160),
                          size: 18,
                        ),
                      ],
                    ),

                    // Interactive Progress Slider
                    Column(
                      children: [
                        SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 3.0,
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 4.5,
                            ),
                            overlayShape: const RoundSliderOverlayShape(
                              overlayRadius: 8.0,
                            ),
                            activeTrackColor: accentColor,
                            inactiveTrackColor: Colors.white.withAlpha(40),
                            thumbColor: Colors.white,
                          ),
                          child: Slider(
                            value: progress,
                            onChanged: (newVal) {
                              final seekMs =
                                  (newVal * _duration.inMilliseconds).toInt();
                              _audioPlayer
                                  .seek(Duration(milliseconds: seekMs));
                              setState(() {
                                _position = Duration(milliseconds: seekMs);
                              });
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _formatDuration(_position),
                                style: TextStyle(
                                  color: Colors.white.withAlpha(150),
                                  fontSize: 8,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                _formatDuration(_duration),
                                style: TextStyle(
                                  color: Colors.white.withAlpha(150),
                                  fontSize: 8,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    // Bottom Row: Playback Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () => _seekRelative(-10),
                          child: const Icon(
                            Icons.fast_rewind_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),

                        // Play / Pause Button with ROLU Superellipse Geometry
                        GestureDetector(
                          onTap: _togglePlayPause,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: ShapeDecoration(
                              color: accentColor.withAlpha(220),
                              shape: const PandlySquircleBorder(
                                cornerRadius: 14,
                                exponent: PandlyExponent.button,
                              ),
                              shadows: [
                                BoxShadow(
                                  color: accentColor.withAlpha(140),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: Icon(
                              _isPlaying
                                  ? Icons.pause_rounded
                                  : Icons.play_arrow_rounded,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),

                        GestureDetector(
                          onTap: () => _seekRelative(10),
                          child: const Icon(
                            Icons.fast_forward_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Transparent Liquid Glass User Profile & Settings Module (Next to Media Player)
class _ProfileAndSettingsBentoColumn extends StatefulWidget {
  const _ProfileAndSettingsBentoColumn({
    required this.userName,
    required this.profileImagePath,
    this.onSettingsTap,
    this.onDismissOverlay,
  });

  final String userName;
  final String profileImagePath;
  final VoidCallback? onSettingsTap;
  final VoidCallback? onDismissOverlay;

  @override
  State<_ProfileAndSettingsBentoColumn> createState() =>
      _ProfileAndSettingsBentoColumnState();
}

class _ProfileAndSettingsBentoColumnState
    extends State<_ProfileAndSettingsBentoColumn>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 140),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.94).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  Future<void> _onSettingsTap() async {
    await HapticFeedback.lightImpact();
    await _bounceController.forward();
    await _bounceController.reverse();
    if (widget.onSettingsTap != null) {
      widget.onSettingsTap!();
    } else if (widget.onDismissOverlay != null) {
      widget.onDismissOverlay!();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final transparentProfileStyle = _bentoGlassStyle(
      cornerRadius: 41,
      tintColor: Colors.transparent,
      distortion: 0.14,
    );

    final transparentButtonStyle = _bentoGlassStyle(
      cornerRadius: 24,
      tintColor: Colors.transparent,
      distortion: 0.12,
    );

    return Semantics(
      button: true,
      label: 'Perfil de usuario y menú de Ajustes',
      child: SizedBox(
        height: 145,
        child: Column(
          children: [
            // Upper Item: Profile Photo with ROLU Superellipse Geometry & Hero Spatial Continuity
            Expanded(
              child: Center(
                child: Hero(
                  tag: OverlayCoordinator.profileAvatarHeroOverlayTag,
                  child: SizedBox(
                    width: 82,
                    height: 82,
                    child: LiquidGlassLens(
                      style: transparentProfileStyle,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: ShapeDecoration(
                          shape: PandlySquircleBorder(
                            cornerRadius: 41,
                            exponent: PandlyExponent.squircle,
                            side: BorderSide(
                              color: Colors.white.withAlpha(70),
                              width: 1.2,
                            ),
                          ),
                        ),
                        child: ClipPath(
                          clipper: const PandlySquircleClipper(
                            cornerRadius: 41,
                            exponent: PandlyExponent.squircle,
                          ),
                          child: AssetImageSafe(
                            assetPath: widget.profileImagePath,
                            fit: BoxFit.cover,
                            // 82dp overlay avatar; Hero flight maxes here
                            // (header twin is 42dp). Square master/box.
                            maxDecodeLogicalWidth: 82,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Lower Item: Transparent Liquid Glass Settings Button
            GestureDetector(
              onTap: _onSettingsTap,
              child: AnimatedBuilder(
                animation: _scaleAnim,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnim.value,
                    child: LiquidGlassLens(
                      style: transparentButtonStyle,
                      child: Container(
                        height: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.settings_rounded,
                              color: Colors.white,
                              size: 19,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              l10n.switchLanguage,
                              style: PandlyTypography.sectionTitle.copyWith(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bamboo-shaped Storage Progress Bento Tile with Light Green Liquid Glass lateral glow,
/// protruding top-left Liquid Glass Leaf, 250 GB / 1 TB counter, and FREE TIER badge.
class _BambooStorageGlassTile extends StatefulWidget {
  const _BambooStorageGlassTile({
    this.usedGb = 250,
    this.totalGb = 1000,
    this.tierName = 'FREE TIER',
  });

  final int usedGb;
  final int totalGb;
  final String tierName;

  @override
  State<_BambooStorageGlassTile> createState() => _BambooStorageGlassTileState();
}

class _BambooStorageGlassTileState extends State<_BambooStorageGlassTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _bounceController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 1.0,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  void _onTap() {
    HapticFeedback.lightImpact();
    _bounceController.forward().then((_) => _bounceController.reverse());
  }

  @override
  Widget build(BuildContext context) {
    const lightBambooGreen = Color(0xFF30D158);
    const bambooLeafGreen = Color(0xFF34C759);
    final progressFraction = (widget.usedGb / widget.totalGb).clamp(0.0, 1.0);

    return Semantics(
      button: true,
      label: 'Almacenamiento: ${widget.usedGb} GB de ${widget.totalGb} GB usados',
      child: GestureDetector(
        onTap: _onTap,
        child: AnimatedBuilder(
          animation: _scaleAnim,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnim.value,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  LiquidGlassLens(
                    style: _bentoGlassStyle(
                      cornerRadius: 32,
                      tintColor: lightBambooGreen.withAlpha(20),
                      distortion: 0.14,
                    ),
                    child: Container(
                      height: 140,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.cloud_queue_rounded,
                                    color: lightBambooGreen,
                                    size: 19,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Almacenamiento',
                                    style: PandlyTypography.sectionTitle.copyWith(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),

                              // FREE TIER Badge with ROLU Superellipse Border
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: ShapeDecoration(
                                  color: lightBambooGreen.withAlpha(25),
                                  shape: PandlySquircleBorder(
                                    cornerRadius: 8,
                                    exponent: PandlyExponent.button,
                                    side: BorderSide(
                                      color: lightBambooGreen.withAlpha(100),
                                      width: 0.9,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  widget.tierName,
                                  style: PandlyTypography.counterText.copyWith(
                                    color: lightBambooGreen,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                height: 26,
                                child: CustomPaint(
                                  painter: _BambooStalkProgressPainter(
                                    progress: progressFraction,
                                    accentColor: lightBambooGreen,
                                  ),
                                  child: Container(),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '${widget.usedGb} GB ',
                                          style: PandlyTypography.sectionTitle.copyWith(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        TextSpan(
                                          text: '/ 1 TB',
                                          style: PandlyTypography.userName.copyWith(
                                            color: Colors.white.withAlpha(160),
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '${(progressFraction * 100).toInt()}% Usado',
                                    style: const TextStyle(
                                      color: lightBambooGreen,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Top-Left Protruding Liquid Glass Bamboo Leaf
                  Positioned(
                    top: -10,
                    left: 14,
                    child: IgnorePointer(
                      child: SizedBox(
                        width: 48,
                        height: 32,
                        child: LiquidGlassLens(
                          style: const LiquidGlassStyle(
                            shape: LiquidGlassShape.continuousRoundedRectangle(
                              cornerRadius: 16,
                              borderWidth: 1.0,
                              lightIntensity: 1.4,
                              lightDirection: 60,
                              borderType: OpticalBorder(
                                borderSaturation: 1.1,
                                ambientIntensity: 2.0,
                                borderSolidity: 0.2,
                              ),
                            ),
                            appearance: LiquidGlassAppearance(
                              color: Color(0x3D34C759),
                              saturation: 1.2,
                            ),
                            refraction: LiquidGlassRefraction(
                              distortion: 0.16,
                              distortionWidth: 20,
                            ),
                          ),
                          child: CustomPaint(
                            painter: _BambooLeafShapePainter(
                              color: bambooLeafGreen,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Custom Painter for drawing a segmented bamboo stalk storage progress channel with continuous squircle curve
class _BambooStalkProgressPainter extends CustomPainter {
  _BambooStalkProgressPainter({
    required this.progress,
    required this.accentColor,
  });

  final double progress;
  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      const Radius.circular(13),
    );

    final bgPaint = Paint()
      ..color = Colors.white.withAlpha(18)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(rrect, bgPaint);

    final borderPaint = Paint()
      ..color = accentColor.withAlpha(80)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawRRect(rrect, borderPaint);

    final fillWidth = size.width * progress;
    if (fillWidth > 0) {
      canvas.save();
      canvas.clipRRect(rrect);

      final fillRect = Rect.fromLTWH(0, 0, fillWidth, size.height);
      final fillGradient = LinearGradient(
        colors: [
          accentColor.withAlpha(220),
          const Color(0xFFA3E635).withAlpha(200),
        ],
      );
      final fillPaint = Paint()..shader = fillGradient.createShader(fillRect);
      canvas.drawRect(fillRect, fillPaint);

      final fiberPaint = Paint()
        ..color = Colors.white.withAlpha(45)
        ..strokeWidth = 1.0;
      for (double x = 8; x < fillWidth; x += 14) {
        canvas.drawLine(Offset(x, 4), Offset(x + 2, size.height - 4), fiberPaint);
      }

      canvas.restore();
    }

    final jointPaint = Paint()
      ..color = Colors.white.withAlpha(90)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    final jointHighlight = Paint()
      ..color = accentColor.withAlpha(180)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const segmentCount = 4;
    final segmentWidth = size.width / segmentCount;

    for (int i = 1; i < segmentCount; i++) {
      final x = segmentWidth * i;
      final path = Path()
        ..moveTo(x, 2)
        ..quadraticBezierTo(x + 2, size.height / 2, x, size.height - 2);
      canvas.drawPath(path, jointPaint);
      canvas.drawPath(path, jointHighlight);
    }
  }

  @override
  bool shouldRepaint(covariant _BambooStalkProgressPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.accentColor != accentColor;
  }
}

/// Custom Painter for rendering a sculpted bamboo leaf inside the protruding Liquid Glass lens
class _BambooLeafShapePainter extends CustomPainter {
  _BambooLeafShapePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final leafPath = Path();
    leafPath.moveTo(4, size.height * 0.7);
    leafPath.quadraticBezierTo(
        size.width * 0.4, 2, size.width - 4, size.height * 0.3);
    leafPath.quadraticBezierTo(
        size.width * 0.5, size.height - 2, 4, size.height * 0.7);
    leafPath.close();

    final leafPaint = Paint()
      ..color = color.withAlpha(120)
      ..style = PaintingStyle.fill;
    canvas.drawPath(leafPath, leafPaint);

    final veinPaint = Paint()
      ..color = Colors.white.withAlpha(150)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(6, size.height * 0.65),
      Offset(size.width - 8, size.height * 0.35),
      veinPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BambooLeafShapePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
