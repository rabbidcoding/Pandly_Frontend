# PANDLY ΩUX IMPLEMENTATION PLAN — WAVE K
## From Audit to Executable Engineering Roadmap

| | |
|---|---|
| **Document ID** | PANDLY-OMEGA-PLAN-K1 |
| **Date** | 2026-08-25 |
| **Authority** | Executes `PANDLY_OMEGA_UX_MASTER_VERDICT.md` (supreme) + `PANDLY_ADVERSARIAL_REVIEW.md` (incorporated). Backlog source: canonical registry UX-001…UX-030 only. Motion work governed by `CANVAS_MOTION_PRODUCT_CONTRACT.md` (BINDING, tests T1–T14). |
| **Strategy** | Master Verdict §6 **Option A** — fix-and-launch social app as a staged, community-fenced beta with pre-committed pivot triggers leading to Option B |
| **Architecture ruling** | X-03 binding: **IndexedStack body-switch inside HomeScreen; wiring AppShell as root is prohibited** |
| **Baseline device** | Xiaomi Redmi 12C (MT6769 · Mali-G52 MC2 · 60 Hz · Android Go-class RAM) |
| **Pace assumption** | One senior Flutter engineer ("solo-dev"); every estimate is engineer-days at that pace |

---

## 0. HOW TO READ THIS DOCUMENT

An engineer starts Phase 0 tomorrow from this document alone. Each phase has: scope (mapped to UX IDs), a concrete work breakdown with file paths, an exit gate, and an effort range. Section 3 maps all 30 registry issues; §4 gives the dependency graph and critical path; §5 prices the phases; §6 lists what can kill the schedule; §7 defines "beta-ready" measurably.

Two standing rules from the audit program apply throughout:

1. **Registry-only backlog.** Any task not traceable to a UX-ID or a phase exit criterion is out of scope until beta. The wave recommendation tables are *not* a backlog (Adversarial Review §3 warns a naive concatenation is ~35–40% duplicate).
2. **Wave H is binding wherever it speaks.** A motion PR that regresses T1–T14 or violates the spring/ticker ban-lists does not merge, regardless of phase pressure.

---

## 1. GUIDING CONSTRAINTS (NON-NEGOTIABLES)

| # | Constraint | Operational meaning |
|---|---|---|
| C1 | **License: AGPL-3.0 + Pandly Inc. commercial posture** | Repo stays AGPL-3.0. No proprietary backend code may leak into `lib/`. The AGPL §13 network-copyleft question for the planned backend is escalated to Pandly Inc. **before backend contracts are drafted** (milestone M-AGPL, end of Phase 2). In-app "Acerca de / Licencias" screen ships in Phase 4. Third-party IP assets are doubly prohibited (store terms + AGPL redistribution). |
| C2 | **Redmi 12C is the floor, not the stretch goal** | Every feature must hold Wave H budgets B1–B7 on this device: idle CPU <5%, 0 raster frames at rest, <2%/h battery drain, 0 repeating tickers on resting screens, ≤1 licensed ambient loop app-wide. If a feature cannot hold the budget on the 12C, it does not ship. |
| C3 | **Mock-data-first; backend later** | All data flows through a repository seam (`PostRepository`, `CircleRepository`, `RoomRepository`) with mock implementations backed by `shared_preferences`. Zero backend packages in `pubspec.yaml` during Phases 0–3. The feed seam (UX-017) must land **before** any backend exists, per Red Team threat #6 — retrofit after launch is a rewrite. |
| C4 | **Spanish UI, 6-language l10n scaffold** | Spanish is the product language of record. Every user-visible string is authored into ARBs at build time, never hardcoded: `lib/l10n/app_es.arb` (+ en, es-MX, pt, pt-BR, de, fr — the 6 companions). Current state to repair: 7 `supportedLocales` but only 5 generated classes — `app_pt.arb`/`app_pt_BR.arb` are missing and get created in Phase 2. New state strings (errors/empty/loading) land in the same PR as their components (States Audit P0-7). |
| C5 | **The existing 54-test suite stays green** | `flutter test` passes at every merge: `test/widget_test.dart`, `test/adaptive_dock_test.dart`, `test/design_system_test.dart`, 10 files under `test/regression/` (`cross_wave_omega123`, `glass_sensor_omega2_closure`, `canvas_motion_golden_omega2`, `shared_inertial_omega2`, `inertial_settling_omega2`, `image_decode_bounds_omega3`, `dock_rebuild_scope_opt002`, `dock_lifecycle_opt005`, `pull_pill_insets_opt003_opt004`, `gif_badge_opt001`), 3 under `test/design_system/`. Golden regeneration happens **in the same PR** as the change that breaks them (Contract §4.2 caveat); a golden diff without a migration-table line = review rejection. |
| C6 | **Truthfulness over polish** | No fake success states anywhere (J3 lesson). If a feature isn't real, it's either wired honestly or visibly disabled with a localized label — never animated into pretending. |
| C7 | **Fenced beta only** | No public/global launch in this roadmap. Beta = one geo/community fence, seeded communities ≥500 users each, with Red Team kill criteria pre-committed as measurement gates (§ Phase 5 checklist). |

---

## 2. PHASE STRUCTURE

### PHASE 0 — LEGAL DEFUSE *(days · starts immediately)*

> Verdict precondition order step 1: UX-019 is rank #1 of the revised top-20 because it costs almost nothing and blocks everything.

**Scope:** UX-019.

**Work breakdown:**

