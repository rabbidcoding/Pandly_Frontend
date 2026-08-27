import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/space_rive_hero.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../../../core/theme/pandly_spacing.dart';
import '../../../../core/theme/pandly_typography.dart';
import '../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../shared/widgets/premium_glass_surface.dart';
import '../../../adaptive_dock/application/adaptive_dock_controller.dart';
import '../../../adaptive_dock/domain/adaptive_dock_destination.dart';
import '../../../adaptive_dock/domain/adaptive_dock_mode.dart';
import '../../../adaptive_dock/presentation/widgets/attachment_control_center_overlay.dart';
import '../../../adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart';
import '../../../../shared/widgets/asset_image_safe.dart';
import '../../../../shared/widgets/overlay_coordinator.dart';

import '../widgets/banner_carousel.dart';
import '../widgets/feed_category_chips.dart';
import '../widgets/pandly_feed_tabs.dart';
import '../widgets/pandly_surprise_cards_deck.dart';
import '../widgets/post/post_card.dart';
import '../widgets/post/post_models.dart';
import '../widgets/popular_circles_section.dart';
import '../widgets/popular_posts_section.dart';
import '../widgets/profile_status_header.dart';
import '../../../../features/chat/presentation/chat_screen.dart';
import '../../../../features/explore/presentation/explore_screen.dart';
import '../../../../features/profile/presentation/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final AdaptiveDockController _dockController;
  bool _isSearchVisible = false;
  bool _hasTriggeredSearchHaptic = false;
  bool _isAttachmentOverlayVisible = false;
  final ValueNotifier<double> _pullDistance = ValueNotifier<double>(0.0);
  int _lastHapticStep = 0;
  double _lastScrollVelocity = 0.0;

  /// Canonical primary destination registry — SINGLE SOURCE OF NAVIGATION
  /// TRUTH (ΩUX-F1). Index order is authoritative for: the dock row, the
  /// ActiveDestinationLens slots, the IndexedStack body order and semantics.
  /// Slot 2 is the composer morph, not a body; its IndexedStack slot stays
  /// an empty placeholder so body index == dock index with zero mapping.
  ///
  /// Icon contract: activeIcon must be the filled/selected variant of the
  /// SAME symbol as inactiveIcon — never an unrelated glyph.
  static const List<AdaptiveDockDestination> _dockDestinations = [
    AdaptiveDockDestination(
      id: 'home',
      label: 'Inicio',
      activeIcon: Icons.home_rounded,
      inactiveIcon: Icons.home_outlined,
    ),
    AdaptiveDockDestination(
      id: 'circles',
      label: 'Círculos',
      activeIcon: Icons.bubble_chart_rounded,
      inactiveIcon: Icons.bubble_chart_outlined,
    ),
    AdaptiveDockDestination(
      id: 'create',
      label: 'Crear',
      activeIcon: Icons.add_rounded,
      inactiveIcon: Icons.add_rounded,
    ),
    AdaptiveDockDestination(
      id: 'chats',
      label: 'Chats',
      activeIcon: Icons.chat_bubble_rounded,
      inactiveIcon: Icons.chat_bubble_outline_rounded,
    ),
    AdaptiveDockDestination(
      id: 'profile',
      label: 'Perfil',
      activeIcon: Icons.person_rounded,
      inactiveIcon: Icons.person_outline_rounded,
    ),
  ];

  /// Demo conversation seeded into the reachable ChatScreen until a real
  /// message repository exists (ΩUX Phase 1.8 seam).
  static const List<String> _demoChatMessages = [
    'Welcome to Pandly roleplay channel!',
    'The adventure begins in Starlight Valley.',
  ];

  @override
  void initState() {
    super.initState();
    _dockController = AdaptiveDockController();

    // Pre-warm image cache with the EXACT bounded providers the display
    // widgets resolve (AssetImageSafe.boundedProvider), so warm-up entries
    // and runtime decodes share one cache key. All bounds mirror the
    // per-site maxDecodeLogicalWidth values; masters never decode larger
    // than their largest legitimate presentation (allowUpscaling: false).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final dpr = MediaQuery.devicePixelRatioOf(context);
      const warmup = <(String, double)>[
        // Above-fold first paint
        ('assets/images/MISS_HEED.jpg', 42), // header avatar
        // First-scroll sections
        ('assets/images/Hazbin_Helluva_Multiverse_Roleplay.webp', 497),
        ('assets/images/PAU TECATE.jpg', 497),
        ('assets/images/Fnaf_Multiverse.jpg', 220),
        ('assets/images/Harry Potter.jpg', 220),
        ('assets/images/Sonic_Roleplay_New Worlds.webp', 220),
        ('assets/images/Arte_Amino.png', 220),
        ('assets/images/Banda_de_Don_Comedia.jpg', 220),
        ('assets/images/Chainsawman.jpg', 220),
        ('assets/images/GLAA_AMINO.jpg', 220),
        ('assets/images/FnafHS_Amino.jpg', 220),
        // Banner carousel (below fold)
        ('assets/images/BANNER_1.png', 420),
        ('assets/images/BANNER_2.png', 420),
        ('assets/images/BANNER_3.jpeg', 420),
        ('assets/images/BANNER_4.jpg', 420),
        // Stacked avatars (20dp) shared across circles
        ('assets/images/MISS_HEED.jpg', 20),
        ('assets/images/Panda_Head.png', 20),
        ('assets/images/PAU TECATE.jpg', 20),
      ];
      for (final (path, logicalWidth) in warmup) {
        precacheImage(
          AssetImageSafe.boundedProvider(
            path,
            logicalWidth: logicalWidth,
            devicePixelRatio: dpr,
          ),
          context,
        );
      }
    });
  }

  @override
  void dispose() {
    _pullDistance.dispose();
    _dockController.dispose();
    super.dispose();
  }

  void _toggleSearch([bool? show]) {
    final nextState = show ?? !_isSearchVisible;
    if (nextState != _isSearchVisible) {
      if (nextState) {
        OverlayCoordinator.unfocusBeforeSheet();
      }
      setState(() {
        _isSearchVisible = nextState;
      });
      if (nextState) {
        HapticFeedback.mediumImpact();
      }
    }
  }

  /// Dismisses transient layers when the user changes primary destination,
  /// so overlays never leak across tabs (ΩUX Phase 1.1 reset rule).
  void _resetTransientLayers() {
    if (_isSearchVisible) {
      setState(() {
        _isSearchVisible = false;
      });
    }
    FocusManager.instance.primaryFocus?.unfocus();
  }

  /// Back precedence (ΩUX-F1): pushed routes (emoji sheet) are handled by
  /// the Navigator before this scope. Inside the root route:
  /// attachment overlay → search overlay → composer (draft saved) → exit.
  void _handleRootPop(bool didPop, Object? result) {
    if (didPop) return;
    if (_isAttachmentOverlayVisible) {
      setState(() {
        _isAttachmentOverlayVisible = false;
      });
      return;
    }
    if (_isSearchVisible) {
      _toggleSearch(false);
      return;
    }
    if (_dockController.isComposerActive) {
      _dockController.closeComposer();
      return;
    }
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _handleRootPop,
      child: Scaffold(
        backgroundColor: PandlyColors.oledBase,
        body: LiquidGlassView(
          backgroundWidget: Stack(
            fit: StackFit.expand,
            children: [
              // Primary destinations — one authoritative selected index
              // drives both this body and the dock/lens (single source).
              // TickerMode mutes retained offscreen destinations so their
              // tickers cannot create hidden idle work while inactive.
              ValueListenableBuilder<int>(
                valueListenable: _dockController.selectedIndexListenable,
                builder: (context, selectedIndex, _) {
                  return IndexedStack(
                    index: selectedIndex,
                    children: [
                      TickerMode(
                        enabled: selectedIndex == 0,
                        child: KeyedSubtree(
                          key: const Key('pandly_tab_home'),
                          child: _homeTabBody(topPadding),
                        ),
                      ),
                      TickerMode(
                        enabled: selectedIndex == 1,
                        child: const ExploreScreen(
                          key: Key('pandly_tab_circles'),
                        ),
                      ),
                      // Slot 2 = dock composer morph; not a body.
                      const SizedBox.shrink(),
                      TickerMode(
                        enabled: selectedIndex == 3,
                        child: const ChatScreen(
                          key: Key('pandly_tab_chats'),
                          messages: _demoChatMessages,
                        ),
                      ),
                      TickerMode(
                        enabled: selectedIndex == 4,
                        child: const ProfileScreen(
                          key: Key('pandly_tab_profile'),
                        ),
                      ),
                    ],
                  );
                },
              ),

              // Spotlight Pull-To-Search Tension Indicator Pill
              ValueListenableBuilder<double>(
                valueListenable: _pullDistance,
                builder: (context, pullDistance, _) {
                  if (pullDistance <= 5.0 || _isSearchVisible) {
                    return const SizedBox.shrink();
                  }
                  return Positioned(
                    top: topPadding + 6,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Opacity(
                        opacity: (pullDistance / 38.0).clamp(0.0, 1.0),
                        child: Transform.scale(
                          scale: (0.7 + (pullDistance / 38.0) * 0.3)
                              .clamp(0.7, 1.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: ShapeDecoration(
                              color: Colors.black.withAlpha(180),
                              shape: PandlySquircleBorder(
                                cornerRadius: 14,
                                exponent: PandlyExponent.button,
                                side: BorderSide(
                                  color: const Color(0xFFFF453A)
                                      .withValues(alpha: 0.6),
                                  width: 1.0,
                                ),
                              ),
                              shadows: [
                                BoxShadow(
                                  color: const Color(0xFFFF453A)
                                      .withValues(alpha: 0.3),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.search_rounded,
                                  color: Color(0xFFFF453A),
                                  size: 14,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Buscar en Pandly...',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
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
              ),
            ],
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Pandly Adaptive Superellipse Dock (PASD)
              // Scoped rebuild: dock controller notifications (typing, focus, mode)
              // only rebuild the dock subtree, never the full HomeScreen.
              ListenableBuilder(
                listenable: _dockController,
                builder: (context, _) {
                  return PandlyAdaptiveDock(
                    mode: _dockController.mode,
                    currentIndex: _dockController.selectedIndex,
                    destinations: _dockDestinations,
                    textController: _dockController.textController,
                    focusNode: _dockController.focusNode,
                    sendState: _dockController.submissionState,
                    onAttachmentPressed: () {
                      OverlayCoordinator.unfocusBeforeSheet();
                      setState(() {
                        _isAttachmentOverlayVisible = true;
                      });
                    },
                    onDestinationSelected: (index) {
                      // Guillermo Rauch Optimistic Pre-rendering: Pre-load destination in background
                      _dockController.prefetchDestination(index);

                      if (index == 2) {
                        // Middle '+' button triggers composer morph mode or attachment overlay
                        if (_dockController.isComposerActive) {
                          OverlayCoordinator.unfocusBeforeSheet();
                          setState(() {
                            _isAttachmentOverlayVisible = true;
                          });
                        } else {
                          _dockController.openComposer();
                        }
                        return;
                      }
                      // Destination switch: composer closes with its draft
                      // saved (controller default), transient layers reset so
                      // search/keyboard never leak across tabs (ΩUX 1.1).
                      if (_dockController.isComposerActive) {
                        _dockController.closeComposer();
                      }
                      _resetTransientLayers();
                      _dockController.selectDestination(index);
                    },
                    onSend: (message) async {
                      _dockController
                          .setSubmissionState(ComposerSubmissionState.sending);
                      await Future<void>.delayed(
                          const Duration(milliseconds: 600));
                      _dockController
                          .setSubmissionState(ComposerSubmissionState.success);
                    },
                    onVoiceCancel: () {
                      _dockController.stopVoiceRecording();
                    },
                  );
                },
              ),

              // Search overlay — above dock per OverlayCoordinator z-order (ΩUX 1.3).
              if (_isSearchVisible) ...[
                Positioned.fill(
                  child: GestureDetector(
                    onTap: () => _toggleSearch(false),
                    child: Container(
                      color: Colors.black.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                Positioned(
                  top: topPadding + 10,
                  left: 16,
                  right: 16,
                  child: Material(
                    color: Colors.transparent,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOutBack,
                      child: PremiumGlassSurface(
                        level: GlassLevel.elevated,
                        borderRadius: 20.0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.search_rounded,
                              color: PandlyColors.snowWhite,
                              size: 22,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextField(
                                autofocus: true,
                                style: PandlyTypography.diatypeBase.copyWith(
                                  color: PandlyColors.snowWhite,
                                  fontSize: 15,
                                ),
                                decoration: InputDecoration(
                                  hintText:
                                      'Busca mundos, personas o historias...',
                                  hintStyle: PandlyTypography.searchHint,
                                  border: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () => _toggleSearch(false),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(30),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.close_rounded,
                                  color: PandlyColors.snowWhite,
                                  size: 18,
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

              // Attachment Control Center Transparent Overlay (Triggered by Profile Tap or '+' Attachment Button)
              if (_isAttachmentOverlayVisible)
                AttachmentControlCenterOverlay(
                  userName: '✶✶ 𝙼𝚒𝚜𝚜 𝙷𝚎𝚎𝚍 ✶✶',
                  profileImagePath: 'assets/images/MISS_HEED.jpg',
                  onClose: () {
                    setState(() {
                      _isAttachmentOverlayVisible = false;
                    });
                  },
                  onSettingsTap: () {
                    setState(() {
                      _isAttachmentOverlayVisible = false;
                    });
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Home feed tab body — the original ACTIVE_REACHABLE surface, extracted
  /// verbatim as IndexedStack child 0 (ΩUX Phase 1.1; visual baseline
  /// preserved per F1 §34).
  ///
  /// Gesture ownership (ΩUX 1.3 / UX-030): pull-to-search claims the
  /// overscroll lane ONLY when at scroll offset 0 and below the fling
  /// velocity threshold. High-velocity flings are reserved for future
  /// pull-to-refresh — see [OverlayCoordinator.kPullToSearchVelocityThreshold].
  Widget _homeTabBody(double topPadding) {
    return SafeArea(
      bottom: false,
      child: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          // Track fling velocity for gesture arbitration.
          if (scrollNotification is ScrollUpdateNotification) {
            final dragVelocity =
                scrollNotification.dragDetails?.primaryDelta ?? 0.0;
            // Approximate velocity from per-frame delta (scaled).
            _lastScrollVelocity = dragVelocity * 60.0;
          } else if (scrollNotification is ScrollEndNotification) {
            _lastScrollVelocity =
                scrollNotification.velocity.pixelsPerSecond.dy;
          } else if (scrollNotification is OverscrollNotification) {
            _lastScrollVelocity = scrollNotification.velocity.pixelsPerSecond.dy;
          }

          final px = scrollNotification.metrics.pixels;
          if (px < 0) {
            // 👆 Luke Wroblewski Logarithmic Rubber-Band Physics
            final overscroll = (-px);
            final logarithmicPull = 45.0 * math.log(1.0 + (overscroll * 0.035));
            final clampedPull = logarithmicPull.clamp(0.0, 80.0);

            // Progressive Haptic Feedback Pulses
            final step = (clampedPull / 15.0).floor();
            if (step > _lastHapticStep && step <= 3) {
              _lastHapticStep = step;
              HapticFeedback.selectionClick();
            }

            _pullDistance.value = clampedPull;
          } else if (_pullDistance.value != 0.0) {
            _pullDistance.value = 0.0;
            _lastHapticStep = 0;
          }

          // iOS Spotlight Style Pull-To-Search Trigger
          // Gated by OverlayCoordinator: only at top, below velocity threshold.
          final canClaimPull = OverlayCoordinator.shouldClaimPullToSearch(
            scrollNotification,
            _lastScrollVelocity,
          );
          if (px < -38 && !_isSearchVisible && canClaimPull) {
            if (!_hasTriggeredSearchHaptic) {
              _hasTriggeredSearchHaptic = true;
              _toggleSearch(true);
            }
          } else if (px >= 0) {
            _hasTriggeredSearchHaptic = false;
            _lastHapticStep = 0;
          }
          return false;
        },
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
              parent: AlwaysScrollableScrollPhysics()),
          padding: EdgeInsets.fromLTRB(
            PandlySpacing.pageHorizontalPadding,
            topPadding > 0 ? 8 : 16,
            PandlySpacing.pageHorizontalPadding,
            140, // Content padding so feed items scroll smoothly under the dock & lens
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Single Ultra-Clean Header Row (Profile Gerson + 4 Glass Action Buttons)
                  RepaintBoundary(
                    child: ProfileStatusHeader(
                      onSearchTap: () => _toggleSearch(true),
                      onProfileTap: () {
                        HapticFeedback.mediumImpact();
                        OverlayCoordinator.unfocusBeforeSheet();
                        setState(() {
                          _isAttachmentOverlayVisible = true;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: PandlySpacing.headerToHeroGap),

                  // Space Animation Rive
                  const SpaceRiveHero(),

                  // Pandly Surprise Cards Deck (Chat sorpresa, Voz sorpresa, Carta errante)
                  const RepaintBoundary(child: PandlySurpriseCardsDeck()),
                  const SizedBox(height: PandlySpacing.sectionGap),

                  // Popular Posts Section
                  const RepaintBoundary(child: PopularPostsSection()),
                  const SizedBox(height: PandlySpacing.sectionGap),

                  // Popular Circles Section
                  const RepaintBoundary(child: PopularCirclesSection()),
                  const SizedBox(height: PandlySpacing.sectionGap),

                  // Banner Carousel (Apple-style physics, peek layout)
                  const RepaintBoundary(child: PandlyBannerCarousel()),
                  const SizedBox(height: 14),

                  // Feed filter tabs (For You / Latest / ...) — spring underline
                  const RepaintBoundary(child: PandlyFeedTabs()),
                  const SizedBox(height: 12),

                  // Category chips (ALL / VIDEOS / POLL / AUDIOS)
                  const RepaintBoundary(child: FeedCategoryChips()),
                  const SizedBox(height: 20),

                  // Mockup feed — universal PostCards with smart
                  // format detection (grid / cover / vertical / text).
                  // TODO(BACKEND): replace with GET /feed paging.
                  for (final post in mockPosts) ...[
                    RepaintBoundary(child: PostCard(post: post)),
                    const SizedBox(height: 28),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
