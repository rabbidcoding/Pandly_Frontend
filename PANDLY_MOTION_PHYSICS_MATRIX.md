# PANDLY_MOTION_PHYSICS_MATRIX

**Scope:** every spring definition under `lib/` · **Method:** exhaustive grep of `SpringDescription(`, `withDampingRatio`, `MassSpringWithOneTimeNormalization` (0 hits), `SpringSimulation(`, `PandlyMotion.*` · **Contract ref:** `CANVAS_MOTION_PRODUCT_CONTRACT.md` §4 · **Date:** 2026-08-25 · **Status:** DATA DOCUMENT — no production changes made or proposed beyond the migration map.

---

## 1. SPRING MATRIX — every definition site

`ω = √(k/m)` rad/s · `ζ = c/(2√(km))` · `t_s ≈ 4/(ζω)` (2% settling criterion)

| SPRING_ID | FILE:LINE | COMPONENT | MASS | STIFFNESS | DAMPING (c) | RATIO/DAMPING_COEF (ζ) | INITIAL_VELOCITY | PURPOSE | FAMILY | INTENTIONAL? | DUPLICATE_OF | INCONSISTENT_WITH |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S01 | lib/core/motion/pandly_motion.dart:31 | `PandlyMotion.pressFeedbackSpring` (P1) | 1.0 | 500 | 44.72 (derived) | ratio 1.00 | n/a (definition) | Canonical press preset — tap deformation, zero overshoot | PRESS | **INTENTIONAL** (canonical, frozen §4.1) — ⚠ ORPHANED: 0 usages | — | All 5 PRESS-family call sites run on P4 jelly instead (S04) |
| S02 | lib/core/motion/pandly_motion.dart:17 | `PandlyMotion.pillTravelSpring` (P2) | 1.0 | 320 | 28.98 (derived) | ratio 0.81 | n/a (definition) | Canonical positional-travel preset | NAVIGATION | **INTENTIONAL** (canonical) — ⚠ ORPHANED: 0 usages; pill/tab/chip travel done via springs-with-other-params or curves | — | adaptive_superellipse_dock.dart:196 (iconMorph tween), app_shell.dart:128 (dock switcher tween) |
| S03 | lib/core/motion/pandly_motion.dart:24 | `PandlyMotion.dockMorphSpring` (P3) | 1.25 | 260 | 33.17 (derived) | ratio 0.92 | n/a (definition) | Canonical heavy-container morph preset | DOCK | **INTENTIONAL** (canonical) — ⚠ ORPHANED: 0 usages; actual dock morph is an AnimatedContainer tween | — | adaptive_superellipse_dock.dart:165–166, app_shell.dart:128–130 |
| S04 | lib/core/motion/pandly_motion.dart:38 | `PandlyMotion.jellySpring` (P4) | 1.0 | 260 | 24.51 (derived) | ratio 0.76 | seeded at call sites ±1.0…±2.2 (see §2) | Signature elastic wobble; 6 consumers | JELLY | **INTENTIONAL** (canonical, actively used) | — | Used for PRESS gestures that should be P1 (see PRESS family) |
| S05 | lib/features/home/presentation/widgets/post/reaction_pill.dart:34 | `ReactionPill._spring` | 0.45 | 420 | 22 | 0.80 | 6.5 (hardcoded, :58) | Reaction pill pop on tap | MICRO-FEEDBACK | **ACCIDENTAL_DRIFT** | — | S02 (same perceptual slot: contained single overshoot); T4 asserts P2 post-migration |
| S06 | lib/features/home/presentation/widgets/feed_category_chips.dart:19 | `_FeedCategoryChipsState._spring` | 0.5 | 400 | 24 | 0.85 | 0 (:55) | Category chip scale on select/deselect | NAVIGATION | **ACCIDENTAL_DRIFT** | — | S02 (chips are positional state changes ⇒ travel) |
| S07 | lib/features/home/presentation/widgets/pandly_feed_tabs.dart:32 | `_PandlyFeedTabsState._spring` | 0.8 | 380 | 28 | 0.80 | 0 (:104) | Tab underline travel | NAVIGATION | **ACCIDENTAL_DRIFT** | — | S02 (underline travel is the textbook P2 case; contract §4.3 names it explicitly) |
| S08 | lib/design_system/sticker_typography/pandly_sticker_pressable.dart:40 | `PandlyStickerPressable._springDescription` | 0.82 | 410 | 28 | 0.76 | ±1.5 / −0.8 (:77–79) | Sticker-typography press squash/return | ROLEPLAY | **ACCIDENTAL_DRIFT** | — | S04 (ζ identical 0.76, ω 22.36 vs 16.12 — same character, different clock speed) |
| S09 | lib/design_system/living_stickers/pandly_feed_sticker_style.dart:58 | `style.pressSpring` | 0.72 | 540 | 34 | 0.86 | 0.45 (:180) | Living-sticker press-down squash | ROLEPLAY | **ACCIDENTAL_DRIFT** | — | S08 (both are "sticker press", ω 27.4 vs 22.4, ζ 0.86 vs 0.76 — two feels for one gesture) |
| S10 | lib/design_system/living_stickers/pandly_feed_sticker_style.dart:63 | `style.releaseSpring` | 0.82 | 420 | 24 | **0.65** ⚠ | releaseVelocity / −0.90 (:226, :398) | Living-sticker release rebound | ROLEPLAY | **ACCIDENTAL_DRIFT** | — | S04 (bounciest spring in app; ζ 0.65 is lowest, near under-damp floor) |
| S11 | lib/design_system/living_stickers/pandly_feed_sticker_style.dart:68 | `style.tiltReturnSpring` | 0.70 | 360 | 29 | 0.91 | 0.25 / 0.65 (:260) | Sensor-tilt return to neutral | ROLEPLAY | **ACCIDENTAL_DRIFT** | — | S01 (return-to-neutral should be tight; contract maps to P1) |
| S12a | lib/design_system/living_stickers/pandly_feed_sticker.dart:216 | `reducedSpring` (inline, reduced-motion release) | 0.75 | 500 | 40 | **1.03** ⚠ OVER-DAMPED | −0.25 (:226 path) | Reduced-motion fallback release | ROLEPLAY | **ACCIDENTAL_DRIFT** | **S12b** | S01 (ζ>1 kills residual motion — correct intent, wrong mechanism: tier ladder §6 supersedes bespoke fallback) |
| S12b | lib/design_system/living_stickers/pandly_feed_sticker.dart:400 | `reducedSpring` copy #2 (inline, long-press-cancel release) | 0.75 | 500 | 40 | **1.03** ⚠ OVER-DAMPED | −0.25 | Same as S12a, duplicated verbatim | ROLEPLAY | **ACCIDENTAL_DRIFT** | **S12a** | S01 |
| S13 | lib/core/motion/inertial_optics_controller.dart:76–77 | Inertial sensor ODE (`_wN`=26.0, `_zeta`=0.86; hand-rolled integrator, no `SpringDescription`) | equiv k/m = 676 | 676 (equiv) | equiv c = 44.72 | 0.86 | gravity-projected, continuous | Glass highlight tilt-follow with settle-gate | GLASS | **INTENTIONAL** (documented sensor exception, contract §4.2 last row) | — | Form-inconsistency: custom ODE outside the shared spring system; must re-express as `withDampingRatio(mass:1, stiffness:676, ratio:0.86)` |

