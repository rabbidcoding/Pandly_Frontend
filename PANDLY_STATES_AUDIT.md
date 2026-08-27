# PANDLY — Error, Loading & Empty States Audit (ΩUX Wave C8)

> Scope: `/lib/**` · Date: 2026-08-25 · Context: **all data is mock**, no backend exists.
> This audit doubles as the **state-contract spec**: every finding says what each state SHOULD be before integration.

---

## Executive summary

The app is a **happy-path prototype**. Across ~90 Dart files there is exactly **one designed error fallback** (`AssetImageSafe`), **one spinner** (`VoiceSendButton`), and **zero empty states**. A full error/offline state machine was *designed into the dock* (`ComposerSubmissionState.error`, `AdaptiveDockMode.sendError`) but **no UI ever renders those states** — they are dead enum values. There is no `ErrorWidget.builder`, no global error handler, no connectivity layer, no skeleton loader, and not a single error/empty/retry string in any of the 6 localization files.

---

## 1. Error States

### What exists

| Location | What | Verdict |
|---|---|---|
| `shared/widgets/asset_image_safe.dart:62-87` | `errorBuilder` → slate/graphite gradient + `Icons.image_outlined`, or injectable `fallbackWidget`. Used with initial-letter fallback in `post/post_header.dart:50-57` | ✅ **The only designed error state in the app. Reuse this pattern.** |
| `design_system/living_stickers/pandly_feed_sticker.dart:768-773` | `errorBuilder` → `errorFallback ?? SizedBox.shrink()` | ✅ Silent-degrade, acceptable for decorative stickers |
| `features/adaptive_dock/domain/adaptive_dock_mode.dart:19` | `ComposerSubmissionState.error` enum value | ⚠️ Exists but **never rendered** |
| `features/adaptive_dock/domain/adaptive_dock_mode.dart:11` | `AdaptiveDockMode.sendError` mode | ⚠️ Exists but **dead** |
| `features/adaptive_dock/application/adaptive_dock_controller.dart:118-120` | Controller sets `mode = sendError` on error | ⚠️ No consumer |
| `design_system/theme/pandly_theme.dart:22-23` | ColorScheme `error: burntRed` defined | ⚠️ Never referenced by any component |
| `core/motion/pandly_motion.dart:13` | `errorFeedback: 200ms` motion token | ⚠️ Dead token — clearly *intended* for an error shake that was never built |

### What's missing / broken

- **No global crash surface** — `main.dart` sets neither `ErrorWidget.builder`, `FlutterError.onError`, nor `PlatformDispatcher.instance.onError`. Any build exception shows Flutter's default gray/red grid, destroying the liquid-glass aesthetic.
- **Send can never fail** — `features/home/presentation/screens/home_screen.dart:437-441`: `onSend` fakes a 600 ms delay then always calls `success`. The entire error branch is unreachable.
- **Silent audio failures** — `attachment_control_center_overlay.dart:700-735`: four `catch (_) {}` blocks swallow player init/play/pause/seek errors; play button flips to "playing" state even when playback failed (line 723 runs after the catch).
- **No network error designs** — none needed yet (all assets local), so zero patterns exist.
- **No form validation errors** — the only inputs are the composer (no max-length feedback) and the search field (`screens/home_screen.dart:356-369`), which reads input but **does nothing with it** — no validation, no results, no error.
- **l10n gap**: `grep 'error|retry|offline|empty|loading'` across `app_en.arb`, `app_es.arb` etc. returns **nothing**. Every state string will need to be authored in en/es/es-MX/pt-BR/de/fr.

### Recommended contract — Send flow (close the dead enum)

```
ComposerSubmissionState.idle     → send button (mic/send per hasText)
             .sending            → branded spinner, input disabled (EXISTS, voice_send_button.dart:25-37)
             .success            → checkmark morph + haptic + clear draft (controller logic EXISTS, controller.dart:109-117)
             .error              → NEW: red border pulse (burntRed) + shake (use PandlyMotion.errorFeedback),
                                   keep draft, inline toast "No se pudo enviar — Reintentar",
                                   auto-revert to idle after 4 s or next keystroke
```

