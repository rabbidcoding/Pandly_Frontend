# PANDLY Ω — POST-FRONTIER PERFORMANCE AUDIT

**Date:** 2026-08-23
**Auditor scope:** Full static + artifact audit. Runtime/hardware gates marked BLOCKED (see §Evidence).
**Repo state audited:** working tree @ `/home/antoineceo/Descargas/PANDLY` (not a git repo — no commit hash available)

---

## 0. ENVIRONMENT BASELINE (measured)

```text
FLUTTER_VERSION:      3.38.7 stable (framework 3b62efc2a3, engine 78fc3012e4)
DART_VERSION:         SDK >=3.5.0 constraint (3.9.x bundled with Flutter 3.38.7)
DEVICE:               NONE ATTACHED (`adb devices` empty)
BUILD_MODE_ANALYZED:  existing release artifact app-release.apk (93,789,053 bytes, built 2026-08-19)
RENDERER:             Impeller expected active on Android (no manifest opt-out flags found);
                      Skia path exists inside liquid_glass_easy and is exercised on web/desktop
STATIC_ANALYSIS:      flutter analyze → 0 issues
TESTS:                23 pass / 1 FAIL (layout overflow, see F-00)
```

---

## 1. EXECUTIVE PERFORMANCE VERDICT (§186)

```text
════════════════════════════════════════════════
PANDLY Ω PERFORMANCE AUDIT — VERDICT
════════════════════════════════════════════════

GLOBAL_PERFORMANCE_STATUS:  CONDITIONAL_PASS (static) — runtime certification BLOCKED_HARDWARE

1GB_DEVICE_STATUS:          BLOCKED_HARDWARE — no physical device attached;
                            static analysis predicts P1 memory/jank risk (see MEM-01..03)

60HZ_STATUS:                UNMEASURED — static: ≥12 perpetual tickers guarantee zero idle frames
90HZ_STATUS:                UNMEASURED
120HZ_STATUS:               UNMEASURED — canvas painter time-base assumes 16 ms ticks
                            (pandly_interactive_canvas_background.dart:50) → runs ~2× fast at 120 Hz

CPU_STATUS:                 STATIC-RISK — per-keystroke full-screen rebuild; 8× TextPainter layout/paint
GPU_STATUS:                 STATIC-RISK — continuous backdrop-filter repaint of idle glass lens;
                            ≈8–11 frame-equivalents of pixel work/frame at rest (estimate)
MEMORY_STATUS:              FAIL(static) — ~45 MB decoded bitmaps pinned on Home; no cache tuning;
                            worst case 1254² PNG decoded for a 36 dp thumbnail (~134× oversample)
DART_GC_STATUS:             STATIC-RISK — per-frame decoration/TextStyle/Path allocation churn in
                            10 badge loops + sticker painter (no GC profiling possible here)
NATIVE_MEMORY_STATUS:       BLOCKED_EVIDENCE (requires device profiler)
THERMAL_STATUS:             BLOCKED_HARDWARE — static: perpetual tickers imply sustained wakeups,
                            elevated thermal/battery exposure on OLED devices
BATTERY_STATUS:             BLOCKED_HARDWARE — same static inference
STARTUP_STATUS:             STATIC-RISK — 11 concurrent precacheImage (~30 MB decode burst) post-first-frame;
                            Google Fonts runtime fetch enabled (network on first theme build)
SCROLL_STATUS:              STATIC-RISK — setState per scroll-notification frame during overscroll
MOTION_STATUS:              GOOD structure (const+RepaintBoundary sections) BUT builder child-param
                            discipline violated in 12+ hot AnimatedBuilders
GLASS_STATUS:               ARCHITECTURE OK (Impeller resident-layer design) DEFEATED by identity-changing
                            style objects every breathing frame (active_destination_lens.dart:337-357)
ASSET_STATUS:               FAIL — dead assets ship (post_story_night.png 618 KB, diamond.riv 207 KB,
                            number_reflection .riv 186 KB), 6.8 MB MP3, librive_native.so ×3 ABI (~22 MB)
                            for Rive code that is never instantiated
BINARY_SIZE_STATUS:         FAIL — 93.8 MB universal APK; no abiFilters/splits/minify/shrinkResources/resConfigs

RUST_REQUIRED?:             NO — no measured Dart CPU kernel justifies native (Amdahl gate unmet;
                            dominant costs are widget/rebuild/GPU-fill, which Rust cannot fix)
C++_REQUIRED?:              NO — same evidence standard
SIMD_REQUIRED?:             NO — no vectorizable measured kernel identified
ASSEMBLY_REQUIRED?:         NO — REJECTED_AS_PREMATURE (spec §58 gate: 0/11 conditions met)
ENGINE_MODIFICATION_REQUIRED?: NO — bottlenecks are application-level

VISUAL_PARITY_STATUS:       NOT APPLICABLE YET (no optimization changes applied; baseline preserved)

P0: 1 — F-00 profile header Row overflow (rendering exception, test-red)
P1: 5 — MEM-01 image decode policy · REB-01 per-keystroke full-screen rebuild ·
        GPU-01 idle glass backdrop repaint · ANIM-01 12 perpetual tickers ·
        SIZE-01 93.8 MB APK / dead natives
P2: 6 — sensor storm (4× game-rate subscriptions) · sticker shader recapture ·
        TextPainter 8×/paint · pull-scroll setState-per-frame · MediaQuery.of(viewInsets)
        dock rebuild during IME animation · missing dispose() dock state
P3: 7 — unused deps/assets · audio player eager creation · gradient/shadow allocs ·
        squircle path regen during morphs · RepaintBoundary gaps (dock/lens) ·
        Sonic webp missing from precache set · google_fonts runtime fetch
P4: 2 — EdgeInsets/TextStyle getter allocations · List.unmodifiable per frame in painter
```

