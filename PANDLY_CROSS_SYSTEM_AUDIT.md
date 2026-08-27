# PANDLY — Cross-System Interaction Audit (WAVE D · ΩUX)

**Scope:** interactions BETWEEN systems (feed ↔ dock ↔ overlays ↔ glass ↔ sticker/emoji ↔ canvas).
**Method:** full read of `lib/` (87 files) + vendored `liquid_glass_easy` render pipeline.
**Reality check vs. brief:** the live app entry is `main.dart → HomeScreen` (`features/home/presentation/screens/home_screen.dart`). Several systems named in the brief **do not exist or are dead code**: there is no ShareSheet / RoleSwitchSheet / CircleDiscoveryOverlay / LiveRoomOverlay / ChatOverlay; `app_shell.dart` (2nd dock + utility deck), `PandlyInteractiveCanvasBackground`, `BentoGrid`, and the legacy `home_screen.dart` are all unreferenced. Findings below cover what actually ships.

---

## 1. Overlay Stack Conflicts

**There is no overlay registry/coordinator.** Three different presentation mechanisms coexist with zero shared state:

| Layer | Mechanism | Examples |
|---|---|---|
| Root Navigator route | `Navigator.push` | Emoji picker (`emoji_picker_sheet.dart:15`) |
| In-Stack sibling, drawn last | `Stack` children in HomeScreen | AttachmentControlCenterOverlay (`home_screen.dart:450`), search overlay (`home_screen.dart:325`) |
| Always-on child | dock itself | `home_screen.dart:405` |

### Findings

- **F1.1 — Search overlay renders UNDER the dock (wrong layer).** The search dim barrier + Spotlight bar live inside `LiquidGlassView.backgroundWidget` (`home_screen.dart:325–393`), while the dock is in `.child` (`home_screen.dart:396–447`). Result: the "modal" dims the feed but the dock floats fully lit ON TOP of it, still tappable. Scenario: pull-to-search → tap "Chats" on the dock → navigation state changes while a search field with autofocus is still open above/below nothing; `_isSearchVisible` is never reset by any other system.
- **F1.2 — No back-button handling anywhere.** Zero `PopScope`/`WillPopScope` in the codebase. Android back: emoji picker (a real route) pops correctly; the search overlay and AttachmentControlCenterOverlay are not routes, so back press falls through to default → app backgrounds with overlay state intact; returning re-shows a stale Control Center. Scenario: open attachment overlay → press back → app minimizes instead of dismissing overlay; reopen → overlay still there.
- **F1.3 — Duplicate Hero tag across systems.** `'pandly-profile-avatar-hero'` exists in both `profile_status_header.dart:55` (always visible at top of feed) and `attachment_control_center_overlay.dart:1061`. Both are in the same route's tree simultaneously whenever the overlay opens. Latent crash: any future `Navigator.push` that triggers hero flight throws *"multiple heroes share the same tag"*.
- **F1.4 — Overlay-over-overlay is impossible only by accident.** The attachment overlay's barrier swallows all pointers, so you can't reach post "+" pills beneath it. But the emoji picker route CAN stack over an already-open composer keyboard state (see §7), and nothing prevents opening search → then tapping the still-visible dock (see F1.1). There is no rule like "opening X closes Y."
- **F1.5 — Trapped-state risk is low but real:** attachment overlay dismisses via backdrop tap, × button, swipe-down ≥80px/300vY, or settings tap — but NOT via back button (F1.2) and NOT via any dock action; if the swipe drag gets interrupted by a keyboard inset change mid-gesture, `_dragOffsetY` resets to 0 silently (`attachment_control_center_overlay.dart:130–139`) with no spring-back animation (instant setState).

---

## 2. Dock vs Overlay Interactions