---

## 2. Loading States

### What exists

| Location | What | Verdict |
|---|---|---|
| `adaptive_dock/presentation/widgets/voice_send_button.dart:25-37` | `CircularProgressIndicator` while sending | ⚠️ Only spinner in the app; raw Material look clashes with liquid-glass system |
| `screens/home_screen.dart:81-123` | `precacheImage` warm-up of exact bounded providers | ⚠️ Works only because assets are bundled. **This strategy dies with a network backend** — first-scroll images will pop in blank |
| `space_rive_hero.dart:15-22` | Test-env `SizedBox(height:300)` placeholder for Rive | ✅ Right idea, wrong scope: no *runtime* loading/failure state for the .riv file |

### What's missing

- **Zero skeleton/shimmer loaders.** No `shimmer` dependency, no skeleton widgets anywhere.
- **No progressive image loading.** `AssetImageSafe` has `width/height/errorBuilder` but **no placeholder frame and no fade-in** — decode completion snaps the image in.
- **Lottie emojis** (`reaction_pill.dart:103-111`, `emoji_picker_sheet.dart:70-77`, `post_footer.dart:278-284,333-339`) load async with no placeholder cell — grid cells are blank until JSON decodes.
- **Button busy states:** only the send button. Join-circle buttons, see-all arrows, quick-action cards, locale chips — none have disabled/busy variants.

### Recommended contract

1. **Build `GlassSkeleton`** in `design_system/`: translucent white `0x14FFFFFF` block with a moving specular sweep (reuse the highlight pass of `PremiumGlassSurface`). Variants: `GlassSkeleton.post()`, `.circleCard()`, `.banner()`, `.chatBubble(side)`.
2. **Feed loading = layout-identical skeletons** (header pill row, hero box, section headers, 2× post cards) — never a centered page spinner.
3. **Extend `AssetImageSafe`**: add `placeholderWidget` + wrap in `AnimatedSwitcher` (200 ms cross-fade). When backend lands, swap `Image.asset` internals for a cached network provider behind the same API — call sites don't change.
4. **VoiceSendButton spinner** → small `GlassSkeleton`-styled ring or Lottie pulse; retire bare `CircularProgressIndicator`.

---

## 3. Empty States

**Every list in the app renders blank when its data is empty. None have a designed state.**

| Surface | File:Line | Current behavior with 0 items | Required state |
|---|---|---|---|
| Feed | `screens/home_screen.dart:250-253` (`for (final post in mockPosts)`) | Tabs + chips render over infinite black; no message, no CTA | Red-panda sticker illustration + "Aún no hay posts aquí" + primary CTA "Crea el primero" + retry chip if offline |
| Chat | `chat/presentation/chat_screen.dart:16-61` | Completely blank scroll view | Centered glass card: mascot + channel name + "Rompe el hielo" suggestion chips (roleplay prompts) |
| Circle discovery | `explore/presentation/explore_screen.dart:14-19` (hardcoded tuple list) | Impossible to be empty today; with backend → blank list | Filtered-empty vs true-empty variants: "Ningún mundo coincide" + clear-filters action |
| Emoji picker | `post/emoji_picker_sheet.dart:56-80` | **Has no search field at all** — fixed `EmojiCatalog.all` grid | Add search input; no-results state = "Sin resultados para 'X'" + "usa igualmente" escape hatch (picker already supports arbitrary picks via personal pills) |
| Top comments | `post/top_comments_card.dart:46-71` | `comments.isEmpty` skips bodies but STILL renders **"Ver 0 comentarios"** — live bug once real data flows | `totalComments == 0` → hide card entirely OR show "Sé el primero en comentar"; guard `totalComments <= 0` |
| Reactions row | `post/post_footer.dart:178-216` | 0 reactions → Row 1 vanishes, Row 2 shows only "+" and "💬" pills | Keep "+" pill visually anchored; optional ghost hint "Sé el primero en reaccionar" (max 1st post, then quiet) |
| Search overlay | `screens/home_screen.dart:325-393` | Input floats with no results surface whatsoever | Results list + debounced loading shimmer + no-results + error states |
| Profile | `profile/presentation/profile_screen.dart` | Fully hardcoded ('Antoine', '@antoineceo') | Needs data-loading skeleton + own-posts empty grid state |

