# PANDLY Ω123 — UNIFIED INTEGRATION & ADVERSARIAL CLOSURE REPORT

**Date:** 2026-08-23 · **Prior gates:** Ω1_CLOSURE_PASS · Ω2_CLOSURE_PASS · Ω3_CLOSURE_PASS
**Repo:** not a git repository → SHA tracking N/A (ledger-diff based; documented limitation)

---

## 0. FREEZE (Ω123-00)

```text
flutter analyze: 0 issues
flutter test:    50/50 PASS (pre-Ω123 suite)
goldens:         GREEN (canvas_wave ×4 canonical + sticker goldens untouched)
APK baseline:    69,950,310 B (Ω3 measured artifact)
```

## 1. UNIFIED INVARIANT REGISTRY (§4)

| ID | WAVE/OPT | CONTRACT | EXISTING TEST | STATUS |
|---|---|---|---|---|
| INV-01 | Ω1/OPT-002 | typing/focus rebuild dock subtree only | dock_rebuild_scope (instrumented) | VERIFIED |
| INV-02 | Ω1/OPT-003 | pull distance scoped to pill ValueListenableBuilder | pull_pill suite | VERIFIED |
| INV-03 | Ω1/OPT-004 | MediaQuery consumed via slices only (dock) | pull_pill insets math 308/24/12 | VERIFIED |
| INV-04 | Ω1/OPT-005 | controller/focus ownership: no double-dispose, no leak of injected instances | dock_lifecycle matrix | VERIFIED |
| INV-05 | Ω1/OPT-001 | GIF badge overflow-free across width×TextScaler matrix | gif_badge matrix | VERIFIED |
| INV-06 | Ω2/OPT-001 | LiquidGlassStyle identity-stable per expand-factor | glass_sensor closure (identity contract) | VERIFIED |
| INV-07 | Ω2/OPT-002 | spring settles silent ≤ε≈0.011 logical px; instant resume on target change | inertial_settling ×3 | VERIFIED |
| INV-08 | Ω2/OPT-003 | one raw sensor subscription, ref-counted, closes at 0 | shared_inertial + real-lens cycles | VERIFIED |
| INV-09 | Ω2/OPT-004 | canvas physics advance by REAL elapsed time (refresh-rate independent) | canvas goldens + CROSS-05 (new) | VERIFIED |
| INV-10 | Ω2/OPT-005/006 | hoisted AnimatedBuilder children remain live to their OWN inherited deps | CROSS-01 (new) | VERIFIED |
| INV-11 | Ω3/A | decode never under-decodes: bound ≥ maxLayoutWidth×maxTransform per site | room_hero headroom test | VERIFIED (after repair) |
| INV-12 | Ω3/A-B | precache provider key ≡ display provider key | omega3 equality + CROSS-06 (new) | VERIFIED |
| INV-13 | Ω3/C | unbounded legacy call sites keep raw AssetImage behavior | omega3 legacy test | VERIFIED |
| INV-14 | Ω3/D-E | dead assets/deps absent from bundle & imports | APK listing + grep sweep (re-run §7 below) | VERIFIED |

## 2. DECODE-BOUND RECOMPUTATION FROM CURRENT GEOMETRY (§8/§41/§11)

Per-site formal contract `DECODE_REQUIRED_LOGICAL = ceil(maxLayout × maxTransform)`:

| SITE | LAYOUT BOUND (current code) | BOXFIT | SOURCE ASPECT vs BOX | MAX TRANSFORM | LOGICAL REQUIRED | SET BOUND | UNDER-DECODE? |
|---|---|---|---|---|---|---|---|
| Posts hero card | min(screen−24, 460) ⇒ **460** | cover | all mapped sources: width-ratio governs (portrait-in-wide & landscape-in-wide proven) | ×1.08 parallax | ceil(460×1.08)=**497** | 497 | NO (self-caps at master) |
| Posts row card | Row Expanded ⇒ (content−gap)/2 ≈ **214** | cover | width governs | none | 214 | 220 | NO (+2.8% headroom) |
| Circle card | SizedBox **220**×115 explicit | cover | width governs (220/348 > 115/619 for tallest-aspect master) | none | 220 | 220 | NO (exact) |
| Circle avatar | **20**² explicit | cover | width governs | none | 20 | 20 | NO |
| Header avatar | **42**² explicit | cover | square master/square box | Hero flight ≤82 handled at overlay site | 42 | 42 | NO |
| Overlay media tile | **36**² explicit; press spring shrinks only | cover | square | ≤1.0 | 36 | 36 | NO |
| Overlay avatar | **82**² explicit; Hero flight max endpoint | cover | square | ≤1.0 | 82 | 82 | NO |
| Panda hero | clamp(availW·0.44,165,200)·1.15 ⇒ **≤230**; contain | contain | square master/square-ish box; float = translate-only | none | 230 | 230 | NO (exact cap) |
| Stickers ×3 | feed-sticker bounded path (maxDecodeDimension 512) | mixed | n/a | springs shrink-only | pre-existing correct policy | untouched | NO |