- **F2.1 — Dock stays visible and interactive under the search modal (P0).** Direct consequence of F1.1. The dock reads `MediaQuery.viewInsetsOf` (`pandly_adaptive_dock.dart:138–143`), so when the search TextField autofocuses, the keyboard lifts the dock to sit directly ABOVE the keyboard, visually competing with the search bar for the same slot. Scenario: pull-to-search → keyboard opens → two glass text inputs stacked (search bar top, composer dock bottom) → tapping dock "+" opens composer *while search is still open* → three text systems alive at once.
- **F2.2 — Dock is blocked under AttachmentControlCenterOverlay but not hidden.** The overlay draws after the dock in the child Stack (`home_screen.dart:405` vs `:450`) with a semi-transparent barrier (`attachment_control_center_overlay.dart:103–118`): dock is dimmed but visible through the glass, inviting taps that hit the dismiss barrier and close the panel — accidental-dismiss trap.
- **F2.3 — Composer state not coordinated with overlays.** Opening the attachment overlay from the composer's attach button does **not unfocus** the dock field (`home_screen.dart:412–416` just sets a bool). Keyboard stays up under the Control Center; the overlay sizes with `SafeArea` + bottom padding only (`attachment_control_center_overlay.dart:88,229`) and ignores `viewInsets` → its bottom row of bento tiles (storage bar) renders behind the keyboard.
- **F2.4 — Voice recording is unreachable AND broken (P0).**
  - Entry dead: `VoiceSendButton.onLongPress → widget.onVoiceStart` but `HomeScreen` never passes `onVoiceStart` (`home_screen.dart:405–445`). `AdaptiveDockController.startVoiceRecording()` has zero call sites.
  - Even if reached, `VoiceRecordingContent` is hardcoded `duration: Duration.zero` (`pandly_adaptive_dock.dart:183`); the controller's `_recordingDuration`/`updateVoiceDuration()` (`adaptive_dock_controller.dart:130`) is never wired.
  - "Desliza para cancelar" label lies: only a tap handler exists (`voice_recording_content.dart:28–46`); no horizontal drag-to-cancel gesture.
  - Scenario: user long-presses mic → nothing. If wiring is added later without a duration timer, recording shows eternal 00:00.
- **F2.5 — Dock navigation doesn't navigate.** `onDestinationSelected` only mutates `_dockController.selectedIndex`; HomeScreen's body is unconditionally the feed (no switch on `selectedIndex`, `home_screen.dart:146–469`). `prefetchDestination` fills a set nobody consumes. Cross-system contract (dock ↔ content) is unwired: lens slides, haptics fire, screen never changes. (ChatScreen/ExploreScreen/ProfileScreen are reachable only from the dead AppShell.)
- **F2.6 — Draft race between delayed closures.** `closeComposer` saves draft then clears text after 250 ms (`adaptive_dock_controller.dart:98–102`); `openComposer` restores draft after 100 ms (`:79–87`). Re-opening within the 250 ms window lets the stale `clear()` wipe the just-restored text. Scenario: type → tap another icon → immediately tap "+" → composer appears empty even though draft was "saved."

---

## 3. Feed Scroll vs Gestures

- **F3.1 — Pull-to-search owns overscroll exclusively; no pull-to-refresh exists**, so no direct conflict — but the trigger threshold (-38px, `home_screen.dart:181`) fires *during* a normal rubber-band bounce at the top of a fling. Scenario: fast upward fling ending at list top → momentary overscroll past -38px → search opens + mediumImpact haptic unprompted; user must tap × or the backdrop to escape. `_hasTriggeredSearchHaptic` only resets when `px >= 0` (`:186–188`), so repeated bounces can't double-trigger, but the single false-positive remains.
- **F3.2 — Horizontal-inside-vertical scrolls are fine** (chips `ListView` horizontal in vertical `SingleChildScrollView`; Flutter wins by axis). Minor inconsistency: feed tabs use `ClampingScrollPhysics()` (`pandly_feed_tabs.dart:123`) while circles/filters use `BouncingScrollPhysics()` — mixed feel inside one scroll view.
- **F3.3 — Banner carousel auto-advance fights drags (P1).** `Timer.periodic(4s)` keeps firing during a held/dragging pointer; `onPointerDown` restarts cadence but doesn't pause it (`banner_carousel.dart:43–52,66`). Scenario: press a banner and hold >4 s (or slow-drag) → `nextPage` animates the page out from under the finger → position jump on release. Also the timer runs forever, even when the carousel is scrolled far off-screen or covered by overlays (it lives in the always-built Column of the SingleChildScrollView).
- **F3.4 — Surprise-card tilt reacts to scroll gestures.** Each surprise card has a bare `Listener.onPointerMove` (`pandly_surprise_cards_deck.dart:204–207`) doing `setState` per event. During a vertical scroll pass over the deck, cards do 3D tilt + shadow-offset churn driven by scroll deltas — foreground decoration animating against the scroll direction, and extra rebuilds during fling.
- **F3.5 — Three filter systems stacked, none connected (P1).** `PandlyFeedTabs` (For You/Latest…, `home_screen.dart:240`) → `FeedCategoryChips` (ALL/VIDEOS/POLL/AUDIOS, `:244`) → PopularPostsSection's own 6 filter pills (`popular_posts_section.dart:58–65`). All hold independent local `_selected` state; none receives `onTabSelected`/filters the mock feed below. Scenario: user taps "VIDEOS" → chip lights red → feed content unchanged → user taps "Latest" tab → still unchanged. Selection UI implies filtering that never happens.
- **F3.6 — Live-room cards' infinite pulse animations run off-screen.** 5 rooms × 2 badges (`_VerticalGlassTypeBadge` 1200 ms repeat, `_LiveAudioPulseCounter` 1400 ms repeat, `popular_posts_section.dart:591,706`) tick every vsync regardless of visibility because they're children of the always-alive scroll column. Same for banner scale AnimatedBuilder. Compounds with §6.

