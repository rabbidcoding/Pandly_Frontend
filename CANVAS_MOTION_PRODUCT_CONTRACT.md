# CANVAS & MOTION PRODUCT CONTRACT — Pandly
### WAVE H of the ΩUX Audit · Binding Engineering + Design Agreement

| | |
|---|---|
| **Contract ID** | PANDLY-CONTRACT-WAVE-H |
| **Status** | BINDING — violations block merge |
| **Baseline device** | Xiaomi Redmi 12C (MT6769 Helio G50 · Mali-G52 MC2 · 60 Hz · Android Go-class RAM) |
| **Supersedes** | Ω0-R emergency removal of `PandlyInteractiveCanvasBackground` from `HomeScreen` |
| **Evidence inputs** | `OMEGA0_PHYSICAL_RUNTIME_CERTIFICATION_PANDLY.md`, `PANDLY_MOTION_SYSTEM_AUDIT.md`, `PERFORMANCE_AUDIT_PANDLY.md`, `omega0_evidence/` |
| **Scope** | Every animation, ticker, spring, shader, Rive/Lottie asset and sensor consumer under `lib/` |

**The one-sentence law:** *On the baseline device, an untouched Pandly screen renders zero frames, burns <5% CPU, and drains <2% battery per hour — motion exists only where a finger or a meaningful event put it.*

---

## 1. MOTION INVENTORY & DISPOSITION

Dispositions:
- **KEEP** — compliant as-is (or after listed mechanical fix).
- **GATE** — survives only behind visibility/scene/tier gates defined in §3/§5/§6.
- **KILL** — deleted, or quarantined behind an explicit future product case that must win a new contract vote.

### 1.1 Continuous / repeating systems

| # | System | File · anchor | Today | Disposition | Required end-state |
|---|--------|---------------|-------|-------------|--------------------|
| A1 | Canvas physics-grid ticker (`_tickerController.repeat()`) | `lib/features/home/presentation/widgets/pandly_interactive_canvas_background.dart:48` | Unconditional 1000 s repeat; `_onTick` every vsync; painter rebuilds ~90-node grid + star paths per frame; **root cause of ~100% idle CPU (Ω0-R)** | **KILL ambient mode** | Widget removed from `screens/home_screen.dart` (done in Ω0-R). File may survive **only** as `PandlyCanvasScene`, opt-in, mounted exclusively inside a §3-defined user-initiated scene, starting its ticker on first pointer contact and stopping ≤250 ms after last wave decays. Auto-spawn never runs. |
| A2 | Self-spawning drop waves (`_spawnDropWave`, `_nextDropAt` cadence 1.8–4.0 s) | same file :71–89 | Ambient impulses fire with zero user input forever | **KILL** | Delete the auto-spawn branch entirely. Waves exist only as direct response to `onPointerDown` (`_triggerTapWave`). |
| A3 | Dock lens breathing (`_breathingController.repeat(reverse: true)` @4200 ms) | `lib/features/adaptive_dock/presentation/widgets/active_destination_lens.dart:128` | Runs on every screen (dock is global), even at rest, driving `LiquidGlassLens` style churn | **GATE** | The **single sanctioned ambient loop** in the app (max 1/screen rule). Runs only when: tier == FULL (§6), no drag in progress, screen visible (VisibilityDetector), AND user interacted with the shell within the last 30 s. Otherwise controller `.stop()` + value pinned to phase-neutral midpoint (breathScale = 1.0 exactly). |
| A4 | Live type-badge pulse (`_pulseController.repeat(reverse:true)` @1200 ms, one per post badge) | `lib/features/home/presentation/widgets/popular_posts_section.dart:591` (`_VerticalGlassTypeBadge`) | N cards × infinite pulse = N concurrent tickers on Home | **KILL continuous · KEEP edge-trigger** | Static live dot (fixed scale 1.0, fixed alpha). One 600 ms pulse fires only on live↔offline transition (§3 "meaningful"). Delete both `repeat()` calls. |
| A5 | Live audio counter glow (`_glowController.repeat(reverse:true)` @1400 ms) | `popular_posts_section.dart:706` (`_LiveAudioPulseCounter`) | Second infinite pulse stacked on the same cards | **KILL continuous · KEEP edge-trigger** | Same treatment as A4. Never more than one glow animation running app-wide at a moment (global latch in `PandlyMotion`). |
| A6 | Sticker shader grain clock (`_clock.repeat()` when `animateGrain`) | `lib/design_system/sticker_typography/pandly_sticker_material.dart:110` | Gated by `animateGrain` flag but defaults invite per-instance clocks; AnimatedSampler re-renders fragment every frame | **GATE** | `animateGrain` defaults stay `false`. Grain animation permitted only inside a user-initiated scene, ≤1 instance/screen (it consumes the A3 slot if both request it — first-come wins, second is denied). All other instances render one static shader pass. |
| A7 | Accelerometer → spring → `notifyListeners` chain | `lib/core/motion/inertial_optics_controller.dart:79–149` | Subscribed at `SensorInterval.gameInterval` from app start whenever any glass/sticker consumer exists; consumers call `setState` per event (`active_destination_lens.dart:145–149`) | **GATE (hard)** | ① Sampling drops `gameInterval → uiInterval` while tilt is changing, and to `SensorInterval.normal` (5 Hz) once `_settledNotified == true` (settle-gate already exists — wire stream-rate switching into it). ② Consumers must replace `setState({})` with `ValueListenableBuilder`-style repaint scoping (§5.4). ③ Zero consumers ⇒ ref-count closes the platform stream (already implemented — keep). ④ Tier MINIMAL ⇒ `disableSensor = true` globally. |
| A8 | Rive space hero (`SPACE_ANIMATION.riv`, State Machine 1 autoplay) | `lib/features/home/presentation/widgets/space_rive_hero.dart:36–43` | Plays forever while Home is alive, including scrolled-out-of-viewport | **GATE** | Wrap in `VisibilityDetector`; pause Rive when `< 0.15` visible; poster-frame (advance(0)) when tier ≥ REDUCED; fully unload when MINIMAL (§7). |
| A9 | Banner auto-advance (`Timer.periodic(4 s)` → `nextPage(900 ms)`) | `lib/features/home/presentation/widgets/banner_carousel.dart:43–52` | Advances without user consent, wakes decode + paint every 4 s forever | **KILL** | Delete `_autoTimer` and `_startAutoAdvance`. Carousel becomes purely gesture-driven (BouncingScrollPhysics retained — that part is interaction-born and compliant). |
| A10 | Emoji picker grid Lottie (`repeat: true, animate: true` × ~15 visible cells) | `lib/features/home/presentation/widgets/post/emoji_picker_sheet.dart:70–77` | Every visible emoji loops simultaneously inside a half-screen sheet | **GATE** | All cells render static frame 0. Exactly one cell animates at a time — the pressed cell (during press) or the hovered/focused cell. Sheet close ⇒ all controllers stopped. See §7 preload contract for the 41 MB problem. |
| A11 | Attachment overlay Lottie tiles (Diamond/COINS/UPGRADE + bounce controllers) | `lib/features/adaptive_dock/presentation/widgets/attachment_control_center_overlay.dart:294–303, 414–423, 535–542` | Loop while overlay open | **KEEP (scene-scoped)** | Overlay open == user-initiated scene (§3.2). Lottie runs while overlay is open; overlay unmount already disposes. Add `animate:` false at MINIMAL tier. |