**Design rule:** every empty state must reuse existing DS primitives (`BentoCard`, sticker typography, `PandlyColors.burntRed` accent) so they feel native, plus a single illustration slot sized ≤ 160 dp to protect feed perf budget.

---

## 4. Offline Behavior

**Nothing exists.**

- `pubspec.yaml` has **no** `connectivity_plus` (or any HTTP client). Grep for `connectivity|offline` matches only a doc comment (`attachment_control_center_overlay.dart:13` — decorative iOS-control-center copy) and honest "backend offline" demo-data comments (`post_models.dart:122`, `post_footer.dart:65`, `post_footer_models.dart:95`).
- **Optimistic updates:** partially invented already, correctly scoped — `PostFooter._toggle` (`post_footer.dart:128-139`) applies ±1 locally with a documented reconcile TODO. Missing: **rollback path** (what happens when the POST fails?) and a **pending visual** on the pill.
- Composer success is faked optimistically (`screens/home_screen.dart:437-441`).

### Recommended contract

```
ConnectivityStatus { online, offline, slow }   // core/, Riverpod provider
├─ Global OfflineBanner: 2 dp burntRed glass strip under status bar, animated in/out
├─ Queued mutations: reactions/comment drafts queue while offline, flush on reconnect,
│   each queued item renders "pending clock" glyph on its pill/bubble
├─ Rollback rule: optimistic toggle reverts + pill shakes (errorFeedback token) +
│   snackbar "Reacción no sincronizada"
└─ Cached-last-feed: persist last successful GET /feed payload; offline launch shows
    stale feed + timestamp ribbon "Mostrando contenido guardado"
```

---

## 5. Edge Cases

### Handled well ✅
- **Long aliases/usernames:** `post_header.dart:76-108` — `Flexible` + `maxLines:1 + ellipsis` on both alias and username; avatar fallback initials for empty alias (`:54`). Same pattern correctly applied in `profile_status_header.dart:105,159`, `popular_circles_section.dart:165,429-465`, `quick_action_card.dart:139-149`, `home_top_toolbar.dart:35-36`, `attachment_control_center_overlay.dart:821-835`.
- **Reaction count extremes:** `_formatCount` K/M compaction (`reaction_pill.dart:131-141`); >9 aggregates collapse into overflow pill with combined counter (`post_footer.dart:166-171`); heart pinned first defensively (`:118-126`).
- **Long post text:** title clamps at 2 lines; body fades out via ShaderMask + heuristic "⋯" (`post_preview_text.dart:26-81`). Grid caps >6 images (`post_models.dart:82-83`).

### Broken / unhandled ❌

