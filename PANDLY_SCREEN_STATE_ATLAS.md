# PANDLY SCREEN STATE ATLAS

**Authoritative screen/widget state classification** — verified line-by-line against `/home/antoineceo/Descargas/PANDLY/lib/`.
Date: 2026-08-25 · Scope: read-only audit, zero production changes.

**Entry point (verified):** `lib/main.dart:52–54` mounts `ShaderWarmupOverlay(child: HomeScreen())` as `MaterialApp.home`. There are **no named routes, no go_router, no onGenerateRoute** (grep: only `Navigator.push/pop` in the entire lib live in `emoji_picker_sheet.dart:15,68`). The app is a single-screen + overlay-stack architecture.

Taxonomy labels used exactly as mandated: `ACTIVE_REACHABLE` · `IMPLEMENTED_UNREACHABLE` · `INLINE_STATE` · `DEAD` · `TEST_ONLY` · `FUTURE`.

---

## 1. Screen Registry Table

Every screen-class widget found via glob of `**/*screen*.dart`, `**/*page*.dart` (+ the two shell-level candidates). "Wired to dock?" refers to the **live** `PandlyAdaptiveDock`.

| FILE | CLASS | TAXONOMY | ENTRY PATH | WIRED TO DOCK? | NOTES |
|---|---|---|---|---|---|
| `lib/features/home/presentation/screens/home_screen.dart` | `HomeScreen` | `ACTIVE_REACHABLE` | App root: `main.dart:52–54` (`home:` slot) | YES — owns it (`_dockController`, :36; mounts `PandlyAdaptiveDock` :405) | Only reachable screen in the app. Body never switches on `_dockController.selectedIndex`; feed is unconditional (:146–469) |
| `lib/app_shell.dart` | `AppShell` | `IMPLEMENTED_UNREACHABLE` | NONE — zero importers (grep over lib+test confirms; only .md docs cite it) | NO — hosts the *rival* `AdaptiveSuperellipseDock` (:188–195) | Fully working shell (~430-line family incl. utility deck :140–183). Case 2 routes to wrong screen (`app_shell.dart:83–84`: index 2 → legacy `HomeScreen`, not Explore). IndexedStack ruling X-03 prohibits wiring it as root |
| `lib/features/home/presentation/home_screen.dart` | `HomeScreen` (**legacy**, name-collides with active class) | `IMPLEMENTED_UNREACHABLE` | NONE — sole importer is dead `AppShell` (:12) | NO | Working bento dashboard (greeting, character card, D20, lore). Requires `onOpenChatComposer` param; AppShell case 2 passes `() {}` (`app_shell.dart:84`) |
| `lib/features/explore/presentation/explore_screen.dart` | `ExploreScreen` | `IMPLEMENTED_UNREACHABLE` | ONLY `AppShell` switch case 1 (`app_shell.dart:81`) — and AppShell itself is unreachable | NO | Static list of 4 mock worlds; complete and rendering-safe |
| `lib/features/chat/presentation/chat_screen.dart` | `ChatScreen` | `IMPLEMENTED_UNREACHABLE` | ONLY `AppShell` case 3 (`app_shell.dart:87`), fed by `_chatMessages` | NO | Message bubbles w/ sender+timestamp; takes plain `List<String>` |
| `lib/features/profile/presentation/profile_screen.dart` | `ProfileScreen` | `IMPLEMENTED_UNREACHABLE` | ONLY `AppShell` cases 4/default (`app_shell.dart:90–92`) | NO | **Working language switcher** (6 locales → `localeProvider`, :128–130) — the only real settings UI in the repo, trapped behind dead shell |
| `lib/design_system/dock/adaptive_superellipse_dock.dart` | `AdaptiveSuperellipseDock` (RASD) | `DEAD` (widget) / see §3 | NONE — sole importer `app_shell.dart:5` | NO — second dock | Owns duplicate `enum DockMode {navigation, composer}` (:11–14), shadowed conceptually by live `AdaptiveDockMode` |

No other `*screen*`/`*page*` classes exist under `lib/`. `lib/features/javascript_lab/` exists as an **empty directory** (zero files).

---

## 2. HomeScreen Inline State Map (core section)

Live class: `_HomeScreenState` (`screens/home_screen.dart:35`). Render topology = `Scaffold → LiquidGlassView(backgroundWidget: [feed scroll, pull-pill, search overlay], child: Stack[dock, attachment overlay])`. Everything below verified against that stack.

