import 'package:flutter/material.dart';

/// Single owner for z-order and focus discipline of all transient layers
/// over the dock (ΩUX 1.3 — Overlay & gesture coherence).
///
/// Layers from bottom to top (authoritative):
///  0. IndexedStack bodies (home / explore / chat / profile)
///  1. Pull-to-search tension pill (home-only, transient)
///  2. Dock + lens (always visible, unless composer owns it)
///  3. Search overlay (scrim + glass bar) — MUST render above dock
///  4. Attachment Control Center overlay — covers dock entirely
///  5. Pushed routes (emoji picker sheet) — Navigator stack above all
///
/// Rules enforced by this coordinator:
///  - Any sheet/overlay that gains focus MUST call [unfocusBeforeSheet]
///    first to prevent keyboard-lifts-dock and emoji-sheet-behind-keyboard
///    bugs (cross-system P0).
///  - Hero tags for the profile avatar are deduplicated: the header uses
///    [profileAvatarHeroTag], the overlay uses [profileAvatarHeroOverlayTag].
///    Two Heroes with the same tag in the same route tree is a latent crash.
///  - Future pull-to-refresh is reserved: pull-to-search owns the
///    overscroll lane only when at scroll offset 0 and below velocity
///    threshold. See [kPullToSearchVelocityThreshold].
abstract final class OverlayCoordinator {
  OverlayCoordinator._();

  /// Header avatar hero tag — used in [ProfileStatusHeader].
  static const String profileAvatarHeroTag = 'pandly-profile-avatar-hero';

  /// Overlay avatar hero tag — used in [AttachmentControlCenterOverlay].
  /// Distinct from [profileAvatarHeroTag] to avoid duplicate-tag crash
  /// when both are mounted in the same route (inline overlay, not a push).
  static const String profileAvatarHeroOverlayTag =
      'pandly-profile-avatar-hero-overlay';

  /// Maximum fling velocity (logical px/s) that still allows pull-to-search
  /// to claim the gesture. Above this, the gesture is a fling and the
  /// overlay must not trigger — prevents false positives during fast
  /// scrolling and reserves the high-velocity lane for future
  /// pull-to-refresh (UX-030).
  static const double kPullToSearchVelocityThreshold = 800.0;

  /// Call before opening any sheet/overlay that may receive focus.
  /// Prevents keyboard from lifting the dock over the modal and the
  /// emoji sheet rendering behind the IME.
  static void unfocusBeforeSheet() {
    FocusManager.instance.primaryFocus?.unfocus();
  }

  /// Returns true if [notification] should be allowed to drive
  /// pull-to-search. Requires scroll position at 0 and low velocity.
  static bool shouldClaimPullToSearch(
    ScrollNotification notification,
    double velocity,
  ) {
    // Only at the very top (pixels <= 0 overscroll region).
    if (notification.metrics.pixels > 0) return false;
    // High-velocity flings belong to scrolling, not to pull gesture.
    if (velocity.abs() > kPullToSearchVelocityThreshold) return false;
    return true;
  }
}