### 1.2 Interaction-born animations audited COMPLIANT (no action beyond §4 consolidation)

`glass_icon_button.dart` bloom spring · `reaction_pill.dart:46` pop · `pandly_feed_tabs.dart:55` underline · `feed_category_chips.dart:36` chip scales · `pandly_surprise_cards_deck.dart:161` deck press · `popular_circles_section.dart:280` spring · `profile_status_header.dart:240` press spring · `adaptive_superellipse_dock.dart` pill travel · `pandly_feed_sticker.dart:56–85` press/tilt-return pair · dock snap/morph pair (`active_destination_lens.dart:97–105`). These start from a pointer event and settle to zero — they are the model citizens. Their only obligation: migrate to the 4 canonical presets (§4) and honor the tier ladder (§6).

### 1.3 Scorecard (enforced by §5.5 CI)

| Metric | Before Wave H | After Wave H (target) |
|---|---|---|
| Infinite `repeat()` callsites in `lib/` | 5 (A1, A3, A4, A5, A6) | **≤1 concurrently active** (A3), allowlist-registered |
| Continuous tickers alive on static Home | 30–60+ | **0** |
| Periodic Timers (`Timer.periodic`) in UI layer | 1 (banner) | **0** |
| Concurrent spring parameter sets | 13 | **4 presets + 1 documented sensor exception** |

---

## 2. THE IDLE BUDGET

These numbers are measured on **Redmi 12C**, screen ON, Home screen resting, no user input for the measurement window, airplane-mode-equivalent quiet network (mock backend), battery >80%.

### 2.1 Hard limits