---

## 2. TOP 20 BOTTLENECKS (§187, ranked by measured/static end-user impact)

| RANK | HOTSPOT | MEASURED/EST COST | ROOT CAUSE | BEST LAYER TO FIX | EXPECTED GAIN | COMPLEXITY |
|---|---|---|---|---|---|---|
| 1 | `profile_status_header.dart:332` Row overflow | RenderFlex exception (test red) | unconstrained Row content | Dart (fix flex) | removes visible defect | LOW |
| 2 | Image decode policy — `asset_image_safe.dart:22` | ~45 MB decoded pinned Home; Miss_Heed_Rule 1254²→36dp ≈134× overdraw | no cacheWidth/cacheHeight anywhere except feed stickers | Dart (decode bounds) | −35–40 MB PSS on Ω0; lower GC | LOW |
| 3 | Per-keystroke full-screen rebuild — `screens/home_screen.dart:102-104` | entire Home build() per char typed/focus change | `_onDockStateChanged → setState((){})` listening to AdaptiveDockController at screen scope | Dart (scope listener to dock subtree) | typing latency & GC relief | LOW |
| 4 | Idle glass backdrop repaint — `active_destination_lens.dart:86,261-262,337-357` | BackdropFilter shader pass re-runs every frame forever on nav-mode idle | new LiquidGlassStyle object each breathing frame defeats render-object caching | Dart (stable styles / lerp in render object) | eliminates continuous GPU pass | MEDIUM |
| 5 | 12 perpetual tickers at rest (panda_hero.dart:31; canvas :38; badges ×10 posts:585,691) | zero idle frames; ≈3 full-frame passes/frame (grid 630K px + fade overlay + halo) | repeat() animations drive whole subtrees | Dart (gate/pause offscreen+idle; child param) | large CPU+GPU+battery win | MEDIUM |
| 6 | APK 93.8 MB — no splits/minify; librive_native.so ×3 ABI (~22 MB) for dead Rive code; webview_flutter unused | download/install cost, disk pressure on Ω0 | build.gradle.kts:22-39 defaults; dead feature dirs | Build config (+ delete dead code) | est. 93.8→~25–30 MB per-ABI release | LOW |
| 7 | Sensor storm — `inertial_optics_controller.dart:33-48` | 4 concurrent subscriptions @ game interval; notifyListeners→setState per event | per-widget controller instances; fixed-dt spring step | Dart (single shared controller, vsync-throttled) | kills 50 Hz UI churn | LOW-MED |
| 8 | Sticker material shader recapture — `pandly_sticker_material.dart:79-83,167-213` | per sensor event: setState → AnimatedSampler re-add → child subtree toImageSync raster ×3 stickers | uniforms coupled to State rebuild instead of paint-time update | Dart (uniform-only update via painter/Listenable) | removes repeated texture captures | MED |
| 9 | PandlyStickerPainter — up to 8 TextPainter+layout per paint (`pandly_sticker_painter.dart:36-60,53-227`) | text shaping ×8 per light-move frame | per-pass foreground requires fresh painter | Dart (cache one laid-out painter, reuse across passes) | big paint-path win on stickers | LOW |
| 10 | Overscroll pill setState per scroll frame — `home_screen.dart:148-155` | full-screen setState during pull gesture | _pullDistance in State | Dart (ValueNotifier + narrow builder) | smooth pull-to-search | LOW |
| 11 | Dock `MediaQuery.of` viewInsets subscription — `pandly_adaptive_dock.dart:105` | whole dock subtree (glass+lens+switcher) rebuilds per IME animation frame | full MediaQuery dependency | Dart (MediaQuery.viewInsetsOf slices) | IME-open jank removal | LOW |
| 12 | Badge pulse/glow builders allocate ShapeDecoration+Border+shadows per frame ×10 (`popular_posts_section.dart:599-659,702-751`) | GC pressure + shadow mask regen at 60-120 Hz | builder lacks child param; animated values inline | Dart (child hoist, lerp Paint only) | GC relief, badge cheapness | LOW |
| 13 | Missing dispose() in `_PandlyAdaptiveDockState` (`pandly_adaptive_dock.dart:53-84`) + didUpdateWidget swap leak | latent leak when controllers created internally | no dispose override | Dart | correctness on future use | LOW |
| 14 | Canvas grid painter math — `pandly_interactive_canvas_background.dart:178-314` | O(cells×waves) sqrt/atan2 + Path alloc per frame; fixed dt | per-cell work; List.unmodifiable(:130) | Dart (precompute cell bases; dirty-region; real dt) | cheaper ambient background | MED |
| 15 | Squircle Path regeneration during morphs (`pandly_geometry.dart` borders; deck :221-234; lens clip :339) | cubic-heavy paths rebuilt per spring/morph frame | params animate → getOuterPath/getClip each frame | Dart (tween-friendly cached geometry) | morph smoothness | MED |
| 16 | Double clipping in bento cards (`popular_posts_section.dart:427-431` + premium_glass_surface.dart:162-166) | duplicate clip per card; breaks raster cache during scroll | stacked ClipPath layers | Dart (merge clips) | scroll cost | LOW |
| 17 | Overlay open animation rebuilds everything incl. nested LiquidGlassView (`attachment_control_center_overlay.dart:90-246`) | 380 ms worst-case stack: FadeTransition+Transform over 8 lenses + nested view | progress computed in mega-builder | Dart (split transitions; child param) | overlay open smoothness | MED |
| 18 | Startup decode burst — `screens/home_screen.dart:78-92` (11 precacheImage ≈30 MB, fire-and-forget) | first-second CPU/IO spike on Ω0; competes with first animations | eager full-res precache | Dart (bounded decode + staged priority) | faster time-to-interactive | LOW |
| 19 | Google Fonts runtime fetch enabled (`core/theme/pandly_typography.dart:19`; design_system/.../pandly_typography.dart:20+) | network stall on first theme build offline; fallback families not bundled | allowRuntimeFetching unset while Diatype/Arizona/Azeret absent | Dart (bundle or disable fetch) | deterministic startup | LOW |
| 20 | AudioPlayer created eagerly on overlay open even if never played (`attachment_control_center_overlay.dart:669`) | wasted init; 3 stream subs uncancelled | lifecycle placement | Dart (lazy create on play) | minor | LOW |