---

## 4. Glass Layering Consistency

Architecture: `LiquidGlassView` = background capture (`RepaintBoundary.toImage` on Skia, live `ImageFilter.shader` BackdropFilter on Impeller); each `LiquidGlassLens` pushes **two** `BackdropFilterLayer`s (blur + shader; `render_liquid_glass_lens.dart:182–185`).

- **F4.1 — Nested LiquidGlassView refracts the wrong world (P1).** `AttachmentControlCenterOverlay` creates its own `LiquidGlassView` whose `backgroundWidget` is a flat dim container (`attachment_control_center_overlay.dart:101–108`). Its ~8 lenses therefore sample a solid color, not the actual feed/dock behind them. Visually inconsistent with home-screen glass (which samples real content); also doubles the capture/shader pipeline while the outer view is still mounted.
- **F4.2 — Blur compounding count (perf).** Simultaneous lenses on one screen:
  - Home idle: dock shell (PremiumGlassSurface→lens, `premium_glass_surface.dart:171`) + ActiveDestinationLens + shader-warmup remnant = ~2 lenses ≈ 4 BackdropFilters.
  - Home + composer with text: + send-button lens (`voice_send_button.dart:51`) + (if opened) search-bar surface (`home_screen.dart:343`).
  - Attachment overlay open: nested view + diamond/coins/upgrades/media/profile-avatar/settings/bamboo/bamboo-leaf lenses ≈ 8–9 lenses ≈ 16–18 BackdropFilters **stacked over** the outer view's pipeline. On Impeller each lens chains blur+shader layers over the same region → guaranteed frame-time cliff on mid-range Android.
- **F4.3 — Two glass dialects.** `PremiumGlassSurface` (squircle + gradient + optional lens) vs raw `LiquidGlassLens` with bespoke `LiquidGlassStyle`s (bento `_bentoGlassStyle`, popular-posts filter pill inline style, lens style cache). Same semantic element ("selected pill") uses LiquidGlassLens in live-room filters (`popular_posts_section.dart:200`) but plain `ShapeDecoration` in category chips (`feed_category_chips.dart:90–98`) — depth language is not tokenized across systems. `design_system/liquid_glass/rolu_*` tokens exist but are consumed only by dead AppShell + ShaderWarmup.
- **F4.4 — Sensor highlights applied to almost nothing.** `InertialOpticsController.shared()` consumers: exactly two — `ActiveDestinationLens` and `pandly_sticker_material.dart` (shader uniform). The dock shell, search bar, bento overlay tiles, and circle cards get no sensor response. The marquee "tilt the phone and glass moves" effect exists on one 50×36 px lens.
- **F4.5 — Z-order quirks.** Pull-pill indicator (`home_screen.dart:269`) is a `Positioned` returned from a `ValueListenableBuilder` inside the same Stack as the feed's `SafeArea` — works, but the pill renders above the search barrier? No: it precedes it in child order, so the search overlay covers it (correct), yet it sits *above* post cards including their Lottie pills — acceptable. Real quirk: `ActiveDestinationLens` protrudes outside the dock's clip (`Clip.none`, `pandly_adaptive_dock.dart:164`) so it paints over the attachment overlay's dim layer edge when both animate.

---

## 5. Cross-Component State