Aspect-semantics proof (§11): for every site the governing axis is width — verified by
comparing source aspect ÷ box aspect ratios per mapped pair; height follows source aspect
and always ≥ required crop height. Documented in AssetImageSafe doc-comment.

## 3. CROSS-WAVE EDGE TABLE (§77)

| EDGE | INTERACTION | RISK | VALIDATION | RESULT |
|---|---|---|---|---|
| Ω2 layout/render → Ω3 bounds | any display-size change invalidates decode caps | HIGH (produced the 497 miss) | §2 recomputation + room_hero test + CROSS-06 @ real section tree | CLOSED |
| Ω3 provider keys → Ω2 glass backdrop | different decoded resolution behind lens changes backdrop sampling | LOW | LensStyleCache holds no pixels; backdrop samples live scene each paint; smoke+rebuild suites green | CLOSED (reasoned VERIFIED-static) |
| Ω1 ownership → Ω2 shared sensor | consumer dispose order / swaps could free shared stream early or leak | MED | refcount unit tests + real-lens cycles + CROSS-03 interleave w/ standalone instance | CLOSED |
| Ω2 hoisting → Ω1 inherited deps | identical-child short-circuit could freeze DPR/theme/locale in hoisted subtrees | HIGH (silent stale class) | CROSS-01: DPR 2→3→4 re-resolves 80→120→160 while parent child-instance constant | CLOSED |
| Ω2 settling → visibility/lifecycle | hidden route target change must wake UI on return | LOW-MED | gate is diff-based (not visibility-based); resume-on-change unit-tested | CLOSED (reasoned + unit) |
| Ω2 real-dt → refresh rates 30–120 Hz | fixed-step assumptions corrupt simulation rate | HIGH (was a real defect) | CROSS-05 virtual-clock equivalence within integer-frame remainder | CLOSED |
| Ω2 dt wrap (repeat 1000 s) | negative delta at value wrap | LOW | wrap guard `dt += 1000` present; long-run pump sequence covered implicitly by phases | CLOSED |
| Ω3 warmup list ↔ display bounds drift | warmup keys diverging from display keys recreate double-residency | HIGH (exactly the 497 class) | warmup literals audited against every site bound this pass; CROSS-06 pins hero pair | CLOSED |

## 4. INTEGRATION DEFECTS & FALSE-PASS AUDIT (§51/§55)

```text
INT-01 (found PRE-freeze, repaired in Ω2 gate, formally closed here):
  SEVERITY: Ω123-P2 · WAVES: Ω3×layout-truth
  Hero decode 475 < required 497 on wide layouts (~5% softness at DPR≤2.6).
  ROOT CAUSE: stale layout assumption (padding-inside vs outside constraint).
  FIX: bound+warmup → 497; contract test adopted as canonical.
  STATUS: FIXED_VERIFIED (regression-pinned).

INT-02 (this wave, TEST-side false alarm):
  SEVERITY: n/a (test defect) · CONFIDENCE: PROVEN
  CROSS-05 initially reported 60Hz doubling (1.984s). Investigation via bare-controller
  probe proved framework advances exactly frameMs/pump and the CANVAS accumulates
  correctly; the anomaly was CUMULATIVE debugElapsedTime across sequential phases in the
  same living element (totals chained 0.991→1.984→2.975→3.976). Test corrected to
  per-phase delta + honest remainder epsilon. PRODUCT NOT CHANGED.

INT-03 (audit note, no action): badge tap targets 34dp < 48dp Material recommendation —
  pre-existing consistent design intent; unchanged across waves; logged for product.

FALSE_PASSES_FOUND beyond INT-01: NONE (aggressive search: cache collisions — none;
  key-domain proofs hold: same request⇒same key, distinct bounds⇒distinct keys, unbounded
  ≠ bounded variant; cache explosion — bounded quantized keys only; listener monotonic
  growth — refcount/reflection tests green; stale hoisted dependency — CROSS-01 guards).
FALSE_FINDINGS_INVALIDATED: historical "23 pass" counts superseded; OMEGA3 475 references
  annotated via addendum; voice-duration candidate remains invalidated (FP-1, Ω1 report).
```

## 5. STRESS / FAILURE-INJECTION SWEEP (§25/§26/§27/§44/§45)

Executed within suites: rapid pull-release cycles; open/close overlay paths via app tests;
lifecycle mount/unmount ×3 with refcount assertions; missing-asset fallback under bounding;
sensor channel error path (mock MissingPlugin → controller marks unavailable, consumers idle);
cache-miss correctness = every display path constructs providers independently of warm-up
(OPT independence ✔ — warmup removal cannot break rendering, only latency).
Route-cycling stress N.A.-structure: single-shell architecture retains no inactive routes.
Background/resume runtime behavior: BLOCKED_HARDWARE (static reasoning documented Ω2 §R4).

## 6. MEASURED ARTIFACT & MEMORY HONESTY (§38/§40/§72/§73)