| Edge case | Location | Problem |
|---|---|---|
| Truncation heuristic | `post_preview_text.dart:27-29` | `body.length > paragraphs*140` misfires for wide glyphs/narrow screens (own TODO admits it). Worse: **the "⋯" is not tappable** — no way to read the full post exists in the entire app |
| Dock min-width overflow | `pandly_adaptive_dock.dart:154-157` | `ConstrainedBox(minWidth: 320)` inside `Positioned(left:16,right:16)` → **pixel overflow on screens < 352 logical px** (small phones, split-screen) |
| Fixed dock heights vs text scale | `pandly_adaptive_dock.dart:115-130` (64/68/100 dp) | Large font accessibility settings clip composer text; `dock_text_field.dart:25` allows `maxLines: 4` inside a fixed 100 dp shell |
| Recording duration never ticks | `pandly_adaptive_dock.dart:184` passes `Duration.zero` literal; `AdaptiveDockController.updateVoiceDuration` (`controller.dart:130-133`) has **zero callers** | Waveform UI can't show elapsed time — dead feature wiring |
| RTL | repo-wide | No RTL locale supported; only `geometry/pandly_geometry.dart` and sticker painter honor `textDirection`. All `Row`s assume LTR order; mirrored locales (ar/he/fa) unsupported — decide now if RTL is v1 scope |
| Orientation/tablet | repo-wide | Feed centers at `maxWidth: 460` (`screens/home_screen.dart:202`) — phones fine, tablets get stretched side gutters; no landscape layout anywhere; `ChatScreen` bubble cap hardcoded `maxWidth: 300` (`chat_screen.dart:27`) |
| Gesture conflict | `screens/home_screen.dart:158-191` | Overscroll at top is consumed by **pull-to-search**; when refresh arrives from the backend these two gestures collide on the same rubber-band physics — resolve ownership now |
| `TopCommentsCard` 0-comments | `top_comments_card.dart:55-63` | Renders "Ver 0 comentarios" (see §3) |
| Emoji asset failure | `reaction_pill.dart:103`, `emoji_picker_sheet.dart:70` | `Lottie.asset` without error handling → red error box in release if a manifest entry is bad (stickers got `errorFallback`; pills didn't) |

---

## 6. State-Machine Gap Inventory

Interactive components with **only happy-path states** (no loading/error/empty/disabled):

| # | Component | File | States today | Missing |
|---|---|---|---|---|
| 1 | `ChatScreen` | chat/presentation/chat_screen.dart | content only | empty, loading, error, send-pending/failed per bubble |
| 2 | `ExploreScreen` | explore/presentation/explore_screen.dart | static content | all four |
| 3 | `ProfileScreen` | profile/presentation/profile_screen.dart | static content | loading skeleton, avatar error, sign-out error |
| 4 | `PopularPostsSection` (+`_RoomBentoCard`) | popular_posts_section.dart | static + press animation | loading, empty, live-room-ended |
| 5 | `PopularCirclesSection` | popular_circles_section.dart:51-56 | static list + `isJoined` flag | join pending/failed, empty, see-all loading |
| 6 | `PandlyBannerCarousel` | banner_carousel.dart | static pages | image loading, tap-through error |
| 7 | `PandlySurpriseCardsDeck` | pandly_surprise_cards_deck.dart | static | per-card action loading |
| 8 | `FeedCategoryChips` / `PandlyFeedTabs` | feed_category_chips.dart, pandly_feed_tabs.dart | selected/unselected | filtered-empty + filter-loading handoff |
| 9 | `QuickActionCard` | quick_action_card.dart | press ripple | busy/disabled |
| 10 | Search overlay | screens/home_screen.dart:325-393 | open/closed | results, loading, no-results, error |
| 11 | `EmojiPickerSheet` | emoji_picker_sheet.dart | grid + pick | search, no-results, lottie-load-error |
| 12 | `AttachmentControlCenterOverlay` | attachment_control_center_overlay.dart | rich visuals | audio play **failure** state (currently lies), upload progress |
| 13 | `PostCard` / `PostFooter` / `ReactionPill` | post/* | optimistic toggle works | sync-pending, sync-failed, deleted-post tombstone, blocked-author |
| 14 | `TopCommentsCard` | top_comments_card.dart | 0/1/2 comments | 0-total empty, fetch error |
| 15 | Composer send pipeline | adaptive_dock_controller.dart:105-122 | idle→sending→success wired | **error rendered nowhere** (enum ready) |
| 16 | `VoiceRecordingContent` | voice_recording_content.dart | recording/cancel | duration display broken (§5), mic-permission-denied, too-short-to-send |
| 17 | App bootstrap | main.dart:52-54 | direct to Home | splash→content transition, shader-warmup failure surface |

Already-complete state machines (credit where due): `PandlyAdaptiveDock` mode morphing (nav↔composer↔voice), `NavigationDockContent` selection, `ReactionPill` selected/unselected + spring, `AssetImageSafe` error, `SpaceRiveHero` test-env.

---

## 7. Recommendations

### P0 — Block backend integration (do first)

1. **Render `ComposerSubmissionState.error`** — wire a real failure branch in `screens/home_screen.dart:437-441`, add shake+toast+draft-retention UI to `ComposerDockContent`/`dock_text_field.dart`. The enum and motion token already exist; this is pure UI work.
2. **Create `design_system/states/` package**: `GlassSkeleton`, `EmptyStateView(icon/sticker, title, body, cta)`, `ErrorStateView(retry)`, `OfflineBanner`, and a sealed `AsyncState<T>` (idle/loading/content/error/offlineStale) consumed via a small `AsyncBuilder`. Every later task composes these.
3. **Feed empty + loading states** in `screens/home_screen.dart` (replace bare `mockPosts` loop, :250) using `EmptyStateView`/`GlassSkeleton.post()`.
4. **Chat empty + per-message delivery states** in `chat_screen.dart`.
5. **Global error surfaces in `main.dart`**: `ErrorWidget.builder` → branded `ErrorStateView` (dark glass, never gray grid), `FlutterError.onError` + dispatcher logging.
6. **Fix `top_comments_card.dart`** 0-comment rendering ("Ver 0 comentarios").
7. **Add all state strings to l10n arb files** (en, es, es-MX, pt-BR, de, fr) — do this with the components, not after; 6-locale backfill is expensive.

### P1 — Before public beta

8. Skeletons for `PopularPostsSection`, `PopularCirclesSection`, `PandlyBannerCarousel` matching final layouts.
9. `AssetImageSafe`: add `placeholderWidget` + cross-fade; define the network-image swap contract now (same constructor, CDN URLs later).
10. Reaction **sync-pending/sync-failed** pill states + rollback in `post_footer.dart:128-139`; queue-and-flush offline mutation store.
11. Search overlay full state set (debounce → shimmer → results/no-results/error) — currently a dead-end input.
12. Emoji picker: search field + no-results + per-cell Lottie `errorBuilder`.
13. Busy/disabled variants for `QuickActionCard`, circle join, see-all targets.
14. Fix dock `minWidth: 320` overflow (drop to `minWidth: 0` + let `Positioned` govern) and make composer height text-scale-aware.
15. Replace `CircularProgressIndicator` in `voice_send_button.dart:31` with a branded glass spinner.
16. Make `PostPreviewText` truncation precise (`TextPainter.didOverflowHeight`, own TODO) and add a **tappable "Leer más"** — right now full posts are unreadable.
17. Resolve pull-to-search vs future pull-to-refresh gesture ownership (`screens/home_screen.dart:180-189`).
18. Wire `updateVoiceDuration` → `VoiceRecordingContent` (fix `Duration.zero` at `pandly_adaptive_dock.dart:184`) + mic-permission-denied state.

### P2 — Polish / pre-launch hardening

19. Decide RTL scope; if yes: mirror audit of all `Row`s, adopt `Directionality`-aware squircle borders everywhere, add ar locale.
20. Tablet/landscape layouts (feed ≥ 600 dp two-pane; chat bubble `maxWidth` responsive instead of hardcoded 300).
21. Overflow pill tap → "todas las reacciones" sheet (existing TODO `post_footer.dart:255-256`) incl. its loading/empty states.
22. Standardize Lottie `errorBuilder` fallback (tiny static emoji glyph) across `ReactionPill`, `_OverflowPill`, `_CircularAddPill`, picker grid.
23. Deleted-post / blocked-author tombstone states for `PostCard`; report-flow error states for header ⋯ menu (`post_card.dart:36-38` stubs).
24. Bootstrap sequence: splash → warmup progress → content, with warmup-failure degradation (shader warmup already fails soft at `shader_warmup_service.dart:56`).

---

### Audit method note
Findings derive from exhaustive grep sweeps (`errorBuilder|ErrorWidget|catch|Exception`, `shimmer|skeleton|placeholder`, `isEmpty|connectivity|offline`, `maxLines|ellipsis`, `RTL|Orientation`) followed by full reads of every feature screen, the dock stack, and all `post/` widgets. Line numbers refer to current working tree.