- **F5.1 — Reaction state is islanded per footer (by design today, broken tomorrow).** Each `PostFooter` copies `demoReactions` in `initState` (`post_footer.dart:114`); toggles are optimistic-local with `TODO(BACKEND)` fire-and-forget stubs (`:137`). Because `PostCard` passes no reactions (`post_card.dart:43–47`), **every post shows identical counts**; reacting to post 3 doesn't affect post 7 (fine), but nothing centralizes "my reactions" — a future share sheet/comment sheet cannot read or mutate reaction state. There is NO share sheet at all yet.
- **F5.2 — Character/role state doesn't exist.** No role switch, no character cards wired into composer/chat/live rooms. ChatScreen takes a plain `List<String>` from the dead AppShell; the live dock composer's `onSend` fakes a 600 ms delay and discards the message (`home_screen.dart:437–441`) — messages typed into the dock vanish (never appended anywhere).
- **F5.3 — Theme state split-brain (P1).** Two parallel design systems ship together: `core/theme/*` (MaterialApp theme, used by screens) vs `design_system/colors+pandly_typography` (used by most widgets directly). `PandlyColors` exists twice with disjoint members (e.g. `oledBase`, `intenseRed`, `textSecondary` only in core; `emberGlow`, `slateGlass`, `coolSilver` shared names, separately defined). Overlays mix both (Control Center uses core typography + design-system geometry). Any future light-theme or brand-color change must be made in 2+ places; drift is already visible (e.g. accent reds `0xFFFF453A` vs `0xFFE6533C` vs `0xFFD70015` used interchangeably).
- **F5.4 — Join-state isolation.** Circle join toggle mutates only `_circles[index]` locally (`popular_circles_section.dart:130–146`); profile/overlay/composer know nothing of membership. Consistent with F5.1's pattern: every system keeps private mutable copies of what should be session state.
- **F5.5 — Locale switching mid-overlay.** Profile locale chips change `localeProvider` globally (`profile_screen.dart:128–130`) — safe now since overlays are in the same route, but l10n strings inside the always-open dock ("Escribe un mensaje…", "Desliza para cancelar") are **hardcoded Spanish** (`pandly_adaptive_dock.dart:19`, `voice_recording_content.dart:39`), so a language switch updates sheets/titles but not the dock. Cross-system l10n inconsistency.

---

## 6. Animation Collisions