**`MassSpringWithOneTimeNormalization`:** 0 occurrences in `lib/`.

---

## 2. SPRING_SIMULATION CALL-SITE INVENTORY (velocity seeds)

| CALL SITE | SPRING_ID | VELOCITY SEED | TRIGGER |
|---|---|---|---|
| lib/shared/widgets/glass_icon_button.dart:52 | S04 | +1.8 / +2.2 / −1.5 / −1.2 / −1.0 / +2.0 (:64–93) | hover/focus/press bloom halo |
| lib/features/adaptive_dock/presentation/widgets/active_destination_lens.dart:200 | S04 | `(releaseVelocity/distance).clamp(−14, +14)` (:198–204) | dock drag release snap |
| lib/features/home/presentation/widgets/post/reaction_pill.dart:58 | S05 | 6.5 hardcoded | pill tap |
| lib/features/home/presentation/widgets/feed_category_chips.dart:55 | S06 | 0 | chip select |
| lib/features/home/presentation/widgets/pandly_feed_tabs.dart:104 | S07 | 0 | tab select |
| lib/features/home/presentation/widgets/popular_circles_section.dart:290 | S04 | +2.0 / −2.0 / −1.0 (:310–312) | circle-card press/release |
| lib/features/home/presentation/widgets/popular_posts_section.dart:393 | S04 | +2.0 / −2.0 / −1.0 (:418–420) | post-card press/release |
| lib/features/home/presentation/widgets/profile_status_header.dart:253 | S04 | +1.8 / +2.0 / −1.4 / −1.0 (:272–283) | avatar/buttons press/release |
| lib/features/home/presentation/widgets/pandly_surprise_cards_deck.dart:171 | S04 | +2.0 / −2.0 / −1.0 / +3.0→target 0.6 (long-press reveal) / −2.0 (:237–249) | deck press / long-press reveal |
| lib/design_system/living_stickers/pandly_feed_sticker.dart:180 | S09 | 0.45 | sticker pointer-down |
| lib/design_system/living_stickers/pandly_feed_sticker.dart:226 | S10 / S12a | `releaseVelocity` (computed) | sticker release |
| lib/design_system/living_stickers/pandly_feed_sticker.dart:260 | S11 | 0.25 (reduced) / 0.65 | tilt return |
| lib/design_system/living_stickers/pandly_feed_sticker.dart:398 | S12b / S10 | −0.25 (reduced) / −0.90 | long-press cancel release |
| lib/design_system/sticker_typography/pandly_sticker_pressable.dart:59 | S08 | +1.5 / −1.5 / −0.8 (:77–79) | sticker-text press |