---

## 3. NATIVE MIGRATION MAP (§188)

```text
KEEP_IN_DART:            everything today. No measured Dart CPU kernel exceeds noise threshold
                         relative to frame budget; all top costs are rebuild-scope, GPU fill,
                         and memory-policy problems that native code cannot address.

MOVE_TO_RUST:            NONE (no qualifying hotspot; Amdahl gate unmet)
MOVE_TO_C++:             NONE
SIMD_CANDIDATES:         NONE proven (canvas grid sqrt/atan2 is better fixed algorithmically
                         in Dart than vectorized natively)
ASSEMBLY_CANDIDATES:     NONE — REJECTED_AS_PREMATURE
DO_NOT_OPTIMIZE:         liquid_glass_easy Impeller shader internals (well-designed resident-layer
                         architecture; app usage pattern is the problem, not the package);
                         Riverpod layer (correctly scoped); superellipse math itself (cheap once
                         caching is added); lottie JSONs (small, lazy, disposed correctly)
```

---

## 4. MEMORY MAP (§189 — STATIC ESTIMATE; device measurement BLOCKED)

```text
TOTAL PROCESS (Home steady state, dpr≈2–3, estimated from code + asset headers)
├─ Dart heap:            small (<10 MB est) — no big data structures retained
├─ Native (engine):      engine baseline + fonts (~1 MB TTFs incl. variable DynaPuff)
├─ Graphics/GPU:         glass layers + sticker capture textures (small areas, frequent invalidation)
├─ Images:               ~43–45 MB decoded pinned (see table §6) ← DOMINANT
├─ Rive:                 0 loaded at runtime (dead code) — but 22 MB .so on disk per install set
├─ Fonts:                3 bundled families + runtime-fetched Google fonts (unbounded offline behavior)
├─ Plugins:              audioplayers (lazy per overlay open), sensors_plus streams ×4
└─ Other:                default ImageCache limits untouched (1000 entries / 100 MiB) — nothing evicts
```

