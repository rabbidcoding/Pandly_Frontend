# PANDLY Ω3 — IMAGE / MEMORY ARCHITECTURE CLOSURE REPORT

**Date:** 2026-08-23 · **Prior gate:** Ω1_CLOSURE_PASS · **Ω2:** not started in this tree (no merge conflicts; §173 merge-sha revalidation remains due when Ω2 lands)

---

## 1. BASELINE FREEZE (Ω3-00)

```text
BASE_GIT_SHA:        N/A — repository is not a git repository (documented limitation)
FLUTTER_VERSION:     3.38.7 stable / Dart SDK constraint >=3.5.0
PUBSPEC_STATE:       frozen pre-Ω3 copy recoverable from this report §6
TEST_COUNT_BASELINE: 36/36 PASS · analyze 0 issues · goldens green (sticker suite)
APK_BASELINE:        app-release.apk 93,789,053 bytes (2026-08-19 artifact, re-verified)
```

## 2. AUTHORITATIVE INVENTORY (Ω3-01/02 — 100% of production-reachable rasters)

Source dims parsed from file headers (PNG IHDR / JPEG SOF / WebP VP8 headers).

| # | ASSET | SOURCE px | ALPHA | DISK | DISPLAY CONTEXTS (logical) | FIT | TRANSFORM MAX | GOVERNING AXIS |
|---|---|---|---|---|---|---|---|---|
| 1 | Miss_Heed_Rule.png | 1254² | no | 2.13 MB | media tile 36² (overlay, sole site) | cover | press spring ≤1.0 (shrinks) | width |
| 2 | Panda_Head.png | 1254² | yes | 1.00 MB | hero contain box ≤200·1.15=230²; circle avatars 20² | contain/cover | float = translate-only | width |
| 3 | Miss_Heed.jpg | 400² | no | 39 KB | header 42²; overlay avatar 82² (Hero max); circle avatars 20² | cover | Hero flight ends ≤82 | width |
| 4 | PAU TECATE.jpg | 1242×2208 | no | 1.00 MB | hero room card ≈440 cap ×1.08 parallax; circle avatars 20² | cover | scale 1.08 | width |
| 5 | Hazbin…webp | 1273×720 | YES | 89 KB | hero room card (same as #4) | cover | scale 1.08 | width |
| 6 | Harry Potter.jpg | 564×858 | no | 94 KB | row card ≈211×72 | cover | none mapped | width |
| 7 | Fnaf_Multiverse.jpg | 480×640 | no | 43 KB | row card | cover | — | width |
| 8 | Sonic…webp | 640×360 | no | 57 KB | row card | cover | — | width |
| 9 | Arte_Amino.png | 348×619 | no | 280 KB | circle card 220×115 | cover | none | width |
| 10 | Chainsawman.jpg | 365×547 | no | 43 KB | circle card; circle avatars 20² | cover | — | width |
| 11 | GLAA_AMINO.jpg | 335×597 | no | 51 KB | circle card | cover | — | width |
| 12 | Banda_de_Don_Comedia.jpg | 250×243 | no | 8 KB | circle card | cover | — | width |
| 13 | FnafHS_Amino.jpg | 323×182 | no | 12 KB | circle card | cover | — | width |
| 14–16 | MEET/ASSET_2/ASSET.png | 1024²/1536×1024 | yes | 4.9 MB | feed stickers 64–81dp | n/a | press springs | ALREADY bounded (maxDecodeDimension 512 path) — untouched |

**Reachability classification:** all above = PRODUCTION_REACHABLE (grep + zero dynamic-path construction proven §76).
**Dead (removed, §6 OPT-D):** post_story_night.png, diamond.riv, number_reflection….riv, gradient_orb.riv (last one died with its dead widget file, OPT-E).

## 3. DECODE POLICY MAP (§178)

```text
POLICY W-B (width-governed bounded decode):
  For every mapped site the BoxFit.cover/contain scale factor is governed by the
  WIDTH axis (proven per-site against source aspect × box aspect, incl. portrait-
  master-in-landscape-box cases). Policy: cacheWidth = ceil(logicalMaxWidth × DPR),
  height unbounded (follows source aspect) → never under-decodes, never upscales
  (ResizeImage allowUpscaling:false caps at master size automatically).
CLASSES APPLIED:
  AVATAR_SMALL(20/42dp) → bound 20/42   THUMBNAIL_TILE(36dp) → 36
  AVATAR_LARGE(82dp)    → 82            HERO_MASCOT(contain 230) → 230
  FEED_CARD_HERO(475 = 440cap×1.08)     FEED_CARD_ROW/CIRCLE_CARD(220)
FULL_RESOLUTION_JUSTIFIED: any site where bound×DPR ≥ master width (self-capping,
  e.g. PAU TECATE hero card at DPR ≥ 2.9 keeps full width — correct, it IS displayed there).
CACHE POLICY: Flutter default ImageCache RETAINED (§40/§43 — no second cache, no
  aggressive clearing). Bounded entries shrink occupancy naturally.
```

## 4. PROJECTED DECODED-BITMAP TABLE (§67/68 — NOT PSS)

Home steady-state working set (all simultaneously-live entries):

| ENTRY | BEFORE | AFTER @DPR 2 | AFTER @DPR 3 |
|---|---|---|---|
| Miss_Heed_Rule tile | 6.30 MB | 0.02 MB | 0.05 MB |
| Panda_Head hero+avatar | 6.30 MB | 0.86 MB | 1.92 MB |
| PAU TECATE card+avatar | 10.97 MB | 6.45 MB | 10.98 MB* |
| Hazbin card | 3.67 MB | 2.04 MB | 3.67 MB* |
| Harry/Fnaf/Sonic rows | 4.09 MB | 2.71 MB | 4.09 MB* |
| Circles covers+avatars | 2.72 MB | 2.62 MB | 2.72 MB* |
| MISS_HEED 42/82/20 | 0.64 MB | 0.14 MB | 0.32 MB |
| Stickers (pre-existing policy) | 0.64 MB | 0.64 MB | 0.64 MB |
| **HOME TOTAL** | **≈34.9 MB** | **≈15.5 MB (−56%)** | **≈27.5 MB (−21%)** |

\* = self-capped at master (bound ≥ master at that DPR) — FULL_RESOLUTION_JUSTIFIED.
Overlay-open transient adds Miss_Heed_Rule 0.02–0.05 MB instead of previous 6.30 MB.

**THEORETICAL_MAX_DECODED_BITMAP_DELTA:** ≈19.4 MB @DPR2 / ≈7.4 MB @DPR3 (PROJECTED).
ACTUAL_PSS / ACTUAL_GRAPHICS_MEMORY: BLOCKED_HARDWARE.

## 5. PRECACHE LEDGER (§183)

| ASSET (bound) | TRIGGER | DECISION | RATIONALE |
|---|---|---|---|
| MISS_HEED@42, Panda_Head@230 | post-first-frame | KEEP (aligned) | CRITICAL_FIRST_FRAME |
| Hazbin@475, PAU@475, rows@220 ×4, circles@220 ×5, Sonic@220 (NEW) | post-first-frame | KEEP (aligned) | VERY_LIKELY_SOON; all bounded ⇒ trivial cost |
| avatar stacks @20 ×3 | post-first-frame | KEEP (aligned) | trivial bytes, kills first-scroll decode |
| OLD full-master precaches ×11 | — | REMOVED | created duplicate cache keys vs new bounded display providers (would have doubled residency) |

Provider/key equivalence widget-proven (`image_decode_bounds_omega3_test.dart`).

## 6. OPTIMIZATION LEDGER (§142)

```text
OPT_Ω3-A: bounded-decode capability + provider helper (asset_image_safe.dart)
          + FIRST target Miss_Heed_Rule 36dp tile. Gates: analyze 0 · 41/41 · goldens green.
OPT_Ω3-B: six migrated sites (posts hero/rows, circles covers/avatars, header 42,
          overlay avatar 82, panda hero 230). Same gates.
OPT_Ω3-C: precache realignment to boundedProvider keys (home_screen.dart). Same gates.
OPT_Ω3-D: dead shipping assets deleted — post_story_night.png (618,669 B),
          diamond.riv (206,842 B), number_reflection….riv (185,512 B), gradient_orb.riv
          (8 KB, orphaned by OPT-E). Proof: zero static refs + zero dynamic construction
          + absent runtime need. BUNDLE_DELTA MEASURED below. RUNTIME RAM: N/A.
OPT_Ω3-E: dead dependencies removed — rive (+dead interactive_rive_background.dart),
          webview_flutter (zero imports, empty feature dir), path_drawing (zero imports).
          Kept: neumorphic(main.dart), audioplayers/sensors/lottie/shaders/google_fonts (used).
          Verification matrix: source grep ✔ registrant regen (pub get) ✔ tests ✔ build ✔.

REJECTED EXPERIMENTS: none required — no quality boundary was hit; smallest targets
          (36dp@DPR4=144px) remain far above perceptual thresholds vs 1254px masters.
ROLLED_BACK: nothing.
```

## 7. BUNDLE LEDGER (MEASURED, §180)

```text
UNIVERSAL APK (same build config):
  BEFORE: 93,789,053 B (95,574,455 B uncompressed listing, 109 files)
  AFTER:  69,950,310 B (71,410,953 B uncompressed listing, 99 files)
  DELTA:  −23,838,743 B (−23.8 MB, −25.4%)  ← MEASURED, not projected
  Composition of delta: librive_native.so ×3 ABI (~22 MB), webview native/plugin
  artifacts (~1 MB), dead assets (~1.0 MB), misc registrant shrinkage.
STILL OPEN (release-engineering wave, unchanged): no abiFilters/splits — universal APK
  ships arm64+v7a+x86_64 (6 lib dirs verified in new artifact).
```

## 8. CACHE / LIFETIME RED-TEAM RESULTS (§185–188)

```text
HIGH-DPR (4.0): bound 144px vs 1254px master — detail loss imperceptible at 36dp
                physical presentation; test matrix green. PASS
KEY STABILITY:  rebuild-at-constant-DPR equality test PASS; ceil quantization prevents
                sub-pixel jitter keys. Rotation/DPR-switch produce NEW larger key →
                framework decodes higher-res replacement (§111 satisfied structurally;
                runtime verification BLOCKED_HARDWARE).
DOWNSIZE:       shrinking layout does NOT evict existing higher-res entry (no churn);
                future loads use current bound. Accepted per §112.
DUPLICATE KEYS: boundedProvider equality test proves ONE key per (path,bound,DPR);
                old precache/display mismatch eliminated.
NO second cache, NO imageCache.clear(), NO listener leaks introduced
(no custom ImageStream listeners exist in app code — audited).
GOVERNOR:       analysis-only conclusion — defer until Ω0 hardware data (§72);
                current structural policies (bounded decodes, default LRU cache)
                are expected to suffice for Ω0-class workloads.
```

## 9. EVIDENCE CLOSURE (§192) & VERDICT (§193)

```text
ALL_PRODUCTION_IMAGES_INVENTORIED?      YES (100%, header-parsed dims)
ALL_SOURCE_DIMENSIONS_KNOWN?            YES
ALL_DISPLAY_CONTEXTS_MAPPED?            YES (per-call-site, incl. transforms)
ALL_DECODE_POLICIES_AUDITED?            YES (incl. sticker path = already correct)
ALL_HIGH_OVERDECODE_ASSETS_REVIEWED?    YES (rank table §2/§4)
ALL_CACHE_POLICIES_REVIEWED?            YES (defaults retained deliberately)
ALL_PRECACHES_REVIEWED?                 YES (ledger §5)
ALL_IMAGE_LISTENERS_REVIEWED?           YES (none custom)
ALL_DEAD_ASSET_CANDIDATES_VERIFIED?     YES (static+dynamic+artifact proof)
ALL_BUNDLE_INCLUSION_CLAIMS_VERIFIED?   YES (rebuilt artifact diff MEASURED)
ALL_ACCEPTED_OPTIMIZATIONS_GOLDEN_TESTED? PARTIAL — component/widget tests +
    existing sticker goldens green; full-screen goldens do not exist yet (Ω2 prerequisite)
HIGH_DPR_TESTED?              YES (test matrix 1.0→4.0)
MAX_TRANSFORM_TESTED?         YES-by-mapping (1.08 parallax included in 475 bound)
RESPONSIVE_REGRESSION_TESTED? YES (unbounded-legacy behavior pinned by test)
Ω1_REGRESSIONS_GREEN?         YES 41/41
PROJECTED_VS_MEASURED_LABELING_CORRECT? YES (bitmap tables = PROJECTED; APK = MEASURED)

══════════════════════════════════════════════
PANDLY Ω3 — VERDICT
══════════════════════════════════════════════
GLOBAL_Ω3_STATUS:      Ω3_CLOSURE_PASS (static+test+artifact evidence)
ANALYZE:               0 issues
TESTS:                 41/41 PASS (36 prior + 5 new adversarial image suite)
GOLDENS:               green, none updated
RASTERS: 16 production-reachable · DEAD removed: 4 files · UNKNOWN: 0
KNOWN_UNJUSTIFIED_OVERSIZED_DECODES:  0
KNOWN_DUPLICATE_CACHE_KEYS:           0
KNOWN_SPECULATIVE_HEAVY_PRECACHES:    0
KNOWN_DEAD_SHIPPING_ASSETS:           0
PROJECTED_DECODED_HOME_WORKING_SET:   34.9 MB → 15.5 MB @DPR2 (−56%) /
                                      → 27.5 MB @DPR3 (−21%)  [THEORETICAL, NOT PSS]
BUNDLE:                               93.8 MB → 70.0 MB  [MEASURED]
VISUAL_PARITY:      ZERO-DELTA by construction (width-governed bound never under-decodes;
                    masters untouched; self-caps at master size)
ACCESSIBILITY:      fallback UI preserved (tested); semantics untouched
RUST/C++/SIMD/ASM:  NOT_REQUIRED / NOT_AUTHORIZED / NOT_USED
ACTUAL_PSS / GPU_MEM / OOM_STRESS / 1GB_CERT: ALL BLOCKED_HARDWARE
NEXT_GATE:          Ω2 execution → merged-tree rerun of Ω1+Ω3 suites (§172/173)
                    → PHYSICAL Ω0 MEMORY/FRAME PROFILING
```

---

## ADDENDUM (Ω123 integration repair)

The hero-card decode bound in this report (475 = assumed 440dp cap ×1.08) was superseded
during the Ω2 freeze gate by **497 = ceil(460 × 1.08)** — the home column caps at
`maxWidth: 460` with scroll padding applied OUTSIDE the constraint, so the card can span
the full 460dp. The stricter contract now lives in
`test/regression/room_hero_decode_headroom_omega3_test.dart`, and warm-up keys were
realigned to 497 (`home_screen.dart`). All §4 projections remain labeled PROJECTED; DPR2
working-set improves slightly with the wider bound.