| ID | Budget | Measurement | Window |
|----|--------|-------------|--------|
| B1 | **App CPU < 5%** (app process total, all threads) | `adb shell top -n 1 -p $(pidof com.pandly.app)` sampled every 5 s; median of window. Cross-check `simpleperf stat -e cpu-cycles` | 60 s |
| B2 | **Raster/GPU frames = 0 fps when static** | `adb shell dumpsys gfxinfo com.pandly.app` frame-count delta == 0 across window; SchedulerBinding reports no scheduled frames | 10 s |
| B3 | **Battery < 2%/hour** idle drain (screen on, app foreground) | BatteryManager coulomb counter, linear-normalized from a 30 min run | 30 min |
| B4 | **0 repeating AnimationControllers** alive on any resting screen | §5.5 CI test + release-side `TickerRegistry` telemetry | continuous |
| B5 | **≤1 ambient animation** app-wide at rest, only under §3.2 scene conditions | §5.5 CI test | continuous |
| B6 | **Accelerometer closed** when no glass scene is active: `debugSharedRefCount == 0` ⇒ platform channel silent | unit test + `dumpsys sensorservice` (no pandly listener registered) | continuous |
| B7 | **Wakeups**: no `Timer.periodic` faster than 1 Hz anywhere in UI layer; zero timers at rest | CI static scan + unit test | continuous |

### 2.2 The Justify-or-Die clause

Any proposed ambient animation writes a budget row before implementation:

```
AMBIENT PROPOSAL: <name>
CPU cost (measured, Redmi 12C profile): ____%  (limit: 2%)
Frames/sec while "idle": ____  (limit: 0 unless scene-active)
Battery delta over 30 min: ____%
Scene condition that activates it (§3.2): ____
Kill switch: which flag/tier disables it instantly: ____
```

If the CPU row exceeds 2%, or no honest scene condition exists, the proposal dies. No exceptions, including "it's just a small pulse" — A4/A5 were small pulses, and there were dozens of them.

### 2.3 Active-motion budget (while interacting)

Not idle, but capped so interaction never degrades the baseline device:

| Condition | Budget |
|---|---|
| Scroll feed on Home | UI+pilot frame time p99 ≤ 16 ms; jank (frame > 32 ms) rate < 0.5% over 30 s |
| Dock drag (lens morph + snap spring + haptics) | p99 ≤ 16 ms during drag; spring settle visual completion < 400 ms after release |
| Reaction tap → pill pop + count update | settle < 400 ms; no other ticker may start because of it |
| Emoji sheet open | First meaningful frame ≤ 100 ms (static cells make this achievable); scroll of grid p99 ≤ 16 ms |

---

## 3. INTERACTION-BORN-MOTION DOCTRINE

### 3.1 Motion requires a cause — exactly two legal causes

**Cause 1 — User action.** A pointer/event originating from the user: tap, press, long-press, drag, fling, scroll, hover, text insertion, focus change, keyboard dismissal, route push/pop, sheet open/close, voice-record start/stop. The animation must begin in the same event turn as the input (or the next frame at latest) and must decay to zero after the interaction ends.

**Cause 2 — Meaningful state change.** An *edge-triggered* application event the user cares about. The whitelist is exhaustive:

| # | Meaningful event | Sanctioned response | Max duration |
|---|------------------|---------------------|--------------|
| M1 | New message arrives in the **open** chat | One bubble entrance spring | 350 ms |
| M2 | Reaction lands on content **on screen** (incl. own send) | Pill pop (existing `ReactionPill._pop`) | 400 ms |
| M3 | Space/stream transitions live ↔ offline (A4/A5) | Single badge pulse/glow | 600 ms |
| M4 | Unread badge crosses 0 ⇄ n | Dot scale-in/out | 250 ms |
| M5 | Send pipeline transitions sending→success/error | Existing `sendFeedback` / `errorFeedback` | 240 ms |
| M6 | Connectivity lost/regained | Banner slide-in/out | 300 ms |
| M7 | Recording starts/stops | Scene activation (waveform lives while scene active) | scene lifetime |

Anything not on this list — poll results, listener-count ticks, clock, battery, "content refreshed", scroll position, app resume — is **NOT meaningful**. Rendering it as motion violates this contract.

**Edge-trigger rule:** Cause-2 animations fire **once per transition**, never as level-driven loops. If your widget wants to animate "because X is true", that is an ambient loop and needs §3.2, not Cause 2.

### 3.2 Ambient loop license (the only escape hatch)

An ambient (self-running) animation is legal iff **all five** hold:

- **(a) User-initiated scene active.** "Scene" means the user explicitly entered a motion-bearing experience: voice recording in progress (M7), attachment overlay open, a joined/hosted live space, a canvas scene deliberately opened (future A1 revival), emoji picker open. Merely having the app foregrounded or a screen visible is **not** a scene.
- **(b) <2% CPU each**, measured per-animation on the Redmi 12C profile (isolated ticker benchmark harness in `benchmarks/`).
- **(c) Max 1 concurrent ambient animation per screen.** Contention resolves first-come; losers get `.stop()`.
- **(d) Instant revocation:** pauses within 250 ms of scene exit, widget invisibility (<15% visible per VisibilityDetector), tier downgrade (§6), or app backgrounding.
- **(e) Registered in the ambient allowlist** (§5.5) with its proposal record (§2.2). Unregistered `repeat()` fails CI.