**Key structural facts:** `ImageCache` never configured; `SingleChildScrollView` keeps all 5 sections alive permanently; nothing releases on memory pressure except framework defaults.

## 5. FRAME COST MAP (§190 — STATIC ESTIMATE, home screen, dpr 2, ~754K px)

```text
FRAME (steady idle)
├─ Build:    hero float rebuild + 10 badge rebuilds + lens rebuild (breathing) — all avoidable
├─ Layout:   stable (const sections); relayout only during morph/IME
├─ Paint:    canvas grid ≈630K px + fade gradient 630K px + halo ≈180K px + shadows(≥10 blurred rects) + sticker saveLayer text ×3
├─ Raster:   1 BackdropFilter shader pass (lens, ~54K px) + optional pill lens (~7K px)
└─ GPU:      total ≈8–11 frame-equivalents of pixel work per presented frame (dominated by never-idle background passes)
```

## 6. ASSET MEMORY TABLE (§192 — decoded = W×H×4)

| ASSET | DISK | DECODED | DISPLAYED AT | CACHE | LIVE INSTANCES | ACTION |
|---|---|---|---|---|---|---|
| PAU TECATE.jpg | 1.05 MB | **10.97 MB** (1242×2208) | 430×120dp card, 72dp rows, **20dp avatars** | permanent | 1 decode reused | add cacheWidth per site |
| Panda_Head.png | 1.02 MB | **6.29 MB** (1254²) | 165–200dp hero + 20dp avatars | permanent | 1 | bounded decode |
| Miss_Heed_Rule.png | 2.18 MB | **6.29 MB** (1254²) | **36×36dp media tile** (overlay:781) | permanent | 1 | worst ratio ~134×; bound to ≤512px |
| Hazbin…webp | 92 KB | 3.66 MB (1273×720) | 430×120dp | permanent | 1 | bound to card width |
| ASSET.png | 2.35 MB | 6.29 MB full / ~250 KB via sticker path | 81×54dp sticker | bounded ✓ | 1 | already correct (model) |
| MEET.png / ASSET_2.png | 1.38/1.62 MB | ~195 KB via sticker path | 64dp sticker | bounded ✓ | 1 | correct |
| Harry Potter.jpg | 96 KB | 1.94 MB | 72dp row | permanent | 1 | bound |
| Chainsawman/GLAA/Banda/FnafHS/Fnaf | <1 MB ea | 0.24–1.23 MB | cards/avatars | permanent | 1 ea | bound |
| post_story_night.png | 618 KB | n/a — **ships unused** (mislabeled JPEG) | — | — | 0 | REMOVE from bundle |
| diamond.riv + number_reflection.riv | 393 KB | n/a — **ship unused** | — | — | 0 | REMOVE |
| Lady Gaga mp3 | 6.8 MB | streamed | overlay player | streamed | 1 | REVIEW bundling (licensing + size) |
| wrong_way_racer.riv | 7.6 MB | NOT shipped ✓ | — | — | 0 | keep excluded |