---

## 3. CANONICAL PRESET TABLE (frozen §4.1, ω/ζ computed)

| PRESET | m | k | ζ | DERIVED c = 2ζ√(km) | ω = √(k/m) rad/s | t_s ≈ 4/(ζω) | CONTRACT ENVELOPE* | STATUS IN CODE |
|---|---|---|---|---|---|---|---|---|
| P1 `press` (S01) | 1.0 | 500 | 1.00 (critical) | 44.72 | 22.36 | 179 ms | ≈180 ms | defined, **0 usages** |
| P2 `travel` (S02) | 1.0 | 320 | 0.81 | 28.98 | 17.89 | 276 ms | ≈420 ms† | defined, **0 usages** |
| P3 `morph` (S03) | 1.25 | 260 | 0.92 | 33.17 | 14.42 | 301 ms | ≈520 ms† | defined, **0 usages** |
| P4 `jelly` (S04) | 1.0 | 260 | 0.76 | 24.51 | 16.12 | 326 ms | ≈550 ms† | defined, **6 consumers** |
| EXCEPTION sensor (S13) | 1.0 (equiv) | 676 (equiv) | 0.86 | 44.72 (equiv) | 26.00 | 179 ms | — | live, hand-rolled ODE |

\* Envelope figures quoted from contract §4.1 use its visual-settle criterion, not the 2% formula; both shown for traceability.
† Contract envelope exceeds the 2% estimate because it counts full visible wobble decay at low ζ.

**Key finding:** 3 of 4 canonical presets are dead code. Every non-sticker interaction currently runs through P4 jelly regardless of semantics.

---

## 4. PHYSICS SANITY CHECK

| SET | ω (rad/s) | ζ | FLAG |
|---|---|---|---|
| S01 | 22.36 | 1.00 | ⚠ At ceiling — critical damping is the *design intent* for PRESS; accepted deviation from the 0.55–0.95 band |
| S02 | 17.89 | 0.81 | OK |
| S03 | 14.42 | 0.92 | OK |
| S04 | 16.12 | 0.76 | OK |
| S05 | 30.55 | 0.80 | OK (fastest ω in app; masked by 6.5 velocity seed) |
| S06 | 28.28 | 0.85 | OK |
| S07 | 21.79 | 0.80 | OK |
| S08 | 22.36 | 0.76 | OK |
| S09 | 27.39 | 0.86 | OK |
| S10 | 22.63 | **0.65** | ⚠ Lower edge — bounciest spring; within band but visibly overshoots (~7% first overshoot) |
| S11 | 22.68 | 0.91 | OK |
| S12a/b | 25.82 | **1.03** | 🚩 **OVER-DAMPED ANOMALY** — only ζ>1 in codebase; slow asymptotic creep instead of settle |
| S13 | 26.00 | 0.86 | OK |