Currently licensed: **A3 (dock breathing)** under condition set {FULL tier, recent interaction ≤30 s, visible}. That is the entire list. Everything else must apply.

### 3.3 Doctrine litmus test (apply before writing any animation)

> *"Which finger caused this?"* — no finger ⇒ which M-event? — no M-event ⇒ delete it.

---

## 4. SPRING CONSOLIDATION SPEC

13 divergent parameter sets collapse to **4 canonical presets**, all living in `lib/core/motion/pandly_motion.dart`. Inline `SpringDescription(...)` construction outside this file is banned (CI-enforced, §5.5).

### 4.1 Canonical presets (frozen values)

```dart
abstract final class PandlyMotion {
  // P1 — PRESS: instant, critically damped, zero overshoot.
  // Feels mechanical-precise. Any tap-down/press/hold deformation.
  static final SpringDescription press = SpringDescription.withDampingRatio(
    mass: 1.0, stiffness: 500.0, ratio: 1.00,
  );

  // P2 — TRAVEL: positional moves with one contained overshoot (ζ=0.81).
  // Pills, tab underline, chip pops, lens snap.
  static final SpringDescription travel = SpringDescription.withDampingRatio(
    mass: 1.0, stiffness: 320.0, ratio: 0.81,
  );

  // P3 — MORPH: heavy containers, near-critical, no bounce.
  // Dock expansion, sheet geometry, large surface resizes.
  static final SpringDescription morph = SpringDescription.withDampingRatio(
    mass: 1.25, stiffness: 260.0, ratio: 0.92,
  );

  // P4 — JELLY: the Pandly signature elastic wobble (ζ=0.76).
  // Sticker squash, gelatinous lens stretch, playful returns.
  static final SpringDescription jelly = SpringDescription.withDampingRatio(
    mass: 1.0, stiffness: 260.0, ratio: 0.76,
  );
}
```

Derived constants (for documentation/tests): natural frequencies ω = √(k/m) → P1: 22.4 rad/s · P2: 17.9 · P3: 14.4 · P4: 16.1 rad/s. Settle-time envelope at these parameters: P1 ≈ 180 ms, P2 ≈ 420 ms, P3 ≈ 520 ms, P4 ≈ 550 ms. **Acceptance ceiling for any perceived "snap": 400 ms** (§8, T4) — hence P2/P4 usages on tap targets must be velocity-seeded (see existing `_animateWithSpring` velocity args) rather than started cold.

Existing `PandlyCurves` (`expressive`, `emphasizedDecelerate`, `standardExit`, `appleSpringOverShoot`) remain the tween-curve vocabulary and are unchanged.

### 4.2 Migration mapping (old → preset)

| Old definition (file:line) | Params (m/k/d or ζ) | Derived ω, ζ | New preset | Perceptual delta |
|---|---|---|---|---|
| `PandlyMotion.pressFeedbackSpring` `pandly_motion.dart:31` | 1.0/500/ζ1.00 | 22.4, 1.00 | **P1 `press`** (rename) | none — identity |
| `pillTravelSpring` `pandly_motion.dart:17` | 1.0/320/ζ0.81 | 17.9, 0.81 | **P2 `travel`** (rename) | none — identity |
| `dockMorphSpring` `pandly_motion.dart:24` | 1.25/260/ζ0.92 | 14.4, 0.92 | **P3 `morph`** (rename) | none — identity |
| `jellySpring` `pandly_motion.dart:38` | 1.0/260/ζ0.76 | 16.1, 0.76 | **P4 `jelly`** (rename) | none — identity |
| `reaction_pill._spring` `post/reaction_pill.dart:34` | 0.45/420/d22 | 30.5, 0.80 | **P2** | marginally slower pop (ω 30.5→17.9); compensate with entry velocity seed 2.0 (pattern already used in `glass_icon_button.dart:64`) |
| `feed_category_chips._spring` `feed_category_chips.dart:19` | 0.5/400/d24 | 28.3, 0.85 | **P2** | slightly softer chip pop; acceptable |
| `feed_tabs._spring` `pandly_feed_tabs.dart:32` | 0.8/380/d28 | 21.8, 0.80 | **P2** | imperceptible (ζ 0.80≈0.81) |
| `sticker_pressable._spring` `pandly_sticker_pressable.dart:40` | 0.82/410/d28 | 22.4, 0.76 | **P4** | identical character (ζ exact) |
| `style.pressSpring` `living_stickers/pandly_feed_sticker_style.dart:58` | 0.72/540/d34 | 27.4, 0.86 | **P4** | slightly wobblier press — intentional brand alignment |
| `style.releaseSpring` `pandly_feed_sticker_style.dart:63` | 0.82/420/d24 | 22.6, 0.65 | **P4** | nearly identical (ζ 0.65→0.76, still bouncy) |
| `style.tiltReturnSpring` `pandly_feed_sticker_style.dart:68` | 0.70/360/d29 | 22.7, 0.91 | **P1** | return loses residual micro-bounce; visually tighter — desired for sensor-follow |
| `reducedSpring` `living_stickers/pandly_feed_sticker.dart:216` | 0.75/500/d40 | 25.8, 1.03 | **P1** + tier gate | identity in spirit; tier ladder supersedes bespoke fallback |
| Inertial ODE `inertial_optics_controller.dart:76–77` | wN=26, ζ=0.86 | 26, 0.86 | **Documented exception → migrate to `withDampingRatio(mass:1, stiffness:676, ratio:0.86)`** | mathematically equivalent (ω²=k/m ⇒ k=676); keeps one spring system in the codebase. The custom integrator may remain for its settle-gate, but the description object must be the shared one. |