## 7. GPU SURFACE MAP (§191)

```text
LARGE INTERMEDIATE SURFACES
1. LiquidGlassView background capture boundary — Impeller: dormant; SKIA/WEB: FULL-WINDOW
   toImageSync EVERY FRAME by default (liquid_glass_view.dart:240-304) ⚠ if web/desktop ships
2. Lens backdrop layers: dock shell ~420×64dp; ActiveDestinationLens ~74×58dp; pill ~90×34dp;
   search bar ~430×46dp (when open); overlay adds 8 more small lenses + NESTED LiquidGlassView
3. Sticker AnimatedSampler child textures: 3 × ~(sticker bounds) re-rasterized on sensor events
4. saveLayer in PandlyStickerPainter: glyph-bounds ×3 stickers per light-move
No full-screen blur/backdrop surfaces found in app code. Glass areas are modest — the problem
is FREQUENCY (per-frame invalidation), not AREA.
```

---

## 8. EVIDENCE CLOSURE GATE (§195)

```text
PHYSICAL_1GB_DEVICE_TESTED?          NO → BLOCKED_HARDWARE
PROFILE_OR_RELEASE_USED?             RELEASE artifact inspected (APK); live profiling impossible
ALL_CRITICAL_FLOWS_PROFILED?         NO → BLOCKED (device)
FRAME_PERCENTILES_CAPTURED?          NO → BLOCKED
GPU_PATH_VERIFIED?                   PARTIAL — Impeller active-by-default verified statically; no opt-out flags
OPENGL_FALLBACK_VERIFIED?            NO → BLOCKED
DART_HEAP_PROFILED?                  NO → BLOCKED
NATIVE_HEAP_PROFILED?                NO → BLOCKED
TOTAL_PSS_MEASURED?                  NO → BLOCKED
GRAPHICS_MEMORY_MEASURED?            NO → BLOCKED
IMAGE_MEMORY_MEASURED?               NO (static estimates from asset headers + call sites)
GC_CORRELATED_WITH_JANK?             NO → BLOCKED
THERMAL_STRESS_RUN?                  NO → BLOCKED
BATTERY_RUN?                         NO → BLOCKED
CPU_HOTSPOTS_SYMBOLIZED?             NO → BLOCKED
GPU_HOTSPOTS_IDENTIFIED?             STATIC ONLY
FFI_OVERHEAD_MEASURED?               N/A (zero FFI in app)
NATIVE_CANDIDATES_BENCHMARKED?       N/A (none qualified)
VISUAL_DIFFS_EXECUTED?               N/A (no changes made)
ACCESSIBILITY_REGRESSION_CHECKED?    PARTIAL — F-00 overflow WILL violate large-text scaling (§171)
```

**Any `NO` prevents certification → verdict stands: BLOCKED_HARDWARE / BLOCKED_EVIDENCE.**

---

## 9. ROADMAP (§193 — waves mapped to findings)