1. **Purge infringing assets from repo entirely** (exit criterion is zero infringing bytes *in repo*, not just out of bundle):
   - `assets/Post_Mockups/`: delete `rabbid_coding_profile.jpg`, `rabbid_meme_1.jpg`, `rabbid_meme_2.jpg`, `rabbid_meme_3.jpg`, `angry_bird_listening.jpg`, `loona_profile.jpg`, `lolbit_profile.jpg`, `meme_lolbit.jpg`, `miss_head.jpg`, `miss_head_2.jpg`, `miss_heed_gato_fanart.jpg`, `pomni_profile.jpg` (Rabbids/Ubisoft · Rovio · VivziePop/Hazbin · FNAF/Cawthon · Villainous-CN · TADC).
   - Treat provenance-unknown files as guilty too: `aura_poderosa_profile.jpg`, `charlie_profile.jpg`, `femboy_ven_pa_aca.jpg`, `gato_estrella.jpg`, `pink_post.jpg` are replaced along with the rest — the whole directory goes.
   - Repo-root strays never caught by the wave audits: delete `Rabbids.jpg`, `Rosa.jpg` (provenance unknown), and `wrong_way_racer.riv` (7.9 MB Rive sample, unlicensed redistribution risk even though W9 confirms it doesn't ship).
2. **Replace with original art:** commission/generate ~8 original-character images (OC panda-cast variants, flat original illustrations) into `assets/Feed_Seed/`; update `mockPosts` references in `lib/features/home/data/post_models.dart` (:125 const list, :132 gender symbol, :135+ MX-Spanish copy) to point at the new set.
3. **pubspec hygiene:** remove the `- assets/Post_Mockups/` entry (line 59). While touching the file: do **not** add `assets/Games_Rive/` — it stays unbundled (W9) and is deleted with `.riv` above.
4. **CI asset ban-list so this class of defect cannot recur:** new `scripts/check_asset_banlist.dart` (run in CI before every merge): SHA-256 hash set of every purged file + filename pattern blocklist (`rabbid_*`, `*angry_bird*`, `loona_*`, `lolbit_*`, `miss_head*`, `miss_heed*`, `pomni_*`, `*.riv` outside allowlist); scans `assets/**`, repo root image/media files, and the resolved pubspec asset list. Fails the build on any hit. Wire it into the same CI step as the future `check_motion_contract.dart`.
5. **Record the legal posture note** in `docs/LEGAL_ASSET_PROVENANCE.md`: every bundled asset gets a one-line origin/license row. This file becomes the seed of the Phase 4 licenses screen.

**Exit criteria:**
- `git grep -il "rabbid\|loona\|lolbit\|miss_head\|miss_heed\|pomni\|angry_bird"` returns nothing anywhere in the repo.
- `sha256sum` of every remaining bundled asset is absent from the ban-list; `check_asset_banlist.dart` exits 0.
- App builds and all 54 tests pass with the replacement art rendering in `mockPosts`.
- Effort: **O 1d / R 2d / P 4d** (pessimistic case = provenance research on ambiguous files).

---

### PHASE 1 — MAKE THE APP REAL *(weeks · the existential repairs)*

> Verdict precondition steps 2–3: UX-002/003/004/010 first (weeks 1–3), then the UX-017 feed seam before any backend. This phase converts the prototype into an honest single-user product.

**Scope:** UX-002, UX-003, UX-004, UX-007, UX-008, UX-009, UX-010, UX-017, UX-023, UX-025, UX-026, UX-029, UX-030 (+ UX-020 folded into UX-003).

#### 1.1 Navigation is real (UX-002) — do first

- In `lib/features/home/presentation/screens/home_screen.dart`: switch the scaffold body on `_dockController.selectedIndex` using an `IndexedStack` mounting the four existing screens — Home content (current body), `ExploreScreen`, `ChatScreen`, `ProfileScreen` (all present and working under `lib/features/*/presentation/screens/`). Per X-03: **do not import `app_shell.dart` anywhere.**
- Reset transient state on tab change: close composer mode, dismiss search overlay, unfocus `_dockController.focusNode` (prevents the keyboard-lifts-dock-over-modal class of bug migrating across tabs).
- Preserve dock morph behavior: composer mode continues to own the dock regardless of tab (the best transition in the product survives intact).
- **Delete dead code** (X-11 — delete first, transfer findings second): `lib/app_shell.dart` (~430 lines incl. wrong case-2 mapping at :83–84), `lib/features/home/presentation/widgets/pandly_bottom_navigation.dart`, `home_top_toolbar.dart`, `panda_hero.dart`, `quick_action_card.dart` (zero usages, verified by Adversarial Review W8). Transfer any live finding that cited these files (e.g., opaque-shadow *pattern*) onto the live `ActiveDestinationLens` inventory **before** deleting. Remove the empty `lib/features/javascript_lab/` tree.
- New test `test/navigation/dock_navigation_test.dart`: tap each destination → assert the correct screen's key finder is visible; assert only one dock exists in the tree; assert composer state resets across switches.

#### 1.2 Global truthfulness foundation (UX-010) — same week, cheap

- In `lib/main.dart`: install `FlutterError.onError` + `ErrorWidget.builder` → branded `ErrorStateView` (dark glass, never the gray/yellow grid), plus a debug log hook. This protects brand during the churn of everything that follows.
- New test `test/states/error_surface_test.dart`: throw in a build → branded view renders; no red boxes in release profile.

#### 1.3 Overlay & gesture coherence (UX-007, UX-026, UX-030)

- Create `lib/shared/widgets/overlay_coordinator.dart`: a single owner for z-order of {search overlay, emoji sheet, attachment overlay, utility deck} over {dock}; rules: search renders **above** dock; sheets call `FocusManager.unfocus()` before opening (fixes keyboard-lifting-dock and emoji-sheet-behind-keyboard); dedupe the Hero tag `'pandly-profile-avatar-hero'` (`profile_status_header.dart:56` vs `attachment_control_center_overlay.dart:1061`) — rename the overlay instance; add `PopScope` to every pushed overlay (grep today: zero).
- Fix the draft race (UX-026): generation-counter guard in the close/openComposer delayed closures (250 ms window wipes restored draft) in `AdaptiveDockController` / composer content.
- Gesture ownership (UX-030): pull-to-search claims the vertical drag only when scroll position == 0 AND fling velocity below threshold; document the reserved pull-to-refresh lane for post-beta in the same comment block (`screens/home_screen.dart:180–189`).

#### 1.4 Dead taps wire-or-disable (UX-003, + UX-020 share folded in)

Inventory (all currently `() {}` or null callbacks): surprise cards ×3 (`pandly_surprise_cards_deck.dart` callbacks never passed — instantiated bare at `screens/home_screen.dart:224`), rooms ×5 (`popular_posts_section.dart` bento), circles + ver-todos (`popular_circles_section.dart:249` — null callback, total failure per W3), post header/menu/comments/view-all (`post_card.dart:37–46`), GIF/messages/groups/notifications dock affordances.

Rule: **wire to a minimal-but-honest stub or disable with a localized label.** Minimal detail sheets count:
- Post action sheet (⋯ menu): copy-link (real), share (system share sheet via existing deps-free `Share`-style stub — local only pre-backend), report placeholder (Phase 4 mounts the real flow into this exact sheet — leave the seam).
- Circle tap → circle detail bottom sheet (name, member avatars, join button persisted via 1.5). Room/surprise card tap → room detail sheet with join. Post header tap → profile stub route. Comments/view-all → 1.6.
- New test `test/deadtaps/no_silent_taps_test.dart`: pump Home, walk the registered interactive finder list, assert every tappable either navigates/opens or shows its disabled label (no-op assertion via tracker callback).

#### 1.5 Persistence primitives (UX-023)

- Add `shared_preferences` to `pubspec.yaml` (first new dependency of the whole plan — deliberately the cheapest persistence primitive, consistent with C3).
- Create `lib/core/storage/local_store.dart` (thin async wrapper) + Riverpod providers: `reactionsByPost`, `joinedCircles`, `joinedRooms`, `composerDraft`, `publishedPosts`, `feedShuffleSeed(date)`. Reactions toggle-off survives restart; joins survive restart; drafts survive process death; published posts prepend to the feed via 1.7.
- Test `test/persistence/local_store_test.dart`: round-trip every key; date-seeded shuffle is stable within a day and differs across days.

#### 1.6 Comment journey (UX-008)

- Guard fix in `lib/features/home/presentation/widgets/post/top_comments_card.dart:60–63`: render "Sé el primero en comentar" empty state when `totalComments == 0` (localized — C4), keep the `== 1` special case, pluralize otherwise.
- Comments bottom sheet from 💬 pill and "Ver N comentarios": list `demoTopComments`, optimistic input box appending locally, persisted via 1.5. Reply/thread display minimal (flat + @mention prefix) — full threading is post-beta.
- Test `test/comments/comments_sheet_test.dart`: 0-case, 1-case, n-case strings; optimistic append visible without network.

#### 1.7 Truthful create loop (UX-004) — the trust repair

- Replace the fake pipeline at `screens/home_screen.dart:438–441` (600 ms delay → unconditional success → discard): send now runs `PostComposerController.submit()` → format auto-detect via the **existing** `detectPostFormat` → persist via 1.5 → prepend to feed through the repository seam (1.8) → navigate/announce insertion.
- Render the existing-but-dead `ComposerSubmissionState.error` branch: shake + toast + draft retention (enum and motion tokens already exist per States Audit P0-1). Simulate failure path deterministically in tests.
- Add the missing template/format picker step (text / sticker / photo-placeholder): three honest options; anything not implemented yet is visibly disabled with a localized "Pronto" chip — never faked (C6).
- Test `test/composer/truthful_send_test.dart`: send → post appears at feed head → relaunch test harness → post still there (persistence); error injection → error UI + draft preserved.

#### 1.8 Feed seam (UX-017) — lands before any backend byte

- Convert the eager `Column` of `const mockPosts` loop (`screens/home_screen.dart:250`) to `ListView.builder` + slivers-aware scaffold; verify decode bounds stay within the existing `image_decode_bounds_omega3_test.dart` limits when posts carry images.
- Define `lib/features/home/domain/repositories.dart`: abstract `PostRepository` (watch/add/react/comment), `CircleRepository`, `RoomRepository`; implement `MockPostRepository` backed by 1.5. Timestamps field added to the post model now (relative-time renderer), so backend payloads slot in unchanged.
- Test `test/feed/feed_repository_test.dart`: builder virtualization (100 items, only visible children built), repository round-trip.

#### 1.9 Search returns results (UX-009)

- Client-side debounce filter (200 ms) over posts (title/body/author), circles, rooms from the repositories; results render under the existing pull-search bar using the overlay coordinator z-rules; explicit result / no-results / error states (states package arrives Phase 2 — interim: simple localized text states, upgraded in place later).
- Test `test/search/search_filter_test.dart`: query hit/miss/empty/debounce.

#### 1.10 Voice honesty (UX-025) + Lottie safety (UX-029)

- Voice: pass `onVoiceStart` from HomeScreen (currently only `onSend`/`onVoiceCancel` are passed — V24), drive `updateVoiceDuration` into `VoiceRecordingContent` (kills the `Duration.zero` lie at `pandly_adaptive_dock.dart:184`), make the drag-cancel label truthful (cancel only past threshold, else release-to-send), add mic-permission-denied state. If the decision instead is "no voice at beta," the entire voice affordance is removed, not hidden — decide at phase start, no half-states.
- Lottie `errorBuilder` parity on reaction pills, overflow pill, circular pills, picker cells (matches sticker family pattern) — kills the release red-box risk (UX-029).

**Phase 1 exit criteria (all must hold):**
1. Every dock destination shows a different, correct screen; `app_shell.dart` and the four orphan widgets are deleted; exactly one dock exists.
2. Zero silent tap targets on Home (automated test proves it).
3. Send produces a persistent post; killing and relaunching the app preserves posts, reactions, joins, drafts.
4. "Ver 0 comentarios" impossible; comments sheet functional.
5. Search returns real filtered results.
6. Global crash surface branded; no raw red boxes reachable in profile build smoke.
7. All 54 legacy tests + new Phase 1 suites green.
8. Effort: **O 12d / R 18d / P 28d**.

---

### PHASE 2 — DESIGN SYSTEM UNIFICATION *(weeks · stop the 2× tax)*

**Scope:** UX-001, UX-011, UX-024, UX-027 (+ Constitution amendments mandated by X-02).

#### 2.1 Single token source (UX-001) — sequenced per X-06, scoped per W1/W10

Reality check driving the sequence: **all 10 files importing `design_system/colors` are dead code** (AppShell, legacy home, chat, explore, profile, bento, dock, theme); the live tree is 100% core-palette across ~20 live files. Migration is therefore DS-port → flip live files → delete core:

1. **Port missing tokens into DS** (`design_system/colors/pandly_colors.dart`): `oledBase`→`graphiteMist`, `oledSurfacePrimary`→`softGraphite`, `oledSurfaceSecondary`→`slateGlass`, `intenseRed`→`redPandaEmber`, `luminousRed`→`emberGlow`, `activeOrangeRed`→`softFurOrange` (Constitution Appendix A mapping). Resolve radii conflicts to DS values (compact 16, standard 20, large 24 — Appendix A resolution table). Fix font-name mismatch `'ABCDiatype'` vs `'Diatype'` (`core/theme/pandly_typography.dart:16` vs `design_system/typography/pandly_typography.dart:17`).
2. **Mount the full ThemeData from DS** (`design_system/theme/`) replacing `core/theme/pandly_theme.dart` in `main.dart:43`.
3. **Flip the ~20 live-file imports** core→DS (mechanical, one PR per subsystem: home widgets, post/*, dock, shared/widgets).
4. **Delete `lib/core/theme/`** except `pandly_spacing.dart`, which becomes a pure re-export of the DS spacing module (keeps the 7 existing `PandlySpacing.*` call sites valid while honoring P11's "re-exports only" rule).
5. **Amend the Constitution** (X-02 obligation): replace the AppShell exemplar (P8) with the HomeScreen dock-morph; reverse/correct the color-import example and the mutedGray contrast math (W2: 4.73:1 passes AA); restate P12's spring budget citing Wave H's ambient-license model; adopt the 6-step type ramp against P15's stale "3 levels".

Guardrails: run `dart run scripts/check_tokens.dart` (new CI grep: zero `Color(0x…)` literals outside `design_system/colors/`, zero `BorderRadius.circular(` in features, zero imports of deleted paths). Golden tests regenerate in-PR. The 54-test suite is the regression net — expect `pandly_sticker_golden_test.dart` and dock tests to need regeneration, never deletion.

Test: `test/design_system/single_source_test.dart` — import-graph walk asserting no file under `lib/` (outside design_system) defines color/radius/typography constants.

#### 2.2 States package (UX-011) — per States Audit contract, weeks 1–2 of this phase (X-10 ordering)

Create `lib/design_system/states/`:
- `GlassSkeleton` (shimmer matching glass fill/border tokens; factories `.post()`, `.circleCard()`, `.chatBubble()`)
- `EmptyStateView(icon/sticker, title, body, cta)` — used immediately by comments-empty, search-empty, profile-empty
- `ErrorStateView(retry)` — retrofits the Phase 1 interim states
- `OfflineBanner` (M6 connectivity edge-trigger — the banner is interaction-born, Contract-compliant)
- sealed `AsyncState<T>` (idle/loading/content/error/offlineStale) + `AsyncBuilder`
- Retrofit points: feed (replace bare loop remnants), chat empty + delivery states, sections skeletons (`PopularPostsSection`, `PopularCirclesSection`, `BannerCarousel`), `AssetImageSafe` gains placeholderWidget + cross-fade (defines the CDN-swap constructor contract now).
- Every string these components render goes into ARBs **in the same PR** (C4), including the previously nonexistent error/offline vocabulary (V21: currently zero hits).

#### 2.3 Spring consolidation (Contract §4) — 13 sets → 4 presets + 1 exception

- Rename in `lib/core/motion/pandly_motion.dart`: `pillTravelSpring`→`travel` (P2), `dockMorphSpring`→`morph` (P3), `pressFeedbackSpring`→`press` (P1), `jellySpring`→`jelly` (P4) — frozen values exactly as Contract §4.1.
- Migrate per the §4.2 table (reaction_pill→P2 + velocity seed 2.0; chips→P2; tabs→P2; sticker pressables→P4; tilt-return→P1; reducedSpring→P1+tier-gate; inertial ODE→`withDampingRatio(mass:1, stiffness:676, ratio:0.86)` documented exception). Regenerate affected goldens same-PR (C5 rule).
- Usage sweep per §4.3 (button=P1, moves=P2, resizes=P3, squashes=P4). Inline `SpringDescription(` construction outside `pandly_motion.dart` + the two allowed files is now banned (CI lands Phase 3, convention starts here).

#### 2.4 Filter consolidation (UX-027)

Three stacked systems (feed tabs, category chips, room filter pills) → one: `FeedFilterController` owns {tab, category, room} as a single selection model consumed by the repositories' query method; delete the two redundant filter surfaces. Ride-along: localize the dock/pull-pill strings if not already done in Phase 1 rebuilds (UX-024 completion).

**Phase 2 exit criteria:**
1. `grep -r "Color(0x" lib/features/ lib/shared/` → 0 hits; `lib/core/theme/` contains only the spacing re-export; both token greps in CI.
2. Exactly 4 spring presets + sensor exception; golden diffs all accounted for in the migration table.
3. States package adopted at ≥5 surfaces; zero spinner-vs-glass clashes (`CircularProgressIndicator` replaced by glass spinner incl. `voice_send_button.dart:31`).
4. ARBs contain the complete string inventory incl. errors/empty/offline; pt/pt-BR ARBs exist and generate.
5. All tests green (54 + accumulated).
6. **Milestone M-AGPL:** the AGPL/backend licensing memo goes to Pandly Inc. now — before any Phase-4 schema or backend contract drafting (Verdict §6 precondition).
7. Effort: **O 9d / R 13d / P 20d**.

---

### PHASE 3 — MOTION & PERFORMANCE COMPLIANCE *(weeks · Wave H execution)*

> Wave H Appendix A order, executed against the now-stable screens of Phases 1–2. Nothing here is design work; it is enforcement of an already-binding contract.

**Scope:** UX-005, UX-015, UX-006 (+ infrastructure for T1–T14).

#### 3.1 Week-1 KILL list (Contract §1.1)

- A2: delete the auto-spawn drop-wave branch (`_spawnDropWave`/`_nextDropAt`, canvas background :71–89).
- A4/A5: delete both infinite `repeat()` calls (`popular_posts_section.dart:591/:706`); badges become static dot+alpha; a single 600 ms pulse fires only on live↔offline transition (M3).
- A9: delete `_autoTimer`/`_startAutoAdvance` (`banner_carousel.dart:43–52`); carousel purely gesture-driven. Build **no pause controls** (X-05 — the feature is killed, not tamed).
- Canvas ambient mode stays dead (W6/X-01); file survives only as the opt-in `PandlyCanvasScene` revival path requiring a winning §2.2 Justify-or-Die proposal.

#### 3.2 Enforcement infrastructure

- `TickerRegistry` (debug static registry): `PandlyMotion.controller(vsync, repeating:)` factory wrapper; repeating controllers require an ambient-license key from the §3.2e allowlist `{active_destination_lens.dart (A3)}` or throw in debug builds.
- `test/regression/idle_ticker_budget_test.dart` exactly per Contract §5.5: 10 s unpumped → `transientCallbacks` empty, `TickerRegistry.repeatingCount == 0`, `InertialOpticsController.debugSharedRefCount == 0`. Runs on every PR [T2].
- `scripts/check_motion_contract.dart` [T13]: fails on `.repeat(` outside `{active_destination_lens.dart}`; on `Timer.periodic` under `features/|design_system/`; on inline `SpringDescription(` outside the three allowlisted files; plus the Phase 0 asset ban-list invocation.
- Nightly device probe: single physical Redmi 12C + scheduled job (per Adversarial Review §5.2 — a farm is overkill at team size 1): 60 s `dumpsys gfxinfo` + `top` asserting B1/B2/B3; deltas posted to a simple dashboard file.

#### 3.3 GATE instrumentation

- A3 breathing lens (`active_destination_lens.dart:128`): license conditions = tier FULL ∧ no drag ∧ VisibilityDetector ≥0.15 ∧ shell interaction within 30 s; else `.stop()` + breathScale pinned to 1.0 [T7].
- A7 sensor chain (`inertial_optics_controller.dart:75–149`): `gameInterval→uiInterval` while tilting, →`normal` (5 Hz) once settled; consumers move off whole-subtree `setState` to `ValueListenableBuilder` scoping (`active_destination_lens.dart:145–149`, `pandly_sticker_material.dart:79–83`).
- A8 Rive hero: VisibilityDetector wrap, pause <0.15, poster-frame advance(0) at REDUCED, unload at MINIMAL.
- A10 emoji picker grid: all cells static frame 0; exactly the pressed cell animates during press; controllers stopped on sheet close.
- A11 attachment overlay Lottie: scene-scoped KEEP, `animate:false` at MINIMAL.
- Scene-exit revocation everywhere: ≤250 ms pause on invisibility/backgrounding [T12].

#### 3.4 Reduce-motion ladder (UX-015)

Implement `lib/core/motion/motion_tier.dart` verbatim per Contract §6.1–6.2 (`MotionTier.full/reduced/minimal`, resolution order battery-saver → low-battery → user setting → background; `MediaQuery.disableAnimationsOf` honored globally). Degradation ladder table applied across springs (≤250 ms cap at REDUCED; opacity-only at MINIMAL), blur halving/flat-fill, sensor unsubscribe, poster frames. Reduce-motion never removes state information (static red LIVE dot survives) [T9, T10].

#### 3.5 Emoji slimming (UX-006) — −40.6 MB APK

Per Contract §7.2, adapted to mock-first reality:
1. Bundle shrinks to 9 Lottie files (heart `Emoji_150` + 8 default reaction-pill emojis, ≤400 KB); `pubspec.yaml` emoji declaration updated accordingly.
2. The manifest strategy is built **against a local mock first**: ship `assets/emoji_manifest.json` (same schema as the future `GET /assets/v1/emoji/manifest.json`: `{version, files:[{id, sha256, bytes}]}`) served in-debug from the repo; swap the URL constant when the backend lands. The client pipeline (fetch → sha256 verify → LRU cache cap 20 MB → WiFi-preferred batch prefetch of trending 48 throttled 2 files/s → cellular only for directly-tapped single files) is backend-agnostic from day one.
3. Picker grid: paginated 5×4, placeholder shimmer cells, lazy composition per visible page, evict on page dispose; fallback chain ends in native monochrome glyph outlines offline [T11].

#### 3.6 Acceptance run

Full T1–T14 green on the Redmi 12C (first complete run; repeated at Phase 5 sign-off). Frame-budget spot-checks per §5.4 (build <8 ms p99, layout <4, paint <4).

**Phase 3 exit criteria:** scorecard §1.3 achieved (≤1 active ambient loop, 0 continuous tickers at rest, 0 periodic timers in UI layer, 13→4 spring sets); B1–B7 measured green; T1–T14 green; APK ≤ 25 MB; all tests green. Effort: **O 10d / R 15d / P 24d**.

---

### PHASE 4 — SAFETY MINIMUM *(weeks · blocks ANY public build)*

> Verdict precondition step 4: UX-018 safety stubs + age gate before ANY public build. Trust Audit's economics argument governs sequencing: age-band fields cost ~a week of schema work now vs the most expensive migration in consumer software later — 10% of retrofit cost. Stranger mechanics (Meet/Voice/Bottle/live rooms) stay **deferred**, per the T&S/Red-Team/X-08 consensus.

**Scope:** UX-018 (client-side minimum) + contracts groundwork.

1. **Age gate** (Trust P0-1): neutral DOB collector at first run, under-13 hard block, age band stored immutably-ish in `local_store.dart`; band drives defaults. Fields `ageBand`, `dobVerifiedAt` defined on the actor schema doc now.
2. **Universal report flow** (Trust P0-2): `ReportFlowSheet` mounted on EVERY content node — post ⋯ menu (Phase 1 left the seam), comment long-press, profile, circle, room, message — reason taxonomy (spam · acoso · contenido sexual · autolesión · menores · otro) with child-safety fast path surfacing crisis resources immediately. Payload schema `{targetType, targetId, reasonCode, freeText, reporterAgeBand}` written into the backend-contract draft (mock-submitted to local store pre-backend).
3. **Block/Mute** (Trust P0-3): per-author block/mute from post header menu + report sheet; synchronously hides content client-side; propagation semantics documented in the contract draft.
4. **ToS + Privacy Policy + Community Guidelines acceptance** (Trust P0-5): versioned acceptance at first run; documents authored (ES source of record + EN translation).
5. **Teen defaults** (Trust P0-7): Safe Mode ON, private-leaning visibility default, DM floors — client-enforced flags keyed off age band.
6. **Crisis resources** (Trust P0-10): static screen (línea de la vida / local equivalents per locale) linked from report flow + settings + profile. Near-zero cost, non-negotiable optics.
7. **Deletion/export** (Trust P0-9): in-app account-data reset + local JSON export (GDPR Arts. 15/17/20 client-side shape); server endpoint spec'd in contract draft.
8. **CSAM ingest slot** (Trust P0-6, rescoped per Adversarial Review §5.3.6): API-slot schema only — client-side hash matching is not implementable; NCMEC reporting runbook drafted; accountable T&S owner named (a person, even if it's the founder wearing the hat).
9. **Profanity/slur client filter** (Trust P0-4, multilingual es/en/pt/de/fr wordlists) applied to composer + comments input.
10. **Licenses screen**: "Acerca de / Licencias" listing AGPL-3.0 obligations + OSS notices (C1; closes the gap no wave noticed).

**Phase 4 exit criteria:** a fresh install cannot reach the feed without passing age gate + ToS acceptance; every content node exposes report; block/mute demonstrably hides content; crisis resources reachable in ≤2 taps from anywhere content is produced; contract-draft schemas (age bands, report payload, block propagation, enforcement events) committed to `docs/contracts/`; all tests green. Effort: **O 6d / R 9d / P 14d**.

---

### PHASE 5 — BETA GATE *(weeks · polish + proof)*

> Verdict precondition step 5: fenced beta launch with pre-committed gates. Three workstreams: accessibility quick-wins, pixel craft S1 subset, journey completion — then the launch checklist.

**5.1 Accessibility quick-wins subset** (UX-012, UX-014, UX-016 — UX-013 stays P2/out of beta per demotions):

- **Semantics pass** (W4-corrected scope: pattern exists in dock/sticker families, 19 calls/8 files — template it): `Semantics(button/label/state)` on posts, reaction pills, chips, tabs, cards, images alt-text. Not "≥95 automated score" (no such harness — Adversarial Review §5.3.5); the measurable proxy is: every interactive widget on Home/Explore/Chat/Profile exposes name+role via a semantics dump test (`test/a11y/semantics_coverage_test.dart` walks finders and asserts labels).
- **Touch targets** (X-09/X-12 standard: 24dp AA minimum + 44dp slop where layout allows): slop-expansion on the four named widgets — `ReactionPill`, `_CircularAddPill`/`_CircularCommentsPill`, circle join button, ver-comentarios link. Do NOT resize the dense cluster; do NOT blanket-convert GestureDetector→InkWell (would destroy spring pressables — §5.2).
- **Contrast — measure first** (W2/W7 mandate): script `scripts/check_contrast.dart` recomputes WCAG ratios from token values; remediate only measured failures (glass borders ~1.8:1 and sub-10px functional type are confirmed-real survivors); retire sub-10px functional type.

**5.2 Pixel Craft S1 fixes on live surfaces only** (UX-028 S1 subset; full batch is post-beta):

From the corrected inventory (W8 — the dead-widget rows are gone):
- Chats tab icon pair — outline icon for BOTH states at `screens/home_screen.dart:65–66` → distinct active/inactive.
- Nested-corner rule in the surprise deck (inner = outer − padding).
- Shared `formatCompactCount(int)` formatter with the M branch (three formatters → one; fixes the S1-at-scale counter bug).
- Opaque-shadow pattern audited across the live `ActiveDestinationLens` inventory (pattern transferred from the deleted orphan in Phase 1).
- Gutter alignment 12-vs-16 reconciliation.

**5.3 Journey J3 creation loop — completed, not just truthful**

J3 exits "Broken (lies)" only when the full arc works: + → dock morph → template/format picker → compose (text + detected format) → send → post at feed head → react to own post → comment on own post → persists to Day 2. Re-walk per Wave G method; target ≥6/10 (baseline: broken).

**5.4 Fenced beta launch checklist** (tied to Red Team kill criteria, adopted verbatim as pre-commitments):

- [ ] Phase 0–4 exit criteria re-verified on release build.
- [ ] Full T1–T14 green run on Redmi 12C, release profile.
- [ ] All journeys re-walked and scored; every in-scope journey ≥6/10 (§7 DoD).
- [ ] Kill-criteria instrumentation live (even manual): D7/D10/D30 cohort tracking for seeded users; the 90-day loop clock start-date recorded (loop = post→react→notify→return; notify remains client-affordance-only until UX-021 unblocks).
- [ ] Fence definition: one city/community set; ≥500 seeded users per seeded community; OC-first framing (no fandom-gravity positioning — Red Team threat #8).
- [ ] Moderation runway: T&S owner named; escalation channel tested end-to-end with a synthetic report; projected moderation cost modeled (<$0.05/DAU tripwire).
- [ ] Pre-committed pivots recorded in `docs/PIVOT_TRIGGERS.md`: two seeded launches with D7<10% or D30<4% → execute pivot B; loop not shippable in 90 days of decision → reassess as design team; CSAE-adjacent incident or moderation cost >$0.05/DAU → stranger-mechanics stay permanently behind the maturity line; 2 IP takedowns in core categories → OC-universe repositioning; CAC > 6-month contribution margin by month 4 → stop paid UA.
- [ ] Store listing assets + Data Safety form content drafted (declared gap — Verdict §4 out-of-scope list — minimum viable version, not full commissioning).
- [ ] Forced-upgrade decision recorded for `Upgrade.json` (ship dormant kill-switch config fetch or explicitly defer, in writing).

Effort: **O 7d / R 10d / P 16d**.

---

## 3. PER-ISSUE MAPPING (canonical registry UX-001…UX-030)

Effort: S ≤1d · M ≤1wk · L >1wk (registry definitions). Owner-role = hat worn by the solo dev. Acceptance column: T# = Wave H acceptance test; named tests are new suites defined in this plan; B# = Wave H budget rows.

| ID | Issue (deduplicated) | Phase | Owner-role | Effort | Dependencies | Acceptance |
|---|---|---|---|---|---|---|
| UX-019 | Third-party IP assets purge + CI hash ban-list | **P0** | Legal/Ops eng | S | none | `check_asset_banlist.dart` exit 0; grep clean |
| UX-002 | Dock navigation real; IndexedStack; delete AppShell + orphans | **P1** | Flutter eng | M | UX-019 | `test/navigation/dock_navigation_test.dart` |
| UX-010 | Global crash/error surfaces | **P1** | Flutter eng | S | none | `test/states/error_surface_test.dart` |
| UX-007 | Overlay coordinator: PopScope, z-order, Hero dedupe, unfocus rules | **P1** | Flutter eng | M | UX-002 | `test/overlays/overlay_coordinator_test.dart` |
| UX-003 | 15+ dead taps wired-or-disabled (+ UX-020 share sheet) | **P1** | Flutter eng | M | UX-002 | `test/deadtaps/no_silent_taps_test.dart` |
| UX-004 | Truthful create loop (detectPostFormat reuse, error branch) | **P1** | Flutter eng | M | UX-023 (partial) | `test/composer/truthful_send_test.dart`; J3 ≥6/10 |
| UX-025 | Voice wire-or-remove; Duration.zero fix; mic-denied state | **P1** | Flutter eng | S | UX-002 | `test/voice/voice_honesty_test.dart` |
| UX-008 | Comment journey: 0-comments guard + sheet + optimistic input | **P1** | Flutter eng | S–M | UX-002, UX-023 | `test/comments/comments_sheet_test.dart` |
| UX-009 | Search returns client-filtered results + states | **P1** | Flutter eng | S | UX-002 | `test/search/search_filter_test.dart` |
| UX-017 | Feed seam: ListView.builder + PostRepository + timestamps | **P1** | Flutter eng | M | UX-002 | `test/feed/feed_repository_test.dart`; decode bounds test holds |
| UX-023 | shared_preferences persistence (reactions/joins/drafts/posts/shuffle) | **P1** | Flutter eng | S–M | none | `test/persistence/local_store_test.dart` |
| UX-026 | Draft race generation-counter fix | **P1** | Flutter eng | S | UX-004 | covered in `truthful_send_test.dart` |
| UX-029 | Lottie errorBuilder parity on pills/picker | **P1** | Flutter eng | S | none | `test/states/lottie_fallback_test.dart` |
| UX-030 | Pull-to-search ownership rule | **P1** | Flutter eng | S | UX-007 | covered in `overlay_coordinator_test.dart` |
| UX-001 | Token unification: port→mount→flip 20 files→delete core/theme | **P2** | Design eng | L | P1 stable | `test/design_system/single_source_test.dart` + 54 green |
| UX-011 | States package: GlassSkeleton/EmptyStateView/ErrorStateView/AsyncState | **P2** | Design eng | M | UX-010 | `test/states/states_package_test.dart` |
| UX-024 | Localize dock/pill strings; author state strings into 7-locale ARBs | **P2** | Design eng | S | rides 2.2 | ARB completeness grep + pt/pt-BR generation |
| UX-027 | Three filter systems → FeedFilterController | **P2** | Flutter eng | M | UX-017 | `test/feed/filter_controller_test.dart` |
| UX-005 | Idle-animation KILL list (A2, A4, A5, A9) + gating | **P3** | Perf eng | M | P1/P2 stable | **T1, T2, T3, T6, T7, T13** |
| UX-015 | MotionTier reduce-motion ladder (§6) | **P3** | Perf eng | M | UX-005 infra | **T9, T10** |
| UX-006 | Emoji slimming: 9 bundled + manifest + LRU cache (−40.6 MB) | **P3** | Perf eng | L | UX-005 infra | **T11**; APK ≤ 25 MB |
| — | TickerRegistry + CI scripts + nightly device probe (infra) | **P3** | Perf eng | M | UX-005 | **T2, T13**; B1–B7 dashboards |
| — | Spring consolidation 13→4 (Contract §4) — executed here per plan §2.3 | **P2/P3 boundary** | Perf eng | M | UX-001 | **T4, T13, T14**; goldens regenerated in-PR |
| UX-018 | Safety baseline: age gate, report flow, block/mute, ToS, teen defaults, crisis resources, deletion/export, CSAM slot, profanity filter, licenses screen | **P4** | T&S eng | M–L | UX-003 seam, M-AGPL | `test/safety/report_flow_test.dart`, `test/safety/age_gate_test.dart`; fresh-install walkthrough |
| UX-012 | Screen-reader semantics pass on live surfaces | **P5** | A11y eng | M | P2 tokens final | `test/a11y/semantics_coverage_test.dart` |
| UX-016 | Touch-target slop expansion (4 named widgets, 24dp AA + 44dp slop) | **P5** | A11y eng | S | none | `test/a11y/touch_targets_test.dart` |
| UX-014 | Contrast remediation — recompute-first (script-gated) | **P5** | A11y eng | M | UX-001 | `scripts/check_contrast.dart` report + fixes |
| UX-028 | Pixel craft S1 subset on live surfaces (icon pair, nested radii, formatter, shadow pattern, gutter) | **P5** | Design eng | S–M (subset) | UX-001 | golden diffs + formatter unit test |
| UX-021 | Push notifications/retention loops — **backend-blocked**; badge affordance priming only | **post-beta backlog** | Product eng | L | backend + M-AGPL | n/a (documented blocked) |
| UX-022 | Character creation / role switching — **demoted P1→parked** behind product-loop decision (X-08) | **pivot-gated** | Product eng | L | loop metrics | n/a (Option-B candidate) |
| UX-013 | Keyboard/focus support — P2 touch-first deferral (stand) | **out of beta scope** | — | M–L | web/desktop decision | n/a |

---

## 4. DEPENDENCY GRAPH

```
P0: UX-019 ──────────────┐  (hours; everything else waits)
                         ▼
P1: UX-002 (IndexedStack + deletions)
 ├──► UX-007 overlays ──► UX-030 gesture ownership
 ├──► UX-003 dead taps ──┬──► UX-020 share sheet
 │                       └──► P4 report-flow mount point
 ├──► UX-009 search ─────────────► (P2 upgrade to states pkg)
 ├──► UX-010 crash surfaces ──► UX-011 states package (P2)
 └──► UX-004 create ──┬── requires UX-023 persistence
                      └── requires UX-017 feed seam
          UX-023 ────► feeds 004/008/017
P1 EXIT ─────┬────────────────────────────
             ▼
P2: UX-001 tokens ──► spring presets rename (§2.3) ──► UX-028 S1 fixes (P5)
  ├──► UX-011 states ──► retrofit P1 interim states
  ├──► UX-024 l10n backfill (with components)
  ├──► UX-027 filters (needs UX-017 query seam)
  └──► M-AGPL board memo (non-code milestone)
P2 EXIT ─────┬────────────────────────────
             ▼
P3: KILL list ──► TickerRegistry + CI ──► GATE instrumentation ──► MotionTier ladder
                                   └────────► UX-006 emoji pipeline ──► T1–T14 run #1
P3 EXIT ─────┬────────────────────────────
             ▼
P4: UX-018 safety minimum ── (needs UX-003 seams; M-AGPL answered before contract freeze)
P4 EXIT ─────┬────────────────────────────
             ▼
P5: UX-012/016/014 a11y quick-wins ──► UX-028 subset ──► J3 completion ──► T-run #2 ──► BETA CHECKLIST
```

**Critical path to beta (longest chained dependency):**

> **UX-019 → UX-002 → UX-003 ∥ UX-023 → UX-004 → UX-017 → UX-001 (tokens) → spring/TickerRegistry infra → GATE instrumentation → T-run → UX-018 age gate + report flow → a11y quick-wins → journey rewalk → fenced launch.**

Slack analysis: UX-011, UX-024, UX-027, UX-006 have float and can slide within their phases without moving the beta date; **nothing on the critical path may slip without moving the launch**. Two hard external dependencies sit ON the critical path's flank and must be started early precisely because they are not engineering: **M-AGPL** (before Phase 4 contract freeze) and **T&S owner naming** (before Phase 4 exit).

Parallelization notes for a >1-person future: UX-018 (P4) is fully independent of P3 and can overlap it; a11y quick-wins (P5.1) can start once P2 token freeze lands. At strict solo pace they serialize.

---

## 5. EFFORT ESTIMATES (engineer-days, solo pace)

| Phase | Scope headline | Optimistic | Realistic | Pessimistic | Dominant risk driver |
|---|---|---:|---:|---:|---|
| P0 Legal defuse | Purge + replace art + ban-list CI | 1 | 2 | 4 | provenance ambiguity |
| P1 Make the app real | Nav, dead taps, truthful loop, persistence, feed seam, search, overlays, voice, comments | 12 | 18 | 28 | IndexedStack refactor regressions; stub-scope creep on UX-003 |
| P2 DS unification | Tokens, ThemeData flip, 20-file migration, states package, springs, filters | 9 | 13 | 20 | golden churn; latent core-palette assumptions in tests |
| P3 Motion/perf | Kills, registry+CI, gates, ladder, emoji pipeline, T-run #1 | 10 | 15 | 24 | device-lab setup friction; emoji cache edge cases |
| P4 Safety minimum | Age gate, reports, block/mute, docs, schemas, licenses screen | 6 | 9 | 14 | legal-document authoring time |
| P5 Beta gate | A11y subset, pixel S1, J3, checklist, T-run #2, journey rewalk | 7 | 10 | 16 | contrast remediation surprises; journey scoring disputes |
| **Total** | | **45 d (~9 wk)** | **67 d (~13–14 wk)** | **106 d (~21 wk)** | |

Calendar guidance: realistic case ≈ **one quarter**, matching the Master Verdict's "recoverable within one quarter" claim. Contingency rule: if Phase 1 closes beyond day 22, cut UX-027 and the UX-028 subset from the beta (they are the designated float) — never cut P4 safety or the T-runs.

Excluded from estimates (explicitly): the real backend loop (separate track, starts after M-AGPL + UX-017; 90-day kill-clock begins at the *decision*, not at beta), push notifications (UX-021, backend-blocked), character system (UX-022, pivot-gated), auth/onboarding design (declared coverage gap — minimum viable age-gate + ToS only in this plan), localization QA/RTL, tablet/landscape.

---

## 6. RISK REGISTER

| # | Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|---|
| R1 | **Token unification breaks the 54-test suite** (goldens frozen against core palette; dock tests assert colors) | High | Medium | Sequence flips one subsystem per PR; regenerate goldens in-PR (C5); keep `pandly_spacing.dart` as re-export so spacing call sites never break; run full suite per PR, never batch migrations |
| R2 | **IndexedStack refactor regresses overlays/composer** (keyboard insets, dock morph, Hero tags were tuned against the single-screen world) | Medium-High | High | Land UX-007 coordinator *immediately after* the switch, before UX-003 builds on top; keep composer mode global (tab-independent); extend `adaptive_dock_test.dart` + `dock_lifecycle_opt005_test.dart` with tab-switch cases rather than bypassing them |
| R3 | **Stub-scope creep on UX-003** ("minimal detail sheets" become full feature builds) | High | Schedule | Hard rule: a stub is one sheet, existing data, ≤150 lines; anything more is post-beta backlog; enforced in review by the `no_silent_taps_test` contract — wire-or-disable, nothing richer |
| R4 | **Mock-first drift into accidental backend** (ad-hoc HTTP calls, Firebase sneak-in violating C3/M-AGPL) | Medium | High (legal) | Repository interfaces are the ONLY data doorway; CI grep forbids `http`/`firebase`/`supabase` imports outside a single allowlisted future file; M-AGPL memo due before any contract drafting |
| R5 | **Emoji pipeline complexity explodes** (LRU eviction bugs, cache poisoning, offline UX gaps on Go-class storage) | Medium | Medium | Mock-manifest first; cap logic property-tested (`test/emoji/cache_lru_test.dart`: synthetic overflow enforces 20 MB — mirrors T11); fallback glyph path is the release-safe default if the pipeline slips — shipping with 9 bundled emojis alone is an acceptable degraded state |
| R6 | **Nightly device probe rot** (single physical 12C dies, job silently stops failing) | Medium | Medium | Probe failure = red build, absence of run also red (heartbeat assertion); accept manual weekly T-runs as fallback per §5.2 pragmatism |
| R7 | **Safety minimum feels "good enough to skip"** under schedule pressure in P4 | Low | Fatal | It is a named exit gate, not a recommendation: no public build without age gate + reports (Verdict precondition 4); the checklist in P5.4 makes the gate auditable |
| R8 | **Contrast recomputation invalidates planned fixes** (W2/W7 showed the audit tables mislabel pairs) | Medium | Low | Measure-first script ships before any contrast PR; only measured failures consume effort; worst case is a smaller P5.1 than planned — upside risk |
| R9 | **Solo-dev keyperson risk** across a 13-week chain | Medium | High | Every phase exit leaves the repo green + documented; `docs/contracts/` and this plan are sufficient for handoff; the pivot triggers protect the org even if the person changes |
| R10 | **Golden-test culture conflicts with motion migration** (§4.2 caveat vs C5) | Medium | Low | Already codified: golden diff without a §4.2 migration-table line = review rejection; table lives in the PR description template |

---

## 7. DEFINITION OF DONE (whole roadmap — beta-ready)

The beta launches only when **every** item below is checked. Numbers are thresholds, not aspirations.

**Legal**
- [ ] Zero third-party/IP bytes in repo (Phase 0 exit re-verified on release branch); ban-list CI enforcing continuously.
- [ ] AGPL board decision recorded; license posture documented; in-app licenses screen shipped.

**Function (verdict gates)**
- [ ] All three existential issues closed: navigation navigates (4 destinations, 1 dock), creation is true (persist + render + survive relaunch), IP purged.
- [ ] Zero silent tap targets (automated); "Ver 0 comentarios" impossible; search returns results; voice is wired-or-absent.
- [ ] Posts, reactions, joins, comments, drafts persist across process death (Day-2 delta exists).

**Architecture**
- [ ] Feed renders via `ListView.builder` through `PostRepository`; backend could be introduced without UI-layer rewrite (the seam is exercised by mock swap in tests).
- [ ] Single token source: `lib/core/theme/` deleted except spacing re-export; token CI greps green; 4 spring presets + 1 sensor exception, zero inline constructions.

**Performance (Wave H, Redmi 12C, release profile)**
- [ ] Full green T1–T14 run within the last 14 days.
- [ ] Budgets holding: idle CPU <5% (B1), 0 frames at rest (B2), <2%/h drain (B3), 0 repeating tickers at rest (B4), ≤1 licensed ambient loop (B5), sensor refcount 0 at rest (B6), 0 periodic UI timers (B7).
- [ ] APK ≤ 25 MB (from ≈62 MB; emoji slimming −40.6 MB net of additions).

**Safety**
- [ ] Fresh install cannot reach content without age gate + versioned ToS acceptance.
- [ ] Report flow reachable on every content node with child-safety fast path; block/mute hides content synchronously; teen defaults active by age band.
- [ ] Crisis resources ≤2 taps from any content-production surface.
- [ ] Backend-contract schemas committed (ageBand, report payload, block propagation, enforcement events, CSAM ingest slot); T&S owner named; escalation channel tested with a synthetic report.

**Accessibility (beta subset, per corrected scopes)**
- [ ] Semantics name+role coverage on 100% of interactive widgets across the four screens (semantics dump test green).
- [ ] Touch targets ≥24dp AA everywhere, 44dp slop on the four named dense widgets.
- [ ] Contrast fixes applied where the recomputation shows failure; zero functional type below 10px.

**Quality nets**
- [ ] `flutter test` fully green: the original 54 + every suite named in this plan (~15 new files), zero skips.
- [ ] Release-profile smoke on Redmi 12C: cold start → feed → all four tabs → create → react → comment → background → resume, no crash, no red box, budgets held.

**Journeys (Wave G method, re-walked on the release build)**
- [ ] Every in-scope journey scores **≥6/10**: J1 first-launch, J2 consumption, J3 creation, J5 circle discovery, J7 chat, J8 reactions, J9 search, J10 profile. (J4 connection, J6 live rooms, J11 return-with-others remain backend-gated and are excluded from the beta gate — documented, not hidden.)
- [ ] J3 specifically: median time-to-published-post <90 s in self-testing, no fictional states anywhere in the arc.

**Beta governance**
- [ ] Fence defined (one city/community set, ≥500 seeds each); D7/D10/D30 instrumentation live; 90-day loop clock dated.
- [ ] Pivot triggers signed and stored in `docs/PIVOT_TRIGGERS.md` (retention, loop-deadline, safety-cost, legal, economics).
- [ ] Store listing draft + Data Safety form content prepared.

---

## SIGN-OFF

| Role | Name | Decision |
|---|---|---|
| Engineering (executor) | | ☐ |
| Product owner | | ☐ |
| Design lead | | ☐ |

*This plan inherits the amendment rules of its sources: deviations from Wave H require a written addendum with a passing T-run; deviations from phase exit criteria require a documented verdict-level exception. Where this plan and the Master Verdict disagree, the Verdict prevails.*

— ΩUX Implementation Plan, WAVE K, 2026-08-25