**Golden-file caveat:** several goldens were frozen against current params (see NOTE in `pandly_interactive_canvas_background.dart:308–313` culture). Migration PRs must regenerate affected goldens in the same PR — a golden diff without a corresponding line in the migration table above is a review rejection.

### 4.3 Usage table (which widgets use which preset)

| Preset | Widgets |
|---|---|
| **P1 press** | `GlassIconButton`, `ProfileStatusHeader` avatar/buttons, sticker tilt-return, `PremiumGlassSurface` press-scale (converts `AnimatedScale` 140 ms → spring, optional), all plain tap targets |
| **P2 travel** | `AdaptiveSuperellipseDock` pill, `ActiveDestinationLens` snap, `PandlyFeedTabs` underline, `FeedCategoryChips` scales, `ReactionPill` pop, dock destination icon swaps |
| **P3 morph** | Composer⇄navigation dock morph, `AttachmentControlCenterOverlay` panel, emoji sheet route (replaces 300 ms `easeOutCubic` in `_EmojiPickerRoute`), search bar overlay container |
| **P4 jelly** | `ActiveDestinationLens` slime stretch, `PandlyFeedSticker` press/release, `PandlySurpriseCardsDeck` press, `PopularCirclesSection` card spring, `GlassIconButton` bloom halo |
| **Exception (sensor)** | `InertialOpticsController` internal spring (stiffness 676 / ratio 0.86) |

Rule of thumb for future widgets: *button = P1, anything that moves to a place = P2, anything that resizes a container = P3, anything that squashes = P4.* Choosing "a custom mix" requires a contract amendment.

---

## 5. PERFORMANCE GUARDRAILS (CODE-LEVEL)

### 5.1 AnimationController lifecycle discipline

1. **Every controller is `late final` and disposed** in `State.dispose()`. Pattern to copy: `active_destination_lens.dart:160–168` (correct) — including releasing shared resources (`InertialOpticsController.releaseShared()`).
2. **No controller creation in `build()`.** Violators found historically in `attachment_control_center_overlay.dart` inner tiles — those now create in `initState` only.
3. **`AnimationController.unbounded` + `SpringSimulation` via `animateWith`** is the house style for interaction springs (copy `glass_icon_button.dart:51–59`). Do not hand-roll `Ticker`s for springs.
4. **Completion hygiene:** chains like `forward().then((_) => Future.delayed(...))` (`active_destination_lens.dart:209–215`) must check `mounted` after every await — already done there; keep it that way. Prefer `addStatusListener` + `dismissed` for reverse scheduling to avoid orphan delays.
5. **Ban list (CI greps, §5.5):** `.repeat(` outside the allowlist; `Ticker(` direct construction outside `core/motion/`; `Timer.periodic` in `lib/features/**` and `lib/design_system/**`.

### 5.2 TickerMode rules

- Every route pushed above another keeps the lower route wrapped: use `PageRouteBuilder` defaults (they apply `TickerMode` via ModalRoute) — but **opaque:false sheets do NOT mute lower tickers**; therefore any ticker-owning widget under a transparent route must self-gate via VisibilityDetector (§5.3), not rely on TickerMode.
- Tab-switched content inside a screen (e.g., feed tabs) wraps children in `TickerMode(enabled: tabIndex == currentIndex)`.
- `AutomaticKeepAliveClientMixin` users must pair `wantKeepAlive` with visibility gating — keep-alive preserves State but must not preserve play state.

### 5.3 Visibility-gated start (mandatory pattern)

Every widget that owns a looping or long animation wraps itself:

```dart
// House pattern — required for A3, A8, A10, A11 and any future ambient loop.
VisibilityDetector(
  key: Key('visibility-$runtimeType'),
  onVisibilityChanged: (info) {
    final visible = info.visibleFraction >= 0.15;
    visible ? _sceneStartIfLicensed() : _hardPause(); // .stop(), pin rest values
  },
  child: ...,
)
```

Rules: pause threshold 0.15 visible fraction; `_hardPause` also releases the ambient slot (§3.2c) so another widget may claim it; re-entry restarts only if all §3.2 conditions still hold.

### 5.4 Repaint scoping & frame budget

- **No whole-subtree `setState` from high-frequency sources.** Replace `_onInertialUpdate → setState({})` (`active_destination_lens.dart:145–149`, `pandly_sticker_material.dart:79–83`) with `ValueNotifier<Offset>` + `ValueListenableBuilder` around only the highlight layers, or `AnimatedBuilder(listenable: controller)` with a hoisted `child` (pattern already proven at `active_destination_lens.dart:308+` and `popular_posts_section.dart:619+`).
- **RepaintBoundary** at every animated leaf (already applied across `screens/home_screen.dart` rows — maintain).
- **Glass style caching:** `LensStyleCache.styleFor(expandFactor)` (`active_destination_lens.dart:40–72`) is the mandated pattern for any style that depends on an animated scalar — identical instances let render objects skip `markNeedsPaint`. Breathing/sensor phases must NEVER leak into a cached style key.
- **Frame budgets on MT6769 (60 Hz ⇒ 16.6 ms):**

| Phase | p99 budget | Notes |
|---|---|---|
| Build | **< 8 ms** | measured via `Timeline`/devtools; watch for `LiquidGlassStyle` allocations in build paths |
| Layout | **< 4 ms** | superellipse clip path math must stay cached (`PandlySquircleClipper` reuse) |
| Paint | **< 4 ms** | backdrop filters count double; MINIMAL tier halves blur radii (§6) |
| Raster total | < 12 ms | leaves 4.6 ms Vsync headroom |

Enforcement: `flutter run --profile` trace capture script in `scripts/` compares against these numbers on the Redmi 12C farm entry; regression >10% on any phase blocks release.

### 5.5 CI enforcement — "idle ticker budget" test

New test `test/regression/idle_ticker_budget_test.dart` (runs in CI on every PR; also mirrored as `benchmarks/idle_budget_probe.dart` for device runs):

```dart
testWidgets('Home static 10s -> zero transient callbacks, zero repeating tickers', (tester) async {
  await tester.pumpWidget(const PandlyApp());
  await tester.pumpAndSettle();
  await tester.pump(const Duration(seconds: 10));          // no input
  expect(SchedulerBinding.instance.transientCallbacks, isEmpty);      // B2
  expect(TickerRegistry.repeatingCount, 0);                        // B4
  expect(InertialOpticsController.debugSharedRefCount, 0);           // B6
});
```

Supporting infrastructure to build:

- `TickerRegistry` — debug-only static registry; `AnimationController` factory wrapper `PandlyMotion.controller(vsync, repeating: bool)` registers/unregisters; repeating controllers require an ambient-license key (compile-time constant from §3.2e allowlist) or throw in debug builds.
- Static-analysis step (custom `scripts/check_motion_contract.dart`): greps fail on `.repeat(` outside allowlist files `{active_destination_lens.dart}`, on `Timer.periodic` under `features/|design_system/`, and on inline `SpringDescription(` outside `pandly_motion.dart`, `inertial_optics_controller.dart`, `pandly_feed_sticker_style.dart` (last one until its migration lands, then removed from allowlist).
- Device probe job (nightly): installs on Redmi 12C farm, records 60 s `gfxinfo` + `top`, asserts B1–B3; posts deltas to the WAVE H dashboard.

---

## 6. REDUCE-MOTION & BATTERY MODES

### 6.1 Tier resolution (single source: `MotionTier.of(context)`)

New `lib/core/motion/motion_tier.dart` computes the effective tier; all widgets read it through one InheritedWidget — never raw MediaQuery scattered again.

```dart
enum MotionTier { full, reduced, minimal }

// Resolution order (first hit wins):
minimal :=  OS battery saver ON
         || device battery < 15%
         || user setting 'Minimal motion'
         || app in background/hidden (visibility < 0.15)
reduced  :=  MediaQuery.disableAnimationsOf(context) == true     // accessibility respect
         || user setting 'Reduced motion'
full     := otherwise
```

### 6.2 Degradation ladder