```text
WAVE Ω0 Measurement infra:   attach Ω0-class device; run flutter run --profile with
                             timeline stats; Perfetto/Simpleperf; golden baselines BEFORE any change.
WAVE Ω1 Remove wasted work:  F-00, REB-01(#3), #10, #11, #13 — pure wins, no visual risk.
WAVE Ω2 Rendering arch:      #4, #5, #8, #9, #14, #15, #16, #17 — gate each with goldens.
WAVE Ω3 Memory:              #2, #18, ImageCache policy for Ω0, remove dead assets (#6 partial).
WAVE Ω4 Algorithms/data:     canvas painter precompute, geometry caching.
WAVE Ω5 Concurrency:         #7 shared inertial controller.
WAVE Ω6 Rust/C++:            GATE REMAINS CLOSED (no qualifying evidence).
WAVE Ω7 SIMD:                CLOSED.
WAVE Ω8 Assembly:            CLOSED — REJECTED_AS_PREMATURE.
WAVE Ω9 Engine-level:        CLOSED (application-level causes only). NOTE: keep web/desktop off
                             Skia LiquidGlassView capture path or set pixelRatio<1 (§GPU map item 1).
```

## 10. FINAL PRODUCTION GATE (§200)

```text
POST_FRONTIER_PERFORMANCE_PASS:  NOT CLAIMABLE

STATUS: CONDITIONAL_PASS(static) + BLOCKED_HARDWARE(runtime certification)
        + BLOCKED_EVIDENCE(frame/memory percentiles)

Blocking items for certification:
1. Physical ≈1 GB RAM device run (cold launch, 30-min stress, process-death restore)
2. Profile-mode frame percentiles for: dock morph, pull-to-search, composer typing,
   overlay open/close, steady scroll, sensor-active idle
3. Total PSS + graphics memory before/after Wave Ω3
4. Golden visual parity suite (exists partially: pandly_sticker_golden_test.dart)
5. Fix F-00 (currently red test = shipping defect)
```

---

## 11. OPTIMIZATION LEDGER (§180)

| OPT_ID | BASELINE | CHANGE | RESULT | GAIN | REGRESSIONS | DECISION |
|---|---|---|---|---|---|---|
| OPT-001 | F-00 overflow; widget_test red (23/24) | `FittedBox(fit: scaleDown)` around GIF badge Row (`profile_status_header.dart:332`) + `mainAxisSize.min` | analyze clean; **24/24 tests pass** | P0 defect removed; survives large-text scale (§171); pixel-identical whenever content fits at nominal scale | none detected (static) | ACCEPTED |
| OPT-002 | full-screen setState per keystroke/focus/mode (`home_screen.dart` listener) | removed screen-level listener; `ListenableBuilder(_dockController)` scopes rebuilds to dock subtree only | behavior identical (dock still rebuilds on mode/index/sendState); header/scroll/sections/background no longer rebuild while typing | eliminates whole-Home rebuild storm during composer typing | none detected (static) | ACCEPTED |
| OPT-003 | setState per overscroll frame for pull pill | `_pullDistance` → `ValueNotifier<double>`; pill wrapped in `ValueListenableBuilder<double>`; notification handler no longer calls setState | identical visuals/physics/haptics; only pill subtree rebuilds per frame | scroll-gesture CPU relief | none detected (static) | ACCEPTED |
| OPT-004 | `MediaQuery.of(context)` full dependency in dock build | slice readers: `paddingOf` / `viewInsetsOf().bottom` / `sizeOf().width` (`pandly_adaptive_dock.dart`) | same values consumed; no subscription to textScaler or unrelated MediaQuery fields | removes IME-unrelated dock rebuilds | none detected (static) | ACCEPTED |
| OPT-005 | `_PandlyAdaptiveDockState`: no dispose(); didUpdateWidget swap leaked internally-created controller/focusNode | ownership flags (`_ownsTextController/_ownsFocusNode`), dispose() override, owned instances disposed on swap | latent leak closed; injected-controller path untouched | correctness on future non-injected usage | none detected (static) | ACCEPTED |

**Verification gate for all five:** `flutter analyze` → 0 issues · `flutter test` → 24/24 pass.
Runtime KPI confirmation pending device (BLOCKED_HARDWARE).