**Settling-time outliers (>600 ms): NONE.** Worst computed 2% settle = S04 at 326 ms (cold-start); all sets clear the 400 ms acceptance ceiling (§8/T4) when velocity-seeded. The only >600 ms risk is *perceptual*: S04 cold-started on large travel distances (lens snap without release velocity) would ride ~550 ms per the contract envelope — hence the clamp at :204 and seed discipline in §2.

---

## 5. INTENT ANALYSIS PER FAMILY

### NAVIGATION — S02, S06, S07
- **Within-family deltas:** stiffness 320 vs 400 vs 380; mass 1.0 vs 0.5 vs 0.8 → ω 17.89 vs 28.28 vs 21.79 (Δ up to 58%); ζ tightly clustered 0.80–0.85. Three different clocks for the identical perceptual job: "selection moved to a place."
- **Verdict: ACCIDENTAL_DRIFT.** No defensible reason a chip should ring at ω 28.3 while a tab rings at 21.8 for the same class of state change. Absorb into **P2 `travel`**: S06 (contract notes "slightly softer chip pop; acceptable"), S07 ("imperceptible, ζ 0.80≈0.81").
- S02 itself = the absorbing preset; its orphan status is the real defect.

### DOCK — S03, lens snap (S04 @ active_destination_lens.dart:200)
- **Within-family deltas:** snap runs jelly (ω 16.12, ζ 0.76) while the dedicated morph preset (ω 14.42, ζ 0.92) is never instantiated; actual container morph is a 340 ms tween with `appleSpringOverShoot` cubic (adaptive_superellipse_dock.dart:165–166, app_shell.dart:128–129).
- **Verdict:** snap = **INTENTIONAL_PHYSICS** (release-velocity-seeded elastic catch reads as gel-lens inertia; contract §4.3 assigns lens snap to P2, but the seeded-jelly feel is defensible until migration — treat as P4 usage pending §4 sweep). Morph-as-tween = **ACCIDENTAL_DRIFT** (curve impersonating a spring): absorb into **P3 `morph`** by converting both AnimatedContainer/AnimatedSwitcher sites to `animateWith(SpringSimulation(PandlyMotion.morph, …))`.

### PRESS — S01 (def), consumers S04 @ profile_status_header:253, popular_posts_section:393, popular_circles_section:290, pandly_surprise_cards_deck:171
- **Within-family deltas:** parameters do NOT differ within the family — all five press interactions share identical P4 jelly params (m 1.0/k 260/ζ 0.76). The drift is semantic, not numeric: presses run on the wobble spring while the purpose-built critically-damped P1 (ω 22.36, ζ 1.00) has zero consumers.
- **Verdict:** S01 = **INTENTIONAL_PHYSICS** (canonical). Consumer mapping = **ACCIDENTAL_DRIFT** (mechanism-level): tap-scale deformations need zero overshoot and ≤180 ms settle; ζ 0.76 wastes ~150 ms of visible wobble on every tap-up. Migrate press/release scale pairs to **P1 `press`**, keeping velocity seeds (§2) which already compensate for the slower clock.

### PULL — no `SpringDescription` found
- Rubber-band scroll lives in `BouncingScrollPhysics`; no custom pull springs exist. **Nothing to classify.**

### HERO — no spring definitions
- Space hero is Rive state-machine driven (space_rive_hero.dart); surprise-deck reveal rides S04 (classified PRESS). **No independent hero physics.**

### BADGE — no spring definitions
- Badge pulses are `AnimationController.repeat()` tweens (popular_posts_section.dart:591, :706 — contract items A4/A5, slated KILL). No springs. **Nothing to classify.**

### GLASS — glass_icon_button bloom (S04 @ :52), S13 inertial ODE
- **Within-family deltas:** none numerically (bloom reuses S04 verbatim); S13 differs radically in form (custom integrator, ω 26, ζ 0.86) though its intent (sensor follow with settle-gate) is documented.
- **Verdict:** bloom = **INTENTIONAL_PHYSICS** (halo overshoot on a glass button is the jelly signature working as designed; §4.3 assigns it P4). S13 = **INTENTIONAL_PHYSICS** as behavior, with a mandatory mechanical fix: re-express as `SpringDescription.withDampingRatio(mass: 1.0, stiffness: 676.0, ratio: 0.86)` so exactly one spring vocabulary exists.

### CANVAS — no spring definitions
- Canvas wave system (A1) was removed in Ω0-R; no surviving `SpringDescription` in canvas code. **Nothing to classify.**