| Capability | FULL | REDUCED | MINIMAL |
|---|---|---|---|
| Interaction springs (P1–P4) | native spring | same presets, **duration-capped**: simulation clamped to ≤250 ms wall time (crossfade-blend last 80 ms) | opacity-only, 120 ms linear; no transforms |
| Route/sheet transitions | spring/slide | fade-through (`PandlyCurves.expressive`, 200 ms) | instant swap |
| A3 dock breathing | per §3.2 license | OFF (pinned neutral) | OFF |
| A4/A5 badge pulse-on-transition | 600 ms pulse | color/alpha blink once, no scale | instant state swap |
| Sensor glass highlights (A7) | live follow, uiInterval/normal switching | **frozen neutral**: offset pinned to `Offset.zero`, stream unsubscribed (ref-count drops) | unsubscribed + `disableSensor=true` |
| A8 Rive hero | plays while visible | poster frame 0 | widget replaced by static PNG poster |
| A10/A11 Lottie | per §7 rules | static frame 0 everywhere | static + assets evicted from memory cache |
| `PandlyStickerMaterial` shader | enabled (grain per A6 gate) | enabled, static light (one pass, `_clock` stopped — mechanism exists at :107–116) | `enabled=false` → child passthrough (:148) |
| Backdrop blur (`LiquidGlass*`, `PremiumGlassSurface`) | as designed | sigma × 0.5 | blur replaced by flat translucent fill (`fillOpacity` +0.03), distortion off |
| Pull-to-search rubber-band + haptics | as designed | as designed (functional, not decorative) | as designed |

### 6.3 Non-negotiables

- `MediaQuery.disableAnimationsOf(context)` is honored **globally** — the two existing local readings (`active_destination_lens.dart:303`, `pandly_feed_sticker.dart:135`) become redundant once MotionTier lands, but must not regress before then.
- Reduce-motion never removes **state information**: a "LIVE" badge in MINIMAL is a static red dot — present, legible, unmoving.
- Tier transitions animate nothing themselves (tier flip is instant).
- Telemetry tag `motionTier` rides along in perf probes so B1–B3 are asserted per tier (MINIMAL must hit B2 = 0 fps even mid-"scene").

---

## 7. RIVE & LOTTIE POLICY

### 7.1 Technology choice matrix

| Need | Use | Why / constraints |
|---|---|---|
| Hero scene art reacting to user input/state machines | **Rive** | state machine listeners (as `space_rive_hero.dart`); ≤1 playing artboard/screen; file ≤ 300 KB; must expose programmatic pause + `advance(0)` for gating; init once via `RiveFile.initialize()` in `main.dart` warmup path beside `ShaderWarmupService` |
| Celebration/micro-reward on trigger (send success, rare reaction) | **Lottie** | ≤ 50 KB JSON, ≤ 90 frames, `repeat: false`, controller stopped + disposed on completion; never grid-mounted (kills the A10 pattern) |
| UI chrome motion (press, travel, morph, layout) | **Native springs** (§4) | cheapest, interruptible, tier-aware for free |
| Anything informational (counts, timestamps, states) | **None** | doctrine §3.3 |
| Fragment-shader material looks | Flutter `FragmentProgram` (existing `shaders/pandly_sticker_material.frag`) | only via `PandlyStickerMaterial` gates (A6); no per-instance clocks |
| Full-screen ambient canvas | **currently nothing** | A1 revival requires a winning §2.2 proposal + new contract vote |

### 7.2 The 41 MB emoji problem — lazy-load contract

Today: `assets/emoji/` = **523 Lottie JSONs, 41 MB shipped in the APK** (`pubspec.yaml:58`), all mounted `repeat:true` in `emoji_picker_sheet.dart`.

Target architecture (replaces bundle bloat):