- **F6.1 — Permanent idle animation stack (P0 perf).** With zero interaction, these run concurrently at 60–120 Hz:
  1. `ActiveDestinationLens._breathingController.repeat(reverse:true)` (4200 ms, rebuilds Positioned left/bottom each frame → relayout, `active_destination_lens.dart:128,315–327`);
  2. accelerometer at `SensorInterval.gameInterval` (~100 Hz) → spring step → `notifyListeners` → `setState` on the lens (`inertial_optics_controller.dart:81,145–149`);
  3. banner auto-advance Timer + per-frame page-scale AnimatedBuilder;
  4. Rive `SPACE_ANIMATION.riv` state machine;
  5. 10 live-room badge pulses (F3.6);
  6. LiquidGlassView Skia-path capture ticker (when not Impeller).
  The codebase itself documents "~100% idle CPU consumption" suspicions (`inertial_optics_controller.dart:47–51`) — the kill-switch exists but nothing disables it in production paths. None of these pause for: overlay open, app backgrounded (Timers keep firing), or reduced-motion (only breathing checks `disableAnimationsOf`; sensor + pulses don't).
- **F6.2 — One tap, many springs.** Tapping a live-room card runs card press-spring + badge pulse (independent) + (wired later) route push; tapping a reaction pill runs pill spring + `setState(_playToken++)` which **recreates the Lottie widget** (`ValueKey('emoji-$_playToken')`, `reaction_pill.dart:105`) forcing asset re-resolve per tap; circle-card join runs GestureDetector spring + AnimatedContainer color morph simultaneously (`popular_circles_section.dart:481–509`). Individually fine; combined with F6.1 they collide on the raster thread.
- **F6.3 — Carousel physics sandwich.** `BouncingScrollPhysics(parent: PageScrollPhysics())` inside a vertical `BouncingScrollPhysics` parent + auto `nextPage(easeOutCubic,900ms)` (F3.3) + per-frame smoothstep scale = three motion systems writing to the same PageController region; the auto-advance easing (easeOutCubic) deliberately differs from the snap spring, so hand-off after finger-lift visibly changes velocity character mid-page.
- **F6.4 — Canvas system collision: none, because it's dead.** `PandlyInteractiveCanvasBackground` (337-line painter, wave physics, gravity well) has **zero usages**. Its `Listener` would have competed for all pointers had it been wrapped around content; today it's just unreached. Either wire it in behind the hero (its own header comment says "behind the Red Panda Hero") or delete it.
- **F6.5 — Spring parameter sprawl.** At least 8 distinct spring definitions coexist: `PandlyMotion.pillTravelSpring/dockMorphSpring/pressFeedbackSpring/jellySpring`, plus ad-hoc `SpringDescription(mass:0.45,stiffness:420,damping:22)` (reaction pill), `(0.8,380,28)` (feed tabs), `(0.5,400,24)` (category chips). Cross-system presses (e.g. chip→tab underline) settle with visibly different overshoot characters.

---

## 7. Input Focus & Keyboard

- **F7.1 — Keyboard overlaps the emoji picker sheet (P0).** `showEmojiPickerSheet` pushes a route anchored `Alignment.bottomCenter` with **no `viewInsets` handling and no unfocus** of whatever had focus (`emoji_picker_sheet.dart:14–88`). Scenario: composer active (keyboard up) → scroll feed (possible; dock is an overlay, feed still scrolls) → tap a post's "+" pill → sheet slides into the bottom half **behind the keyboard**; grid rows hidden. Nothing calls `FocusManager.instance.primaryFocus?.unfocus()` anywhere in lib/.
- **F7.2 — Keyboard lifts dock over modals (P0, combines with F2.1/F2.3).** Dock positions at `keyboardInset + 8` (`pandly_adaptive_dock.dart:141–143`) unconditionally — even when the attachment overlay or search modal is open. Two concrete breakages: (a) Control Center tiles hidden behind keyboard (no insets awareness, `attachment_control_center_overlay.dart:88`); (b) dock visually collides with the search bar (both glass text inputs, opposite ends).
- **F7.3 — Dismissal behavior is inconsistent across systems:**
  - Emoji picker: barrier tap ✓, back ✓, grabber drag ✗ (no drag-to-dismiss despite grabber affordance).
  - Attachment overlay: barrier ✓, back ✗ (F1.2), swipe ✓, × ✓.
  - Search: barrier ✓, × ✓, back ✗, focus-loss ✗ (tapping a post through... impossible—barrier blocks; but tapping dock works, F2.1, leaving search orphaned).
  - Composer: unfocus happens ONLY via explicit closeComposer; tapping the feed while typing does NOT dismiss the keyboard (no tap-to-dismiss on the scroll view) — users must find the nav icons to lose focus.
- **F7.4 — Two TextFields, two focus philosophies.** Dock field uses injected controller+FocusNode with mode-machine side effects (`_onTextChanged` morphs modes, `adaptive_dock_controller.dart:142–154`); search field uses internal autofocus with none. Multiline detection heuristic (`text.contains('\n') || length > 35`) means the dock jumps to 100 px height mid-word at 36 chars while the IME may not even be multiline — height thrash adjacent to keyboard animation (340 ms container vs OS inset timing) produces visible stutter.

---

## 8. Prioritized Recommendations

Format: **When user does X then Y, Z breaks.**

### P0 — fix before anything ships

1. **Route-ify or coordinate overlays; add a PopScope coordinator.**
   *Scenario:* open Control Center → press Android back → app minimizes with overlay stuck open; reopen shows stale state.
   Fix: introduce an `OverlayCoordinator` (ChangeNotifier stack) owning `{search, attachment, emojiPicker}`; all entries go through it; wrap HomeScreen in `PopScope` that pops the coordinator's top entry. Kill the duplicate Hero tag (`attachment_control_center_overlay.dart:1061`) — remove Hero or rename.
2. **Move the search overlay above the dock (or hide the dock under modals).**
   *Scenario:* pull-to-search → keyboard raises the dock next to the search bar → tap dock "Chats" → selection changes while search stays open; three input surfaces alive.
   Fix: render search in the child Stack after the dock (or gate dock interactivity on `_isSearchVisible == false`), and unfocus+close composer before showing search.
3. **Unfocus before opening the emoji picker; make the sheet keyboard-aware.**
   *Scenario:* composer focused (keyboard up) → tap "+" reaction on a post → half-screen sheet hidden behind keyboard.
   Fix: in `_pickCustomEmoji`/`showEmojiPickerSheet`, `FocusManager.instance.primaryFocus?.unfocus()` first; optionally pad the sheet by `viewInsets.bottom`.
4. **Wire or remove voice recording.**
   *Scenario:* long-press mic → literally nothing (no handler passed, `home_screen.dart:405–445`); if wired, timer missing → eternal 00:00 (`pandly_adaptive_dock.dart:183`).
   Fix: pass `onVoiceStart: _dockController.startVoiceRecording`, drive `updateVoiceDuration` from a Ticker, pass `recordingDuration` into `VoiceRecordingContent`, implement drag-left-to-cancel, and cancel recording on destination change/overlay open.
5. **Make dock navigation actually change content — or disable the items.**
   *Scenario:* tap "Chats"/"Profile" → lens slides, haptic fires, screen never changes; prefetch set grows unconsumed.
   Fix: switch HomeScreen body on `_dockController.selectedIndex` (screens already exist), resetting overlay/composer state on switch; or ship nav-disabled until screens are ready.

### P1 — correctness & coherence

6. **Pause idle animations off-screen/under overlays; respect reduced-motion everywhere.**
   *Scenario:* leave the app on the charger overnight on the feed → breathing lens + game-interval accelerometer + 10 badge pulses + banner Timer burn battery with UI invisible (overlay open) or scrolled away.
   Fix: `TickerMode`/visibility gates for badges & banner; pause breathing + unsubscribe sensor when `ModalRoute.isCurrent == false` or overlays open; extend `disableAnimationsOf` check to sensor offsets and pulses. Consider enabling the documented `InertialOpticsController.disableSensor` kill-switch path in release-low-tier builds.
7. **Flatten the nested LiquidGlassView in AttachmentControlCenterOverlay.**
   *Scenario:* open Control Center → tile glass refracts a flat gray rectangle instead of the app behind it; frame time spikes from ~18 stacked BackdropFilterLayers.
   Fix: reuse the root view (render tiles as lenses in the existing tree) and drop to ≤4 concurrent lenses; give bento tiles the `useLiquidGlass:false` treatment used by circle/live-room cards.
8. **Connect filters to content or remove two of the three filter rows.**
   *Scenario:* tap "VIDEOS" chip → red highlight → identical feed; tap "Latest" tab → identical feed. Trust erosion.
   Fix: lift one filter state (tabs OR chips, not both) into HomeScreen, pass to the post list; delete the redundant row.
9. **Stop banner auto-advance during pointer-down/off-screen.**
   *Scenario:* press-and-hold a banner >4 s → `nextPage` yanks the page from under the finger.
   Fix: `onPointerDown: _autoTimer?.cancel()`, restart on `onPointerUp`; gate on carousel visibility.
10. **Unify theme/color source.**
    *Scenario:* designer changes brand red → must edit ≥3 hex values in 2 `PandlyColors` classes; overlays already drift (`0xFFFF453A` vs `0xFFE6533C`).
    Fix: delete `core/theme/pandly_colors.dart` duplicates into `design_system/colors`, alias Material theme from it.
11. **Localize the dock.**
    *Scenario:* switch app to English/French → sheets translate, dock still says "Escribe un mensaje…" / "Desliza para cancelar".

### P2 — polish & hygiene

12. **Fix lens/nav icon mismatch:** `ActiveDestinationLens._getIconForIndex(4)` returns `person_outline_rounded` while destinations declare `person_rounded`; the `icon:` param passed by the dock is ignored (`active_destination_lens.dart:225–239` vs `pandly_adaptive_dock.dart:223`). Use `widget.icon`.
13. **Fix closeComposer/openComposer 250 ms race** (`adaptive_dock_controller.dart:79–102`): generation-counter the delayed closures so a stale `clear()` can't wipe a restored draft.
14. **Consistent scroll physics inside the feed:** tabs `ClampingScrollPhysics` vs everything else `BouncingScrollPhysics` (`pandly_feed_tabs.dart:123`).
15. **Surprise-card tilt should ignore scroll drags:** require pointer-kind touch or an active press before tilting (`pandly_surprise_cards_deck.dart:180–197`).
16. **Delete dead systems or wire them:** `app_shell.dart` (+ RoluGlassLens utility deck, AdaptiveSuperellipseDock), legacy `features/home/presentation/home_screen.dart` + orphan widgets (`panda_hero`, `home_top_toolbar`, `quick_action_card`, `pandly_bottom_navigation`), `PandlyInteractiveCanvasBackground`, `BentoGrid`. Dead code carries a second dock/glass vocabulary that will drift (already has).
17. **Emoji picker performance:** 523 Lottie assets in one grid with `animate:true` (`emoji_picker_sheet.dart:70–76`) — lazy building saves you, but cacheExtent still plays ~30 simultaneous Rive-quality animations; paginate or play-on-hover/press only. Also add drag-to-dismiss to match the grabber affordance.
18. **Reaction pill Lottie replay:** recreating the widget per tap (`reaction_pill.dart:41,105`) re-parses JSON; keep one controller and `forward(from:0)`.
19. **Tap-outside-to-dismiss keyboard on feed scroll** for composer parity with other apps (currently keyboard only dies via explicit closeComposer).

---

## Appendix A — Verified cross-system interaction map (as-built)

```
Root Navigator
└─ HomeScreen (Scaffold)
   └─ LiquidGlassView                      ← glass capture #1
      ├─ backgroundWidget Stack
      │  ├─ NotificationListener<ScrollNotification>  (pull-to-search, haptics)
      │  │  └─ SingleChildScrollView                  (vertical feed)
      │  │     ├─ ProfileStatusHeader      [Hero 'pandly-profile-avatar-hero'] ←┐
      │  │     ├─ SpaceRiveHero            (Rive SM, always ticking)            │ DUPLICATE
      │  │     ├─ PandlySurpriseCardsDeck  (pointer-move tilt setState)         │ TAG when
      │  │     ├─ PopularPostsSection      (live rooms, 10 pulse loops,         │ overlay
      │  │     │                            3rd filter row, LiquidGlassLens pill)│ open
      │  │     ├─ PopularCirclesSection    (horizontal, join state local)       │
      │  │     ├─ PandlyBannerCarousel     (4s Timer + PageView + scale AB)     │
      │  │     ├─ PandlyFeedTabs           (filter #1, unconnected)             │
      │  │     ├─ FeedCategoryChips        (filter #2, unconnected)             │
      │  │     └─ PostCard[]               (footer reactions local-only)        │
      │  ├─ Pull-pill indicator
      │  └─ SEARCH OVERLAY  (dim + autofocus TextField)  ← UNDER the dock! ──────┘
      └─ child Stack
         ├─ ListenableBuilder(AdaptiveDockController)
         │  └─ PandlyAdaptiveDock
         │     ├─ PremiumGlassSurface (Lens #A)
         │     ├─ NavigationDockContent | ComposerDockContent | VoiceRecordingContent(dead)
         │     └─ ActiveDestinationLens (Lens #B, breathing + sensor + drag-nav)
         └─ AttachmentControlCenterOverlay (when open)
            └─ LiquidGlassView #2 (nested!)          ← glass capture #2
               └─ ~8 × LiquidGlassLens bento tiles   ← refraction samples flat color
                  └─ Hero 'pandly-profile-avatar-hero' (dup)

Root Navigator push (above EVERYTHING incl. dock):
└─ _EmojiPickerRoute (half-sheet, no insets, no unfocus, 523-Lottie catalog)
```

## Appendix B — Systems referenced by the brief vs. reality

| Brief system | Reality |
|---|---|
| ShareSheet, RoleSwitchSheet, CircleDiscoveryOverlay, LiveRoomOverlay, ChatOverlay | Not present in codebase |
| Glass sensor highlights | Implemented but consumed by only 2 widgets |
| Canvas background + CanvasMotionManager | `PandlyInteractiveCanvasBackground` exists, unused; no CanvasMotionManager |
| Sticker fonts Pacifico/NanumPenScript | Not present; actual fonts: CherryBombOne, DynaPuff, LilitaOne (+ unused `google_fonts` import in two typography files) |
| 523 Lottie emojis | Confirmed (523 files in `assets/emoji/`) |
| Bento system | `BentoCard` live; `BentoGrid` dead; overlay bento grid is bespoke |