| # | INLINE STATE | TRIGGER | WIDGET | RENDER LOCATION | EXIT PATH | KNOWN ISSUES (file:line) |
|---|---|---|---|---|---|---|
| 1 | Dock **navigation mode** | Default at mount; after composer close | `NavigationDockContent` (5 destinations; active slot collapsed to `SizedBox(width:52)` :27–29) | child-Stack[0], bottom-positioned `Positioned(left:16,right:16,bottom:…)` `pandly_adaptive_dock.dart:148–151` | Selecting '+' morphs to composer | Taps mutate `selectedIndex` but **no body switch occurs anywhere** (`home_screen.dart:417–435`); `prefetchDestination` fills a set nobody consumes (`adaptive_dock_controller.dart:61–68`) |
| 2 | Dock **composer idle/typing/multiline** | Tap middle '+' (:421–429); auto-focus after 100 ms | `ComposerDockContent` = AttachmentButton + DockTextField + VoiceSendButton inside `AnimatedSwitcher` (`pandly_adaptive_dock.dart:177–214`); multiline grows dock 64→100, radius 27→31 (:115–130) | child-Stack[0] (replaces nav content) | Select any other destination → `closeComposer(saveDraft:true)` (`home_screen.dart:431–433`; draft saved `adaptive_dock_controller.dart:90–103`) | Keyboard-aware repositioning OK (`pandly_adaptive_dock.dart:137–143`); lens hides in composer mode (`active_destination_lens.dart:298`) |
| 3 | Composer **sending** state | Send tap / keyboard submit with text | `VoiceSendButton` swaps to `CircularProgressIndicator` (`voice_send_button.dart:23–37`); mode `sending` | child-Stack[0] | Auto → success after fake 600 ms delay | **Message discarded**: `onSend` awaits 600 ms then sets success, text never appended anywhere (`home_screen.dart:437–441`) |
| 4 | Composer **success** state | Completion of #3 | Checkmark-less: controller clears text+draft, auto-reverts to composerIdle after 300 ms (`adaptive_dock_controller.dart:109–117`) | child-Stack[0] | Automatic | No celebratory UI; user gets zero feedback beyond field clearing |
| 5 | Composer **error** state — ⚠️ **NO UI EXISTS** | NOTHING — `setSubmissionState(ComposerSubmissionState.error)` has zero callers in lib/ | Would set `AdaptiveDockMode.sendError` (`adaptive_dock_controller.dart:118–120`) | N/A — no widget branches on error; `VoiceSendButton` checks only `isSending` (`voice_send_button.dart:23`) | N/A | Dead enum branch pair (`sendError`,`ComposerSubmissionState.error`) wired through controller+dock props (`sendState` `pandly_adaptive_dock.dart:46`) but unreachable from every call site |
| 6 | **Voice recording** mode — ⚠️ **UNREACHABLE** | INTENDED: long-press mic. ACTUAL: `onVoiceStart` never passed by HomeScreen (`home_screen.dart:405–445` omits it) → long-press fires haptic only (`voice_send_button.dart:79–82`); `startVoiceRecording()` zero callers | `VoiceRecordingContent` ("Desliza para cancelar" + red dot + timer) would replace dock content (`pandly_adaptive_dock.dart:181–186`) | child-Stack[0] (never renders) | `stopVoiceRecording` IS wired via `onVoiceCancel` (`home_screen.dart:442–444`) but can never fire | Timer hardcoded `duration: Duration.zero` regardless of recording (`pandly_adaptive_dock.dart:184`); `updateVoiceDuration()` also zero callers (`adaptive_dock_controller.dart:130–133`) |
| 7 | **Search overlay** (Spotlight style) | (a) overscroll < −38 px on feed (`home_screen.dart:181–185`); (b) header search glass button `onSearchTap` (:209 → `profile_status_header.dart:186`) | Scrim (`Colors.black54` GestureDetector) + `PremiumGlassSurface` bar with autofocus TextField + ✕ pill (:325–393) | backgroundWidget-Stack layers ABOVE feed, BELOW dock (search bar sits under dock glass) | Scrim tap (:328) or ✕ (:373) → `_toggleSearch(false)` | TextField accepts input but **no onChanged/onSubmitted handler, no results surface** — search is a visual mockup |
| 8 | **Pull-to-search tension pill** | Overscroll < −5 px while search hidden; logarithmic rubber-band clamp 0–80 px | Red-tinted squircle pill "Buscar en Pandly..." driven by `ValueListenableBuilder<double>(_pullDistance)` (:263–322) | backgroundWidget-Stack, positioned top; fades/scales with pull ratio | Release/bounce-back zeroes `_pullDistance` (:175–178) | Progressive haptics per 15 px step (:168–172); `_hasTriggeredSearchHaptic` latch prevents re-trigger until return to ≥0 (:186–189) |
| 9 | **Attachment Control Center overlay** (a.k.a. profile sheet) | (a) Avatar/name tap in header (:210–215); (b) composer attachment '+' (:412–416) | `AttachmentControlCenterOverlay` — full-screen `LiquidGlassView`: diamonds/coins/upgrades Lottie tiles, working audio player (audioplayers, Poker Face), bamboo storage tile, profile Hero avatar + settings button | child-Stack layer ABOVE dock (:450–464) — covers dock entirely | Scrim tap; rotating × button; swipe-down >80 px or fling velocity >300 (`attachment_control_center_overlay.dart:130–139`); settings tap | Settings button does NOT navigate to ProfileScreen — `onSettingsTap` merely closes the overlay (`home_screen.dart:459–463`). Hero tag `'pandly-profile-avatar-hero'` flies 42 dp→82 dp (`profile_status_header.dart:56`, `attachment_control_center_overlay.dart:1061`) |
| 10 | **Active destination lens** drag/morph/breath | Pan on protruding lens; tap-down morph; idle breathing 4.2 s cycle | `ActiveDestinationLens` (LiquidGlassLens + prismatic rims + inertial tilt) | Inside dock Stack above nav content (`pandly_adaptive_dock.dart:218–227`) | Spring snap to nearest slot (`SpringSimulation(jellySpring)`) | Drag selects destinations live excluding index 2 mid-drag (`active_destination_lens.dart:270–272`); selection is again **visual-only** (issue #1). Style-cache prevents idle repaints (:40–72) |
| 11 | **Surprise cards deck** (Meet / Voice / Drifting Bottle) | Tap any card or its sticker | `PandlySurpriseCardsDeck` — 3 spring-tilt cards with living stickers | In-scroll Column between hero and posts (:224) | None — cards animate (12 ms optimistic pulse) but **mounted without callbacks**: `const PandlySurpriseCardsDeck()` discards all three `on*Tap` hooks (`pandly_surprise_cards_deck.dart:17–19` vs `home_screen.dart:224`) | Haptic + spring fire; nothing opens. "Chat sorpresa/Voz sorpresa" flows do not exist |
| 12 | **Live rooms section** ("Salas en vivo") | Filter pill taps (6 categories); room card taps (hero + 2×2 grid) | `PopularPostsSection` — local `_selectedFilterIndex` state + `AnimatedSwitcher` cross-fade; `LiveRoom` model ×5 | In-scroll Column (:228) | Filter switching works locally; room taps bubble to `onRoomTap?.call` etc. — **all null** (mounted bare, `home_screen.dart:228`) → haptic-only dead taps (`popular_posts_section.dart:281–283,299–301,312–315,332–334,344–346`) | No LiveRoomOverlay exists anywhere in lib (grep-verified); joining a room is impossible |
| 13 | **Circles section** | Circle card tap; "Ver todos →"; Unirse toggle | `PopularCirclesSection` — horizontal carousel, join state machine `_toggleJoin` works locally (:130–146) | In-scroll Column (:232) | Join toggle flips pill Miembro ✓ locally; card/see-all callbacks null (bare mount) → dead taps | No circle discovery/route exists; `isJoined` resets on rebuild since data rebuilt in initState |
| 14 | **Feed tabs + category chips** | Tab tap (For You/Latest/…) ; chip tap (All/Videos/Poll/Audios) | `PandlyFeedTabs` spring underline + `FeedCategoryChips` scale-spring — pure local `_selected` state | In-scroll Column (:240,:244) | Visual selection persists | Neither filters the `mockPosts` list below them — selection is cosmetic |
| 15 | **Banner carousel** | Auto-advance Timer 4 s; swipe; pointer-down resets cadence | `PandlyBannerCarousel` — infinite PageView (initialPage 1000), depth-scale parallax | In-scroll Column (:236) | Scroll/swipe freely; timer restarts on touch (`banner_carousel.dart:38–47`) | Auto-advance KILLED per Wave H ruling in master verdict (X-05) but code still ships the Timer |
| 16 | **Emoji picker modal route** | Tap circular "+" pill in any post footer (`post_footer.dart:141–161` → `showEmojiPickerSheet`) | `_EmojiPickerRoute` (custom `PageRouteBuilder`, half-screen bottom sheet, Lottie emoji grid 5-col) | **Navigator route stack** — the only true route push in the app (`emoji_picker_sheet.dart:14–88`) | Pick emoji pops with asset path; barrier dismissible pop | Picked emoji becomes personal reaction pill (optimistic local state, `post_footer.dart:151–160`); TODO(BACKEND) notes throughout |
| 17 | **Reaction pills optimistic toggles** | Tap any reaction pill | `ReactionPill` ± count flip in footer State | In-post | Second tap untoggles | Heart pinned first defensively (:118–126) |
| 18 | **Image cache pre-warm** | Post-frame callback at mount | `precacheImage` loop over 18 bounded providers (:86–123) | Non-visual | N/A | Mirrors `AssetImageSafe.boundedProvider` decode bounds — perf measure, not UI state |
| 19 | **Shader warmup overlay** | App launch post-frame | `ShaderWarmupOverlay` wraps entire app (`main.dart:52`) inserting offscreen 1×1 `LiquidGlassLens` for GPU pipeline compile (`shader_warmup_service.dart:26–53`) | Root OverlayEntry, self-removing | Automatic after ~32 ms | Sole live consumer of `RoluLiquidGlassStyles.adaptiveDock` (see §3 note on liquid_glass files) |

---

## 3. Dead Code Inventory

| ITEM | FILE:LINE | EVIDENCE (verified by grep lib+test) | SAFE-DELETE CANDIDATE? |
|---|---|---|---|
| `AppShell` + utility deck + second-dock wiring | `lib/app_shell.dart` (229 lines) | Zero importers anywhere; only .md docs mention it. Contains wrong mapping `case 2 → HomeScreen` (:83–84) | **YES** (per X-03/X-11: delete first, transfer findings). Working code, so archive findings before deletion |
| Legacy `HomeScreen` (bento dashboard) | `lib/features/home/presentation/home_screen.dart` (158 lines) | Sole importer = dead AppShell (:12) | **YES** (same commit as AppShell; name-collision makes it actively hazardous) |
| `ExploreScreen` | `explore_screen.dart` (80 lines) | Sole importer = dead AppShell | **YES**, *but* preserve as the wire-target for future IndexedStack work (X-03 plans to reuse it) |
| `ChatScreen` | `chat_screen.dart` (63 lines) | Sole importer = dead AppShell | **YES**, same caveat as Explore |
| `ProfileScreen` (incl. working locale switcher) | `profile_screen.dart` (133 lines) | Sole importer = dead AppShell | **YES**, same caveat — its `localeProvider` logic is referenced by main.dart's provider tree and must be transplanted first |
| `AdaptiveSuperellipseDock` (RASD) vs live `PandlyAdaptiveDock` | `design_system/dock/adaptive_superellipse_dock.dart` (375 lines) | Importers: `app_shell.dart` ONLY. Two docks exist in repo; live one is PASD. Duplicate `enum DockMode` here (:11–14) vs live `AdaptiveDockMode` | **YES** — deleting resolves the "exactly one dock" invariant (UX-002 acceptance) |
| `BentoGrid` | `design_system/bento/bento_grid.dart` (42 lines) | **Zero references in lib AND test** — fully orphaned even relative to the dead bento family | **YES** — trivially safe |
| `BentoCard` / `BentoCharacterBlock` / `BentoActionBlock` / `BentoLiveBlock` | `design_system/bento/bento_card.dart`, `bento_blocks.dart` | Consumers: AppShell, legacy home, explore, chat, profile — all dead | **YES** (with the screens) |
| Orphan widgets: `panda_hero`, `home_top_toolbar`, `quick_action_card`, `pandly_bottom_navigation` | `features/home/presentation/widgets/*.dart` (88+44+157+197 lines) | Zero references (re-confirms Adversarial Review W8) | **YES** |
| `PandlyInteractiveCanvasBackground` post-Ω0-R | `features/home/presentation/widgets/pandly_interactive_canvas_background.dart` (337 lines) | Removed from HomeScreen in Ω0-R (root cause of ~100 % idle CPU: `_tickerController.repeat()` at :48; OMEGA0 doc :352–429). Survives ONLY via `test/regression/cross_wave_omega123_test.dart:9` and `canvas_motion_golden_omega2_test.dart:4` | **NO — `TEST_ONLY`.** CANVAS_MOTION_PRODUCT_CONTRACT A1 permits survival solely as opt-in `PandlyCanvasScene` revival; goldens still pin it |
| DS theme orphan | `design_system/theme/pandly_theme.dart` | Zero importers | **YES** |
| DS colors + typography libraries | `design_system/colors/pandly_colors.dart`, `design_system/typography/pandly_typography.dart` | Live tree imports `core/theme/*` exclusively (23 live files); these DS libs consumed only by dead screens + `test/design_system_test.dart` | **NOT YET** — sequenced last in X-06 token migration (DS-port → flip 20 live files → delete core); today they are DEAD+TEST_ONLY |
| `RoluGlassLens` widget | `design_system/liquid_glass/rolu_glass_lens.dart` | Consumers: AppShell, AdaptiveSuperellipseDock, BentoCard, barrel — all dead. (Attachment overlay & popular-posts use the **package** `liquid_glass_easy` `LiquidGlassLens` directly, not this wrapper) | **YES** |
| `rolu_glass_tokens.dart` | `design_system/liquid_glass/rolu_glass_tokens.dart` | Transitively **LIVE**: imported by `rolu_glass_styles.dart` ← `shader_warmup_service.dart:4` ← `main.dart:4` | **NO** |
| `localized_formatters.dart` | `localization/localized_formatters.dart` (29 lines) | Sole importer: `test/design_system_test.dart:8` | **TEST_ONLY** — delete together with test or promote |
| l10n keys `utilityDeckTitle/toolDice/toolVoice/toolMusic/toolSticker` | `l10n/app_localizations*.dart` | Consumed only by dead AppShell (:155,173–176) | Dead keys; regen arb files after AppShell deletion |
| `javascript_lab/` feature dir | `lib/features/javascript_lab/` | Empty directory, zero files | **YES** — rmdir |
| `AttachmentButton.isOpen` parameter | `features/adaptive_dock/presentation/widgets/attachment_button.dart:9,13,28` | Never passed `true`; rotation-to-× animation dead | Harmless; fold into composer cleanup |

**Verdict on the four named verifications:** AppShell = IMPLEMENTED_UNREACHABLE (working, unwired). AdaptiveSuperellipseDock = DEAD (only consumer is dead AppShell; superseded by `PandlyAdaptiveDock`). PandlyInteractiveCanvasBackground = TEST_ONLY (Ω0-R removed from prod; kept alive by 2 regression tests + goldens; revival gated by Canvas Contract A1). BentoGrid = DEAD (orphaned even within its own family).

---

## 4. Reachability Matrix

ROWS = surfaces. COLUMNS = entry mechanisms. ● = reaches, ○ = fires but accomplishes nothing, — = no listener.

| SURFACE ↓ | Dock tap | Middle '+' tap | Avatar tap | Pull gesture (>38 px) | Long-press | Header glass buttons | Lens drag |
|---|---|---|---|---|---|---|---|
| Home feed (only screen) | ● (stays; selectedIndex mutates invisibly) | ● composer morph | ● control-center overlay | ● search overlay | ○ mic long-press = haptic only | Search ●; Messages ○; Groups ○; GIF ○ | ● selection (visual only) |
| ExploreScreen | — (no code path; dead AppShell only) | — | — | — | — | — | — |
| ChatScreen | — | — | — | — | — | — | — |
| ProfileScreen (locale switcher) | — | — | ○ settings tile CLOSES overlay instead | — | — | — | — |
| Emoji picker sheet | — | — | — | — | — | — | — (via post "+" pill, not listed mechanism) |
| Control Center overlay | — | ● (attachment '+' while composing) | ● | — | — | — | — |
| Search overlay | — | — | — | ● | — | ● search btn | — |
| Surprise cards (Meet/Voice/Bottle) | — | — | — | — | — | — | — ○ taps animate only |
| Live rooms | — | — | — | — | — | — | — ○ filter pills work; room taps null |
| Circles | — | — | — | — | — | — | — ○ join toggle local; navigation null |
| Notification entry | — DOES NOT EXIST — no FCM/APNs/deep-link code anywhere in lib | | | | | | |

### Dead-tap inventory (`() {}` literals and null-callback equivalents)

| OCCURRENCE | CONTEXT | CLASSIFICATION |
|---|---|---|
| `post_card.dart:37` `onHeaderTap: () {}` | Author avatar/name tap → author profile (TODO(NAV) at :36) | Dead tap |
| `post_card.dart:38` `onMoreTap: () {}` | Post ⋮ options sheet | Dead tap |
| `post_card.dart:45` `onCommentsTap: () {}` | Comments bubble pill | Dead tap |
| `post_card.dart:46` `onViewAllCommentsTap: () {}` | "Ver N comentarios" | Dead tap |
| `profile_status_header.dart:186` `onSearchTap ?? () {}` | Fallback — **live** (HomeScreen wires it) | Wired |
| `profile_status_header.dart:194` `onMessagesTap ?? () {}` | Header messages button — not wired by HomeScreen | Dead tap |
| `profile_status_header.dart:202` `onGroupsTap ?? () {}` | Header groups button — not wired | Dead tap |
| `profile_status_header.dart:216` `onGifButtonTap ?? () {}` | 145 dp GIF STICKERS badge — not wired (haptic only, :285–288) | Dead tap |
| `voice_send_button.dart:84–86` mic `IconButton(onPressed: …lightImpact())` | Plain mic tap does nothing by design; long-press path broken upstream (#6 above) | Dead tap |
| `quick_action_card.dart:29,42,55` `?? () {}` | Encuentro/SalaVoz/Batalla tiles — file itself orphaned | Dead (file DEAD) |
| `app_shell.dart:84` `onOpenChatComposer: () {}` | Wrong-case-2 handoff inside dead shell | Dead (tree DEAD) |
| legacy `home_screen.dart:69,93` `onTap: () {}` | Character card + Roll D20 inside dead screen | Dead (tree DEAD) |
| Null-bubble family (not literals, same effect): surprise deck ×3 (`home_screen.dart:224` bare const mount), live-room taps ×5 (`popular_posts_section.dart:47–49` params unset), circle tap + see-all (`popular_circles_section.dart:43–44` unset) | Callbacks declared, never supplied | Dead taps |
| Re-tap active dock icon | `selectDestination` early-return (`adaptive_dock_controller.dart:54`) when `!isComposerActive` | Intentional no-op |

---

## 5. IA Consequence Summary

What this atlas proves for navigation architecture (IndexedStack ruling = `PANDLY_OMEGA_UX_IMPLEMENTATION_PLAN.md:10`, contradiction X-03):

- The app currently has **one reachable screen**; "navigation" is a state machine mutating an integer nobody renders (`home_screen.dart:417–435`). Every dock affordance — including the physics-perfect lens drag — is theater.
- Three finished screens (Explore/Chat/Profile, incl. the only working settings UI) are one `IndexedStack` away from users; they require **no new UI work**, only a body switch on `_dockController.selectedIndex` inside HomeScreen.
- Wiring `AppShell` as root remains prohibited (X-03): it would resurrect a second dock, a second glass vocabulary, the utility deck, and a known-wrong case-2 mapping.
- Overlay architecture is already correct and must survive the refactor: search, control center, and emoji picker are independent layers that need explicit reset on tab change (composer draft + `_isSearchVisible` + `_isAttachmentOverlayVisible` currently leak across virtual "tabs").
- The dock's composer is the de-facto create flow, but it terminates in a discarded string (`home_screen.dart:437–441`) — the send pipeline needs a repository seam (X-10 sequencing) before IndexedStack gives it somewhere to land.
- Error and voice-recording modes prove **spec-through-controller-but-not-UI drift**: enums and callbacks are plumbed end-to-end yet have zero callers/renderers. Any new state added to `AdaptiveDockMode` should ship with a render test or be deleted.
- Dead-code mass is ~1,900 lines across 13 files (§3), all safely deletable in one sweep except canvas (TEST_ONLY, golden-pinned) and DS color/typography (sequenced by X-06 migration).
- The `Hero(tag: 'pandly-profile-avatar-hero')` flight already spans header→overlay, proving shared-element transitions work in this stack — the same mechanism can carry future screen-to-screen transitions without a router.
- Notification/deep-link entry does not exist; when it lands, the IndexedStack body-switch must become route-driven (single source of truth), or the dock index and URL will fork.
- Single-screen reality means current "IA" is really **one feed plus six overlays**; the atlas therefore treats tab semantics as unshipped, and every journey doc citing Chat/Profile tabs describes IMPLEMENTED_UNREACHABLE surfaces, not missing ones.

---

*Verification method: direct reads of every cited file; grep sweeps for imports (`rg -l` across `lib/` and `test/`), route APIs (`Navigator|GoRouter|routes:`), dead handlers (`\(\) \{\}`), and voice/error enum callers. Zero production files modified.*