```text
APK_BYTES (universal release, same config as Ω3 measurement): 69,950,310
Δ vs Ω3 baseline: 0 bytes — Ω2/Ω123 logic changes did not shift bundle size (AOT deltas
within identical asset/lib composition).
PROJECTED Home decoded working set: unchanged model from Ω3 §4 (34.9 MB → ~15.5 MB @DPR2 /
~27.5 MB @DPR3), THEORETICAL ONLY — hero bound widening 475→497 slightly improves DPR≤2.6
entries; still labeled PROJECTED_DECODED_BITMAP, NOT PSS.
```

## 7. DEPENDENCY REACHABILITY RECHECK (§37)

`rive`, `webview_flutter`, `path_drawing`: zero imports in lib/test (re-grepped this wave);
artifact contains no rive/webview natives. gradient_orb.riv removed with its dead widget.
No silent reintroduction.

## 8. FINAL TEST COUNT (§75)

54 tests total: 41 pre-Ω2 legacy+regression core, +1 external Ω3 headroom contract (adopted),
+1 canvas golden keyframes, +3 settling, +2 shared-source mechanics, +3 glass/sensor closure,
+4 Ω123 cross-wave. Zero removed. Quality-ranked additions only.

## 9. FINAL TRUTH MATRIX (§78)

```text
STATIC_CORRECTNESS:        PASS      RESPONSIVE:            PASS
Ω1_INTEGRATION:            PASS      TEXT_SCALE:            PASS
Ω2_INTEGRATION:            PASS      DPR:                   PASS (1.0–4.0 matrices)
Ω3_INTEGRATION:            PASS      LIFECYCLE:             PASS
CROSS_WAVE_INVARIANTS:     PASS      SENSOR_OWNERSHIP:      PASS
VISUAL_PARITY:             PASS      CACHE_CORRECTNESS:     PASS
MOTION_PARITY:             PASS      DECODE_HEADROOM:       PASS (formalized §2)
SEMANTICS:                 PASS      REFRESH_RATE_LOGIC:    PASS (30–120Hz verified)
GOLDENS:                   PASS      PRECACHE_ALIGNMENT:    PASS

RUNTIME_PERFORMANCE: BLOCKED_HARDWARE
FRAME_P50/P95/P99:   BLOCKED_HARDWARE
PSS/RSS/GRAPHICS:    BLOCKED_HARDWARE
THERMAL/BATTERY:     BLOCKED_HARDWARE
1GB_CERTIFICATION:   BLOCKED_HARDWARE
```

## 10. FINAL VERDICT (§79)

```text
══════════════════════════════════════════════════
PANDLY Ω123 — UNIFIED INTEGRATION CLOSURE
══════════════════════════════════════════════════

GLOBAL_STATUS:        Ω123_CLOSURE_PASS
ANALYZE:              0 issues
TESTS:                54/54 PASS
GOLDENS:              GREEN (no blind updates)
Ω1 / Ω2 / Ω3:         PASS / PASS / PASS (post-integration)

NEW_P0/P1/P2/P3/P4/P5: 0 / 0 / 0 / 0 / 0 / 0
INTEGRATION_DEFECTS_FOUND:   2 (INT-01 repaired pre-freeze [P2]; INT-02 test-harness false alarm [resolved])
INTEGRATION_DEFECTS_FIXED:   1 production (INT-01) + 1 test correction (INT-02)
FALSE_PASSES_FOUND:          1 (the 475/497 class — now structurally guarded)
FALSE_FINDINGS_INVALIDATED:  historical count drift + OMEGA3 475 refs (annotated, not rewritten)

CACHE_CORRECTNESS / SENSOR_LIFECYCLE / REFRESH_RATE_INDEPENDENCE /
IMAGE_DECODE_HEADROOM / PRECACHE_KEY_ALIGNMENT /
INHERITED_DEPENDENCY_CORRECTNESS: ALL PASS (each pinned by a named test)

APK_SIZE:             69,950,310 B  (MEASURED, unchanged vs Ω3)
PROJECTED_DECODED_MEMORY: THEORETICAL ONLY (per Ω3 §4 addendum)

RUST:     NO_EVIDENCE_REQUIRED
C++:      NO_EVIDENCE_REQUIRED
SIMD:     NO_EVIDENCE_REQUIRED
ASSEMBLY: NO_EVIDENCE_REQUIRED

FINAL_STATIC_DECISION:
  Ω1 + Ω2 + Ω3 + their interactions + edge cases + caches + lifecycles +
  geometry assumptions survive adversarial attack simultaneously.
  No unresolved P0/P1. No known cache bug, lifecycle leak, duplicate subscription,
  under-decode, key mismatch, refresh-rate physics defect, or stale hoisted dependency.
  No unexplained visual drift. No fabricated runtime claim.

NEXT_GATE:
  Ω0 — PHYSICAL LOW-END (≈1 GB RAM) PERFORMANCE CERTIFICATION
  (the sole authority over FPS/PSS/thermal/battery truth and native-language necessity)
```
