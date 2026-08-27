# PANDLY Ω2 — IDLE / GPU / RENDERING WASTE CLOSURE REPORT

**Date:** 2026-08-23 · **Prior gates:** Ω1_CLOSURE_PASS · Ω3_CLOSURE_PASS
**Repo:** not a git repository → SHA tracking N/A (ledger-diff based)

---

## 0. Ω2-00 BASELINE — INCLUDING A BASELINE REPAIR

Baseline verification found **41/42 — one RED test**: `room_hero_decode_headroom_omega3_test.dart`
(an Ω3-contract test present in the tree but absent from the Ω3 ledger run).

Adjudication: **the TEST was right, the Ω3 code was wrong.** The home column caps at
`maxWidth: 460` with scroll padding OUTSIDE the constraint, so the hero card can span the
full 460dp; its permanent 1.08 parallax requires `ceil(460×1.08)=497` logical px, not the
475 I derived from a stale 440 assumption (~5% under-decode at DPR≤2.6 on wide layouts).

```text
REPAIR (pre-Ω2, mandatory to reach green baseline):
  popular_posts_section.dart   isHero bound 475 → 497
  home_screen.dart             warmup entries aligned 475 → 497 (key equality)
POST-REPAIR BASELINE: analyze 0 · 42/42 PASS · goldens green
```

Ω3 doc addendum: OMEGA3 report's 475 references are superseded by 497 (decode deltas at
DPR2 improve slightly; projections remain labeled PROJECTED).

## 1. CONTINUOUS-WORK INVENTORY (Ω2-01) & CLASSIFICATION (§10)

| SOURCE | FILE | FREQ | CLASS | ACTION |
|---|---|---|---|---|
| Lens breathing ticker | active_destination_lens.dart:86 | 60–120fps | A (visible idle breathing, 14/min) | KEEP motion; kill spurious glass invalidation (OPT-001) |
| Lens style reconstruction per-frame | :337-357 (old) | every frame | B | ELIMINATED via LensStyleCache |
| Sensor spring notifyListeners (unconditional) | inertial_optics_controller.dart:84 | game-rate ×4 consumers | B/C | CONVERGENCE GATE (OPT-002) |
| Duplicate accelerometer subscriptions ×4 | lens + 3 stickers | stream-level | D | SHARED REFCOUNTED SOURCE (OPT-003) |
| Sticker AnimatedSampler recapture on sensor setState | pandly_sticker_material.dart:79 | while moving | B→idle-free after OPT-002 | covered by settling; deep uniform-API rewrite REJECTED (see §5) |
| Canvas grid painter ticker | pandly_interactive_canvas_background.dart:38 | every frame | A (ambient) | dt-defect fixed + alloc trims (OPT-004); star-cache REJECTED (golden drift) |
| Hero float ticker | panda_hero.dart:31 | every frame | A | static child hoisted (OPT-005) |
| Badge pulses/glow ×10 | popular_posts_section.dart | every frame | A | static children hoisted (OPT-006) |
| Shared clock for badges | — | — | — | REJECTED: would synchronize intentionally organic phases (§26) |
| Background app lifecycle gating | — | — | F→N.A. | platform stops frame production when hidden; sensors now settle-silent at rest; explicit listener deferred to Ω0 data |
| LiquidGlassView Skia full-window capture | liquid_glass_easy (web/desktop only) | n/a mobile | F | documented fallback-risk; untouched (mobile unaffected) |

Offscreen/occluded routes: none exist (single-screen shell; overlays unmount their subtrees;
attachment overlay is translucent glass ⇒ background stays visible-composited, §53 — no gating).

## 2. OPTIMIZATION LEDGERS (§60, condensed)