### ROLEPLAY — S08, S09, S10, S11, S12a, S12b
- **Within-family deltas (all six drive the SAME living-sticker gesture system):**
  - Press: S09 m0.72/k540/ζ0.86 (ω 27.4) vs S08 m0.82/k410/ζ0.76 (ω 22.4) — Δ stiffness 130 (36%), Δ ζ 0.10. Two different press feels inside one brand system.
  - Release: S10 ζ 0.65 vs S12a/b ζ 1.03 — the normal path bounces, the reduced path creeps. Δ ζ 0.38.
  - Return: S11 ω 22.7/ζ 0.91 vs everything else.
  - Net: 6 sets, 5 distinct (S12a≡S12b), spanning ζ 0.65→1.03 and ω 22.4→27.4 for one widget's lifecycle (down → up → tilt-return → reduced variants).
- **Verdict: ACCIDENTAL_DRIFT** (with contract-sanctioned targets):
  - S09, S10, S08 → **P4 `jelly`** (squash semantics; contract §4.2 rows 9–10; S08's ζ is already exactly 0.76 — pure clock-speed cleanup).
  - S11 → **P1 `press`** (tilt-return must track the sensor tightly; losing residual bounce is the stated goal).
  - S12a/b → **delete in favor of MotionTier REDUCED gating** (§6.2 duration-capped P1); the bespoke over-damped fallback duplicates what the tier ladder already does, and its ζ 1.03 creep violates the settle discipline.

### MICRO-FEEDBACK — S05
- **Within-family deltas:** single member; contrast with nearest neighbors is ω 30.55 (fastest in app) and hardcoded velocity 6.5 vs 0–2.2 everywhere else.
- **Verdict: ACCIDENTAL_DRIFT.** Pop-perception is achievable on P2 with seed 2.0 (contract §4.2 row 5 documents the compensation pattern already proven at glass_icon_button.dart:64). Absorb into **P2 `travel`**; T4 then asserts the preset directly.

### OTHER — none
- Every spring site resolved to a product family above.

---

## 6. MIGRATION MAP (every ACCIDENTAL_DRIFT row → target preset)

| SOURCE | TARGET PRESET | MECHANICAL NOTE |
|---|---|---|
| S05 reaction_pill._spring (reaction_pill.dart:34) | **P2 `travel`** | keep velocity seed, retune 6.5 → 2.0 per contract |
| S06 chips._spring (feed_category_chips.dart:19) | **P2 `travel`** | drop velocity (already 0) |
| S07 tabs._spring (pandly_feed_tabs.dart:32) | **P2 `travel`** | drop velocity (already 0) |
| S08 sticker_pressable._springDescription (:40) | **P4 `jelly`** | ζ identical; goldens regenerate |
| S09 style.pressSpring (:58) | **P4 `jelly`** | remove field or alias to preset |
| S10 style.releaseSpring (:63) | **P4 `jelly`** | remove field or alias to preset |
| S11 style.tiltReturnSpring (:68) | **P1 `press`** | tighter sensor-follow return |
| S12a reducedSpring (pandly_feed_sticker.dart:216) | **P1 `press` + tier gate** | delete branch; MotionTier REDUCED cap replaces it |
| S12b reducedSpring copy (:400) | **P1 `press` + tier gate** | delete branch (duplicate dies with it) |
| Dock morph tweens (adaptive_superellipse_dock.dart:165; app_shell.dart:128) | **P3 `morph`** | convert AnimatedContainer/AnimatedSwitcher to `animateWith(SpringSimulation(PandlyMotion.dockMorphSpring, …))` |

Post-migration state: **13 divergent sets → 4 presets + 1 documented sensor exception (S13 re-expressed as k=676/ζ=0.86)** — matching contract scorecard target (§1.3).

---

## 7. COUNT SUMMARY

| METRIC | VALUE |
|---|---|
| Total spring definition sites | **14** |
| Unique parameter sets | **13** |
| `SpringSimulation(` call sites | **14** |
| Canonical/intentional sets | **5** (S01–S04 + S13) — of which **3 orphaned** (S01, S02, S03 have zero consumers) |
| Accidental-drift sets | **8** (S05–S12; S12 counted once, occupying 2 sites) |
| Duplicate definitions | **1 pair** (S12a ≡ S12b, byte-identical inline copies) |
| Families populated | 7 of 11 (NAVIGATION, DOCK, PRESS, GLASS, ROLEPLAY, MICRO-FEEDBACK, JELLY) — empty: PULL, HERO, BADGE, CANVAS, OTHER |
| ζ out-of-band flags | **3** (S01 ζ=1.00 intentional-critical; S10 ζ=0.65 lower-edge; S12a/b ζ=1.03 over-damped anomaly) |
| Settling outliers >600 ms | **0** |
| Preset adoption rate today | 1 of 4 presets used (P4 only), and 5 of 9 non-canonical interactions route through it |

---

## 8. CURVE-VS-SPRING CONTRADICTIONS INVENTORY

Sites where tween curves and real springs shape the same interaction (or where a curve impersonates a spring whose canonical preset sits unused):

| # | FILE:LINE | CONTRADICTION |
|---|---|---|
| C1 | lib/features/adaptive_dock/presentation/widgets/active_destination_lens.dart:114–115 | Dock expand uses `Curves.easeOutBack` / `easeInCubic` tweens while the sibling snap (:200) is a true spring — two motion grammars in one gesture sequence |
| C2 | lib/features/adaptive_dock/presentation/widgets/active_destination_lens.dart:118–121 + :200 | `_snapAnimation` wraps a **spring-driven** controller in `CurvedAnimation(appleSpringOverShoot)` — the cubic re-warping a SpringSimulation output = double motion shaping; one of the two must go |
| C3 | lib/features/adaptive_dock/presentation/widgets/active_destination_lens.dart:102–105 | `_snapController` carries a fixed 320 ms duration that is meaningless once `animateWith` drives the spring — vestigial tween config on a spring path |
| C4 | lib/design_system/dock/adaptive_superellipse_dock.dart:165–166 | Dock height morph = `AnimatedContainer` + `appleSpringOverShoot` cubic, while canonical `dockMorphSpring` (P3) is never called — curve impersonating the missing spring |
| C5 | lib/app_shell.dart:128–130 | Dock mode switcher tween (340 ms + overshoot cubic) vs unused P3 — same contradiction as C4 at shell level |
| C6 | lib/features/home/presentation/widgets/post/reaction_pill.dart:58 vs :81–83 | Tap fires a spring pop AND an `AnimatedContainer` (180 ms `easeOutCubic`) color/border change — mixed physics in the single tap response |
| C7 | lib/features/home/presentation/widgets/feed_category_chips.dart:55 vs :86–88 | Chip scale is springy; chip chrome in the same tap is `AnimatedContainer` 220 ms `easeOutCubic` |
| C8 | lib/features/home/presentation/widgets/popular_circles_section.dart:290 vs :481–482 | Card press spring alongside `AnimatedContainer` 200 ms (default easeIn/Out) in the same card |
| C9 | lib/features/home/presentation/widgets/pandly_surprise_cards_deck.dart:171 vs :261–262 | Deck press spring alongside `AnimatedContainer` 200 ms on the same deck |
| C10 | lib/features/home/presentation/widgets/profile_status_header.dart:253 vs :311–312 | Header press spring alongside `AnimatedContainer` 400 ms (default curve) — longest tween in the spring files |
| C11 | lib/features/home/presentation/widgets/popular_posts_section.dart:393 vs :269–270 | Post-card press spring adjacent to `AnimatedSwitcher` `easeOutCubic`/`easeInCubic` badge swap on the same card surface |

**Rule violated:** §4 bans inline spring construction outside `pandly_motion.dart`, and §4.3 fixes the curve vocabulary (`PandlyCurves`) to tween-only duties; C1–C5 additionally violate the spirit of "anything that moves to a place = P2, anything that resizes a container = P3."

---

## APPENDIX — GREP COVERAGE PROOF

Patterns searched over `/home/antoineceo/Descargas/PANDLY/lib/`: `SpringDescription(` (14 hits, all classified), `MassSpringWithOneTimeNormalization` (0 hits), `withDampingRatio` (4 hits = S01–S04), `SpringSimulation(` (14 call sites, §2), `PandlyMotion.` usages (7 non-definition hits: 6× jellySpring + 3 duration-constant tween sites listed in C4/C5), `stiffness:` adjacency scan confirmed no unclassified `damping:` pairs. `test/` excluded per scope (`lib/` only).