1. **Bundle shrinks to 9 files** (≤ 400 KB): `Emoji_150` (heart — server-contract-pinned rank #1, see `post_footer_models.dart:18–22`) plus the 8 default reaction-pill emojis. These cover every surface reachable without opening the picker grid.
2. **The remaining 514 become runtime downloads**: versioned manifest `GET /assets/v1/emoji/manifest.json` → `{version, files:[{id, sha256, bytes}]}`; binaries fetched from CDN, stored in app-docs LRU cache (**cap 20 MB**, eviction by least-recent-render).
3. **Download strategy:** WiFi-preferred (`NetworkInfo` gate); cellular fetch allowed only for a directly-tapped missing emoji (single file, ≤ 150 KB); batch prefetch of the manifest's "trending 48" happens opportunistically post-first-launch on WiFi, throttled to 2 files/s to protect the MT6769 flash.
4. **Lazy-load rendering:** picker grid renders placeholder shimmer cells; `Lottie.asset` is swapped for a `Lottie.cache`-backed composition provider keyed by emojiId; compositions are created lazily per visible page (grid paginated 5×4) and **evicted on page dispose**. With §1-A10's static-cell rule, at most 1 composition is ever animating.
5. **Fallback chain:** cache miss + offline ⇒ static vector glyph fallback (monochrome emoji outline, drawn natively) — reactions still work, delight resumes online.
6. **Same policy extends to** `assets/Games_Rive/` (7.6 MB) and `assets/Audios/` (6.5 MB): flagged for WAVE I asset-contract migration; not blocking WAVE H sign-off but no new entries may join them.

APK effect: −40.6 MB. Picker first-open on cold cache: manifest+first page ≈ 600 KB over WiFi ≈ <1.5 s to first interactive grid.

---

## 8. ACCEPTANCE TESTS

All tests executed on Redmi 12C farm profile unless marked [CI]. Pass = every criterion green. Release sign-off requires one full green run of T1–T12.

| ID | Test | Procedure | PASS criteria |
|----|------|-----------|---------------|
| T1 | Home static silence | Launch → Home → no input 60 s; `top` sample @5 s + `dumpsys gfxinfo` delta | Median CPU < 5% (B1); frame delta == 0 over any 10 s slice (B2) |
| T2 | Idle tickers [CI] | `idle_ticker_budget_test.dart` (§5.5) | `transientCallbacks` empty after 10 s; `TickerRegistry.repeatingCount == 0`; sensor refcount 0 |
| T3 | Idle battery | Screen on, Home foreground, 30 min | Normalized drain < 2%/h (B3) |
| T4 | Reaction spring settle | Instrument `ReactionPill._pop`: tap pill 20× | Visual settle (velocity < ε) < 400 ms, 20/20; uses preset P2 (assert in test) |
| T5 | Feed scroll marathon | Programmatic fling-scroll feed 30 s continuous | No frame > 16 ms p99; jank (>32 ms) < 0.5%; zero new repeating tickers after stop + 2 s |
| T6 | Banner is manual | Open Home, wait 20 s, screenshot hash compare @ t=5 vs t=15 | Identical hashes (auto-advance dead); manual swipe still pages with physics |
| T7 | Breathing license | Rest Home 40 s with no touch | A3 stopped by t=30 s (license expiry); `TickerRegistry` shows 0; touch dock → breathing resumes ≤ 1 frame |
| T8 | Badge edge-trigger | Toggle mock space live→offline→live | Exactly one 600 ms pulse per transition; zero tickers alive 700 ms after last transition |
| T9 | Reduce-motion (OS) | Enable Android "Remove animations", relaunch | Rive = poster frame; sensor stream unsubscribed (`debugSharedRefCount == 0` after dock mount); springs capped ≤ 250 ms (trace verify) |
| T10 | Battery-saver ladder | Force battery saver at 12% | Tier = minimal: shader materials passthrough, blur flat-filled, `disableSensor` true; T1 metrics hold even with emoji sheet open |
| T11 | Emoji lazy-load | Fresh install, airplane mode → open picker | Bundled 9 render instantly; others show fallback glyphs; no ANR; storage write 0. Then WiFi: trending 48 populate < 5 s; cache dir ≤ 20 MB enforced after synthetic overflow |
| T12 | Scene exit revocation | Start voice recording (scene: waveform ambient) → background app | Ambient stops ≤ 250 ms after backgrounding (log timestamp verify); CPU < 1% within 1 s |
| T13 | Spring purity [CI] | Run `check_motion_contract.dart` | 0 inline `SpringDescription` outside allowlist; 0 `.repeat(` outside allowlist; 0 `Timer.periodic` in features/design_system |
| T14 | Dock drag budget | Automated pan gesture across dock 20× | Drag frames p99 ≤ 16 ms; snap settles < 400 ms; ≤ 3 concurrent simulations during gesture (morph+snap+jelly) |

**Regression tripwire:** any PR whose nightly device run (B1–B3) degrades a metric > 10% auto-blocks merge until the ambient proposal ledger is updated or the animation dies. The budget is the product feature; visual polish is its guest.

---

## APPENDIX A — Implementation order (dependency-safe)

1. **Week 1:** KILL items (A2, A4-continuous, A5-continuous, A9) + §5.1 ban-list CI + `TickerRegistry` skeleton.
2. **Week 2:** `MotionTier` + ladder wiring; GATE instrumentation for A3, A7 (sampling demotion), A8 (VisibilityDetector), A10 (static cells), A11.
3. **Week 3:** Spring consolidation §4 (all 13 → 4 + exception), golden regeneration, §4.3 usage sweep.
4. **Week 4:** Emoji runtime-download pipeline (§7.2), acceptance suite T1–T14 green on farm, sign-off.

## APPENDIX B — Sign-off

| Role | Name | Decision |
|---|---|---|
| Product owner | | ☐ |
| Engineering lead | | ☐ |
| Design lead | | ☐ |
| Performance/QA | | ☐ |

*Amendments require a written addendum with a passing T-run; silent parameter drift is a contract breach.*