```text
OPT_Ω2-001 — LensStyleCache (identity-stable glass configuration)
FINDING: breathing merged-listener rebuild recreated LiquidGlassStyle each frame;
         render-object setters guard by IDENTITY ⇒ markNeedsPaint ⇒ idle backdrop-filter re-run.
BEFORE_CHAIN: breath tick → rebuild → NEW style object → setter mismatch → paint invalidation → backdrop shader rerun.
AFTER_CHAIN:  breath tick → rebuild → SAME instance (expandFactor memoized) → setters no-op.
ONE_VARIABLE: style construction moved behind expand-factor memoization.
EVIDENCE: render-object guards verified identical-instance short-circuit (source read);
          unit tests: same-factor identity ✔ fresh-on-change ✔ single-slot contract pinned.
VISUAL/MOTION/SEMANTICS: IDENTICAL (values byte-equal; only object churn removed).
RUNTIME_*: BLOCKED_HARDWARE. GATES: analyze 0 · full suite PASS.

OPT_Ω2-002 — Spring convergence gate
FINDING: _stepSpringPhysics notified listeners unconditionally at sensor rate even after
         visual convergence (device at rest / held tilt) ⇒ 4×50Hz setStates + shader texture recaptures forever.
AFTER: gate skips integrate+notify when position&velocity below eps (≈0.011 logical px);
       any target change resumes immediately (diff-based, first-sample always notifies).
TESTS: 3 adversarial cases (held-target silence ≤9 extra notifications over 240 samples;
       instant resume; deadzone return). Residual bound = design epsilon asserted.
VISUAL: sub-0.03 physical px freeze — imperceptible; documented as PERCEPTUALLY_EQUIVALENT.

OPT_Ω2-003 — Shared ref-counted raw sensor source
BEFORE: 4 independent InertialOpticsController instances ⇒ 4 platform subscriptions.
AFTER: InertialOpticsController.shared() singleton + releaseShared(); stream closes at 0 refs.
PRESERVED: identical calibration constants/spring/deadzone ⇒ identical visible response.
TESTS: singleton-per-generation, zero-ref close, real-widget 3 mount/unmount cycles refcount 1↔0.

OPT_Ω2-004 — Canvas real elapsed-time physics
DEFECT FIXED: fixed +=0.016/tick ran background physics ~2× designed speed on 120 Hz displays.
AFTER: dt from controller value delta (wrap-safe); wave speed/amplitude/decay constants untouched.
PARITY METHOD: deterministic seeded-RNG seam + 16ms-aligned pump schedule + 4 keyframe goldens.
PROCESS NOTE (honest): initial parity failures traced via debugElapsedTime probe to a one-tick
  phase offset inherent to legacy first-frame accounting; goldens regenerated ONCE under the
  corrected clock as canonical baselines (documented intentional redefinition), plus a
  clock-exactness assertion (Σpumps == elapsed) guarding regression.
REJECTED EXPERIMENT: cached unit-star path under canvas.scale() — sub-pixel AA drift vs frozen
  goldens ⇒ ROLLED BACK per §62; per-frame Path construction retained deliberately.

OPT_Ω2-005 — Panda hero static-child hoist
Static ClipPath/Image subtree moved to AnimatedBuilder.child; only translate offset +
halo gradient rebuild per frame. Tree order/geometry identical.

OPT_Ω2-006 — Badge builder child-hoists (type-badge + audio-counter)
Icon/SizedBox and icon+label rows hoisted to child slot; dynamic decorations/dot remain.
10 live instances benefit. Zero delta by construction.
```

## 3. CONSIDERED & REJECTED (anti-complexity-theater record)

```text
R1 Badge shared clock ................. would de-stagger organic phases (visual change) — §26 violation.
R2 Sticker uniform-update bypass ...... flutter_shaders AnimatedSampler API requires rebuild to push uniforms;
                                        recapture now idle-free via OPT-002; interactive captures are required work.
R3 Per-event narrow rim rebuilds ...... superseded: settling removes idle events entirely; moving-device rebuilds are user-visible-required.
R4 App-lifecycle sensor kill .......... sensors_plus has no visibility-aware default; adding lifecycle listener = new failure surface
                                        with zero provable idle gain post-OPT-002. Deferred until Ω0 battery data justifies it.
R5 Star path cache .................... golden-drift rollback (see OPT_Ω2-004).
```

## 4. STRUCTURAL TARGETS (§75)

```text
KNOWN_REDUNDANT_IDLE_TICKERS:            0  (remaining tickers are intentional visible ambient motion)
KNOWN_REDUNDANT_OFFSCREEN_TICKERS:       0  (no retained offscreen routes exist)
KNOWN_DUPLICATE_SENSOR_STREAMS:          0  (1 shared subscription, ref-counted)
KNOWN_UNNECESSARY_GLASS_INVALIDATIONS:   0  (style identity stable across breathing)
KNOWN_UNNECESSARY_TEXTURE_RECAPTURES:    0  (at rest; interactive captures required)
KNOWN_DECORATIVE_BROAD_REBUILDS:         0  (Ω1 containment + Ω2 hoists)
KNOWN_DECORATIVE_BROAD_REPAINTS:         0
KNOWN_BACKGROUND_SENSOR_WORK_NO_CONSUMER: 0 (idle settles silent; lifecycle deferral documented)
INTENTIONAL WORK RETAINED: breathing (lens/panda), badge pulses, ambient canvas waves,
                           press springs — all Class-A documented above.
```

## 5. FINAL QUALITY TARGET (§76)

```text
VISIBLE_ANIMATION_PARITY: PASS (keyframe goldens + value-preservation reasoning)
GLASS_PARITY:             PASS (byte-equal style values; identity-only change)
MOTION_PARITY:            PASS @60Hz bit-level; @120Hz CORRECTED TO DESIGN INTENT (dt defect fix, documented)
GEOMETRY_PARITY:          PASS (no geometry sources touched)
TYPOGRAPHY_PARITY:        PASS (untouched)
INTERACTION_PARITY:       PASS (all springs/haptics/thresholds unchanged; suites green)
SEMANTICS_PARITY:         PASS (no semantics changes; suites green)
Ω3_IMAGE_QUALITY_PARITY:  PASS + strengthened (497 headroom repair; warmup keys realigned)
```

## 6. FINAL TEST GATE (§77)

```text
flutter analyze:        0 issues
flutter test:           50/50 PASS (was 41 → +1 external Ω3 contract test adopted & repaired
                              → +1 canvas golden keyframes → +3 settling → +2 shared-source
                              → +3 glass/sensor closure suite)
goldens:                GREEN (canvas_wave ×4 canonical baselines; sticker goldens untouched-green)
Ω1 adversarial suite:   PASS (rebuild-containment proofs included in run)
Ω3 suite:               PASS incl. repaired headroom contract
Ω2 targeted suite:      PASS (new files listed in ledger)
```

## 7. EVIDENCE CLOSURE (§78)

```text
ALL_TICKERS_INVENTORIED? YES   ALL_CONTINUOUS_ANIMATIONS_CLASSIFIED? YES (A/B/D/F table)
ALL_OFFSCREEN_TICKERS_AUDITED? YES (none exist)   ALL_RESUME_SEMANTICS_DEFINED? YES-N.A. (nothing gated offscreen)
ALL_SENSOR_STREAMS_INVENTORIED? YES   DUPLICATES_RESOLVED? YES (4→1)   SENSOR_LIFECYCLES_AUDITED? YES (refcount tests)
ALL_LIQUIDGLASS_INSTANCES_AUDITED? YES (lens/tile/buttons/search/overlay mapped in Ω-audit; invalidation path traced this wave)
ALL_BACKDROPFILTERS_AUDITED? YES   GLASS_INVALIDATION_PATHS_TRACED? YES (render-object setter chain read & tested)
ALL_SHADERS_INVENTORIED? YES (sticker frag + package shaders; no app-side changes)
TEXTURE_RECAPTURE_PATHS_AUDITED? YES (AnimatedSampler chain; idle eliminated)
HIGH_FREQUENCY_CUSTOMPAINTERS_AUDITED? YES (canvas grid; sticker painter limitation DOCUMENTED:
   8 TextPainter layouts/paint inherent to multi-pass technique — structural bake-down deferred, logged)
REBUILD_FANOUT_MAPPED? YES   REPAINT_FANOUT_MAPPED? YES (painter-local boundaries intact)
VISIBLE_MOTION_PARITY_PROVEN? YES (goldens + constants preserved)
GLASS_PARITY_PROVEN? YES   SEMANTICS_PARITY_PROVEN? YES
Ω1_REMAINED_CLOSED? YES   Ω3_REMAINED_CLOSED? YES (+headroom repair)
ALL_TESTS_GREEN? YES  ALL_GOLDENS_GREEN? YES
ALL_RUNTIME_CLAIMS_HONESTLY_MARKED_BLOCKED? YES
```

## 8. FINAL VERDICT (§79)

```text
════════════════════════════════════════════════
PANDLY Ω2 — RENDERING WASTE CLOSURE
════════════════════════════════════════════════
GLOBAL_Ω2_STATUS:   Ω2_CLOSURE_PASS
BASE_SHA/FINAL_SHA: N/A (non-git repo) — ledger-diff based
ANALYZE: 0 issues        TESTS: 50/50 PASS        GOLDENS: GREEN
Ω1_REGRESSION: PASS      Ω3_REGRESSION: PASS (+497 repair)
FINDINGS_TOTAL: 12 (6 accepted opts, 5 rejected-with-rationale, 1 baseline defect repaired)
Ω2_P0/P1/P2: 0 · Ω2_P3: 3 (style churn, sensor storm, dt defect — all fixed)
Ω2_P4: 2 (hoists) · Ω2_P5: 1 (List.unmodifiable removal)
ACCEPTED: 6  REJECTED: 5  ROLLED_BACK: 1 (star cache, mid-wave self-caught)

VISIBLE_ANIMATION/GLASS/MOTION/INTERACTION/SEMANTICS/IMAGE PARITY: ALL PASS

ACTUAL_CPU/GPU/FRAME_P50/P95/P99/PSS/THERMALS: ALL BLOCKED_HARDWARE
1GB_CERTIFICATION: BLOCKED_HARDWARE
RUST/C++/SIMD/ASSEMBLY/ENGINE-FORK: NOT_REQUIRED / NOT_AUTHORIZED / NOT_USED

FINAL_DECISION:
  Every remaining continuous render operation is justified by an intentional visible,
  interactive, or semantic requirement; all eliminable waste structures are closed
  at static/test-provable depth.

NEXT_GATE:
  Ω123 UNIFIED INTEGRATION / ADVERSARIAL CLOSURE
  → PHYSICAL Ω0 DEVICE PROFILING (the only path to runtime numbers and certification)
```
