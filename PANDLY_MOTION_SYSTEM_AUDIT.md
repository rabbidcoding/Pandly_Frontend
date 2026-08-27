# PANDLY Motion System Audit — WAVE C5 of ΩUX

**Audit Date:** 2026-08-25
**Codebase Version:** 1.0.0+1
**Flutter SDK:** >=3.5.0 <4.0.0
**Renderer:** Impeller Vulkan

---

## 1. Spring Budget

### 1.1 Defined Springs

| Spring | Location | Mass | Stiffness | Damping | Ratio | Purpose |
|--------|----------|------|-----------|---------|-------|---------|
| `pillTravelSpring` | `pandly_motion.dart:17` | 1.0 | 320.0 | — | 0.81 | Pill travel |
| `dockMorphSpring` | `pandly_motion.dart:24` | 1.25 | 260.0 | — | 0.92 | Dock morph |
| `pressFeedbackSpring` | `pandly_motion.dart:31` | 1.0 | 500.0 | — | 1.00 | Press feedback |
| `jellySpring` | `pandly_motion.dart:38` | 1.0 | 260.0 | — | 0.76 | Jelly deformation |
| `reaction_pill._spring` | `reaction_pill.dart:34` | 0.45 | 420 | 22 | — | Emoji pill pop |
| `category_chips._spring` | `feed_category_chips.dart:19` | 0.5 | 400 | 24 | — | Chip scale |
| `feed_tabs._spring` | `pandly_feed_tabs.dart:32` | 0.8 | 380 | 28 | — | Tab underline |
| `sticker_pressable._spring` | `pandly_sticker_pressable.dart:40` | 0.82 | 410 | 28 | — | Sticker press |
| `sticker pressSpring` | `pandly_feed_sticker_style.dart:58` | 0.72 | 540 | 34 | — | Sticker press |
| `sticker releaseSpring` | `pandly_feed_sticker_style.dart:63` | 0.82 | 420 | 24 | — | Sticker release |
| `sticker tiltReturnSpring` | `pandly_feed_sticker_style.dart:68` | 0.70 | 360 | 29 | — | Tilt return |
| `sticker reducedSpring` | `pandly_feed_sticker.dart:216` | 0.75 | 500 | 40 | — | Reduced motion fallback |
| `inertial_spring` | `inertial_optics_controller.dart:76` | — | — | — | — | Custom ODE (wN=26, ζ=0.86) |

**Total unique spring definitions:** ~13 distinct parameter sets
**Springs in `PandlyMotion`:** 4
**Inline springs (not using `PandlyMotion`):** 8+

### 1.2 Spring Consistency Analysis

| Issue | Severity | Details |
|-------|----------|---------|
| **Duplicate purpose, different params** | P1 | `reaction_pill._spring` (0.45/420/22) vs `PandlyMotion.interactiveSpring` (mentioned in prompt as 0.45/420/22) — these match but the codebase shows `reaction_pill` defines its own copy |
| **"Press" springs diverge** | P1 | `pressFeedbackSpring` (1.0/500/1.00) vs `sticker pressSpring` (0.72/540/34) vs `sticker_pressable._spring` (0.82/410/28) — three different "press" springs with no shared naming |
| **PandlyMotion underutilized** | P1 | `pillTravelSpring` and `dockMorphSpring` defined in `PandlyMotion` but only referenced in `active_destination_lens.dart:200` and `adaptive_superellipse_dock.dart`. Most widgets define inline springs instead |
| **No spring concurrency limit** | P2 | No cap on simultaneous `SpringSimulation` instances. A single `PandlyFeedSticker` has 2 controllers; a grid of 20 stickers = 40 concurrent springs |
| **Custom ODE spring** | P2 | `InertialOpticsController` uses raw ODE integration (not `SpringDescription`) with different calibration (wN=26, ζ=0.86). Technically correct but breaks pattern consistency |

### 1.3 Competing Spring Systems

1. **`PandlyMotion` static springs** — centralized, mass/stiffness/ratio form
2. **Inline `SpringDescription` constants** — mass/stiffness/damping form (no ratio conversion)
3. **`InertialOpticsController` custom ODE** — natural frequency/damping ratio form
4. **`liquid_glass_easy` jelly springs** — separate package with its own `LiquidGlassJellySpring`
5. **Flutter built-in curves** — `Curves.easeOutCubic` used alongside springs in `reaction_pill.dart:83`, `feed_category_chips.dart:87`, `banner_carousel.dart:49`

---

## 2. Animation Performance

### 2.1 CPU-Bound Animations (Critical)

| Animation | File | Issue | Impact |
|-----------|------|-------|--------|
| **Interactive Canvas Background** | `pandly_interactive_canvas_background.dart:48` | `_tickerController.repeat()` runs unconditionally at 1000s duration, `_onTick` fires every frame | **~100% idle CPU when visible** — grid recalc + wave propagation + star path construction per frame |
| **Sticker Material Shader Clock** | `pandly_sticker_material.dart:110` | `_clock.repeat()` runs when `animateGrain=true` | GPU shader recompilation per frame |
| **Breathing Controller** | `active_destination_lens.dart:128` | `_breathingController.repeat(reverse: true)` | Continuous 60Hz loop even when dock is idle |
| **Pulse/Glow Controllers** | `popular_posts_section.dart:591,706` | `_pulseController.repeat(reverse: true)` and `_glowController.repeat(reverse: true)` | Two continuous loops per visible card section |
| **Inertial Optics Sensor** | `inertial_optics_controller.dart:81` | `accelerometerEventStream` at `gameInterval` (~50Hz) fires `_stepSpringPhysics` which calls `notifyListeners()` | Every sensor event triggers rebuild in every `PandlyStickerMaterial` consumer |

### 2.2 GPU-Bound Animations

| Animation | File | Impact |
|-----------|------|--------|
| **Fragment Shader (sticker material)** | `pandly_sticker_material.dart:174` | `AnimatedSampler` captures image + applies fragment shader per frame. Multiple stickers = multiple shader passes |
| **Rive Space Animation** | `space_rive_hero.dart:36` | `SPACE_ANIMATION.riv` at 300dp height, antialiasing enabled. Rive FFI overhead on Impeller |
| **Lottie Emoji Animations** | `reaction_pill.dart:103`, `emoji_picker_sheet.dart:70` | 523 emoji JSON files; each `Lottie.asset()` decodes JSON per instance |
| **Custom Paint Grid** | `pandly_interactive_canvas_background.dart:213` | Per-frame `drawCircle`, `drawRRect`, `drawPath` for ~200+ grid elements |

### 2.3 Performance Metrics

| Metric | Status | Evidence |
|--------|--------|----------|
| **60fps target** | **AT RISK** | Interactive canvas background runs unconditionally; `repeat()` calls stack up when multiple sections visible |
| **Animation jank** | **Likely** | `InertialOpticsController.notifyListeners()` → `setState(() {})` in `PandlyStickerMaterial._onInertialUpdate` (line 80) triggers full rebuild every sensor event |
| **Battery impact** | **HIGH** | 5+ continuous `repeat()` loops; accelerometer at gameInterval; no conditional pause when app backgrounded |
| **Memory** | **MODERATE** | 523 Lottie JSONs (~41MB), 4 Rive files, fragment shader warmup |

### 2.4 The ~100% CPU Root Cause Chain

```
accelerometerEventStream (gameInterval, ~50Hz)
  → InertialOpticsController._onAccelerometerEvent
    → _stepSpringPhysics(0.02)
      → notifyListeners()
        → PandlyStickerMaterial._onInertialUpdate
          → setState(() {})  // triggers full widget rebuild
            → ShaderBuilder + AnimatedSampler + fragment shader
```

Even when `_settledNotified = true`, the dead-zone check at line 126 only prevents spring *integration* — the accelerometer subscription still fires, and if the target is within the dead-zone but velocity is still above `_settleVelocityEps`, the chain runs.

---

## 3. Motion Purpose

### 3.1 Animations That Answer "Why?"

| Animation | Purpose | Justified? |
|-----------|---------|------------|
| **Reaction pill pop** (`reaction_pill.dart`) | Confirms tap, plays emoji once | ✅ Yes — feedback + delight |
| **Feed tab underline slide** (`pandly_feed_tabs.dart`) | Shows active tab location | ✅ Yes — navigation clarity |
| **Category chip scale** (`feed_category_chips.dart`) | Indicates selection state | ✅ Yes — state feedback |
| **Sticker press/release** (`pandly_feed_sticker.dart`) | Physical touch response | ✅ Yes — tactile affordance |
| **Dock morph spring** (`active_destination_lens.dart`) | Lens follows active icon | ✅ Yes — spatial continuity |
| **Banner carousel depth** (`banner_carousel.dart`) | Focus hierarchy | ✅ Yes — spatial depth |
| **Rive space hero** (`space_rive_hero.dart`) | Brand identity / hero moment | ✅ Yes — emotional anchor |
| **Glass icon button bloom** (`glass_icon_button.dart`) | Touch feedback | ✅ Yes — but over-engineered (3D tilt, bloom halo, 2-phase velocity) |

### 3.2 Potentially Gratuitous Animations

| Animation | File | Concern |
|-----------|------|---------|
| **Interactive Canvas Background** | `pandly_interactive_canvas_background.dart` | Continuous 200+ element grid animation with gravity well physics. Runs unconditionally. **What purpose does this serve behind the hero?** It's covered by the fade gradient and stickers. |
| **Pulse controller** | `popular_posts_section.dart:591` | `repeat(reverse: true)` on a "pulse" controller — visual noise in feed |
| **Glow controller** | `popular_posts_section.dart:706` | `repeat(reverse: true)` on a "glow" controller — redundant with pulse |
| **Breathing controller** | `active_destination_lens.dart:128` | `repeat(reverse: true)` for dock "breathing" — perceptible only in idle states |

### 3.3 Attention Guidance

- ✅ Feed tab underline guides eye to active section
- ✅ Category chips highlight selection with scale + color
- ✅ Sticker press draws attention to interactive elements
- ⚠️ Banner carousel auto-advance (4s) competes with user scrolling
- ❌ Canvas background grid competes with hero content for visual attention

---

## 4. Motion Consistency

### 4.1 Similar Interactions, Similar Animation?

| Interaction Pattern | Widgets Using It | Consistent? |
|--------------------|--------------------|-------------|
| **Press → scale down → release → spring back** | `GlassIconButton`, `PandlyStickerPressable`, `_PureBentoCard`, `_RoomBentoCard`, `ReactionPill` | ⚠️ Similar pattern but **5 different spring parameters** |
| **Selection → scale up** | `FeedCategoryChips`, `PandlyFeedTabs` | ⚠️ Both scale but with different springs and visual treatments |
| **Tab/underline slide** | `PandlyFeedTabs` | ✅ Unique, well-implemented |

### 4.2 Motion Contradictions

1. **Springs vs Curves mix**: `ReactionPill` uses `SpringDescription` for pop but `AnimatedContainer` with `Curves.easeOutCubic` for background color change (line 82). Same widget, two motion systems.
2. **`FeedCategoryChips`**: Uses spring for scale but `AnimatedContainer` with `Curves.easeOutCubic` for color change (line 87). Same contradiction.
3. **Banner carousel**: `BouncingScrollPhysics` + `PageScrollPhysics` (natural spring) but auto-advance uses `Curves.easeOutCubic` (line 49). Inconsistent feel between user-driven and auto-driven transitions.

### 4.3 Motion Direction Consistency

- ✅ Press motions are consistently downward (scale + translateY)
- ✅ Tilt motions follow pointer direction
- ⚠️ Spring return directions vary: some use velocity `-1.2`, others `-2.0`, others `-1.5`

### 4.4 Motion Duration Consistency

| Duration Category | Values Used | Consistent? |
|-------------------|-------------|-------------|
| **Press down** | 95ms (`PandlyMotion.pressDown`), 130ms (glass button), 180ms (reaction pill container) | ❌ No standard |
| **Press up** | 145ms (`PandlyMotion.pressUp`), varies by spring settling | ⚠️ Spring-dependent |
| **Tab/underline** | 330ms (`PandlyMotion.lensMove`), spring-driven | ⚠️ Mixed |
| **Auto-advance** | 900ms (`banner_carousel.dart:48`) | ✅ Consistent within carousel |

---

## 5. Gesture Integration

### 5.1 Gesture Responsiveness

| Gesture | Response Latency | Assessment |
|---------|-----------------|------------|
| **Sticker press** | Immediate (`PointerDownEvent` → `SpringSimulation`) | ✅ Excellent |
| **Glass button tap** | Immediate (`onTapDown` → spring) | ✅ Excellent |
| **Feed tab tap** | Immediate | ✅ Excellent |
| **Canvas background touch** | Immediate (`onPointerDown` → `_triggerTapWave`) | ✅ Good |
| **Banner swipe** | Native `PageView` physics | ✅ Good |

### 5.2 Gesture Conflicts

| Conflict | Location | Impact |
|----------|----------|--------|
| **Sticker `GestureDetector` + `Listener`** | `pandly_feed_sticker.dart:520-549` | `GestureDetector` handles `onTap` while `Listener` handles `onPointerDown/Move/Up`. Potential conflict on multi-touch — `GestureDetector.onTap` may fire even when `Listener` cancels. |
| **Banner carousel auto-advance vs touch** | `banner_carousel.dart:66` | `onPointerDown` resets timer but doesn't stop current animation. Touch during auto-advance can cause jump. |

### 5.3 Gesture Discoverability

- ⚠️ **Sticker tilt** — No visual hint that stickers respond to pointer position. Users must discover by hovering/touching.
- ⚠️ **Glass button long press** — No visual indicator that long press exists (only `HapticFeedback.heavyImpact()` on trigger).
- ✅ **Banner carousel** — Scroll affordance is clear (neighbors peek).

### 5.4 Gesture Accessibility

| Feature | Status |
|---------|--------|
| **Keyboard activation** | ✅ `PandlyFeedSticker` has `FocusableActionDetector` with `ActivateIntent` |
| **Reduced motion** | ✅ `PandlyStickerMotionPolicy` with `system/reduced/none` options |
| **Screen reader** | ✅ `Semantics` labels on stickers, rooms, buttons |
| **Minimum hit target** | ✅ `minimumHitExtent: 44` on stickers, `44dp touch slop` on glass buttons |
| **Haptic feedback** | ✅ Present on most interactions |

---

## 6. Transition Quality

### 6.1 Screen Transitions

| Transition | Implementation | Quality |
|------------|---------------|---------|
| **Home → Chat** | Standard Flutter `Navigator` push | ⚠️ No custom transition defined |
| **Home → Profile** | Standard Flutter `Navigator` push | ⚠️ No custom transition defined |
| **Emoji picker open** | Bottom sheet with spring physics (`emoji_picker_sheet.dart:6`) | ✅ Physics-based, feels natural |

### 6.2 Element Transitions

| Element | Transition | Quality |
|---------|------------|---------|
| **Feed tab indicator** | Spring-driven slide | ✅ Smooth |
| **Category chip selection** | Spring scale + AnimatedContainer color | ⚠️ Two systems |
| **Sticker press** | Spring deformation + shadow response | ✅ Excellent |
| **Dock lens morph** | Spring-driven position + scale | ✅ Smooth |
| **Banner carousel** | Continuous page offset → scale | ✅ Smooth |

### 6.3 Loading States

| State | Animation | Present? |
|-------|-----------|----------|
| **Feed loading** | Not found in audited files | ❌ Missing |
| **Image loading** | `AssetImageSafe` with `errorBuilder` fallback | ⚠️ No skeleton/shimmer |
| **Rive loading** | Placeholder `SizedBox(height: 300)` in test env | ⚠️ No loading indicator |

### 6.4 Error States

| State | Animation | Present? |
|-------|-----------|----------|
| **Image decode error** | Static fallback icon | ❌ No animated recovery |
| **Sensor unavailable** | `_isAvailable = false`, offset → zero | ⚠️ Silent, no user feedback |

---

## 7. Competitive Motion Comparison

### 7.1 Standard Motion Patterns

| Pattern | iOS | Material Design | TikTok | Instagram | Pandly |
|---------|-----|-----------------|--------|-----------|--------|
| **Spring-based press** | ✅ UIKit dynamics | ⚠️ Curves only | ✅ | ✅ | ✅ |
| **Navigation transitions** | ✅ Custom per platform | ✅ Container transform | ✅ | ✅ | ❌ Default |
| **Skeleton loading** | N/A | ✅ Shimmer | ✅ | ✅ | ❌ |
| **Parallax scrolling** | ✅ | ✅ | ✅ | ✅ | ✅ (banner) |
| **Haptic feedback** | ✅ Taptic Engine | ✅ HapticFeedback | ✅ | ✅ | ✅ |
| **Reduced motion** | ✅系统级 | ✅系统级 | ❌ | ❌ | ✅ Custom policy |
| **Physics-based gestures** | ✅ UIScrollView | ⚠️ | ✅ | ⚠️ | ✅ Springs |

### 7.2 What Pandly Does Differently

1. **Sensor-driven glass highlights** — Unique. No major app uses accelerometer to drive specular highlights on UI elements.
2. **Living stickers with spring tilt** — Novel interaction. Combines 3D tilt + spring physics + shadow response.
3. **Fragment shader material** — Advanced. Custom GLSL shader for bevel + specular + grain. Most apps use simple gradients.
4. **Interactive canvas background with physics grid** — Over-engineered. No competitor has this level of background animation complexity.
5. **Rive space hero** — Similar to TikTok's interactive Rive moments but less integrated (static placement vs scroll-driven).

### 7.3 Gaps vs Competitors

| Gap | Impact | Priority |
|-----|--------|----------|
| **No skeleton loading** | Feed appears blank during load | P1 |
| **No custom screen transitions** | Feels "default Flutter" between screens | P1 |
| **No scroll-driven Rive** | Space animation is static, not tied to scroll position | P2 |
| **No spring-based overscroll** | Banner uses `BouncingScrollPhysics` but no custom rubber-band | P2 |
| **No animation性能 monitoring** | No RuntimeStats, no jank detection | P1 |

---

## 8. Recommendations

### P0 — Critical (Performance)

| # | Recommendation | File(s) | Impact |
|---|---------------|---------|--------|
| **P0-1** | **Add conditional pause to `InertialOpticsController`** — Stop accelerometer subscription and spring stepping when app is backgrounded or when `_settledNotified=true` for >2 seconds | `inertial_optics_controller.dart` | Eliminates primary ~100% CPU source |
| **P0-2** | **Gate `_tickerController.repeat()` in canvas background** — Only run when canvas is visible and user is actively touching. Stop after 3s idle | `pandly_interactive_canvas_background.dart:48` | Stops continuous CPU drain from grid animation |
| **P0-3** | **Audit all `repeat()` calls** — `active_destination_lens.dart:128`, `popular_posts_section.dart:591,706`, `pandly_sticker_material.dart:110`. Replace with conditional or bounded animations | Multiple files | Reduces idle CPU by ~60% |

### P1 — High (Consistency + UX)

| # | Recommendation | File(s) | Impact |
|---|---------------|---------|--------|
| **P1-1** | **Consolidate spring definitions into `PandlyMotion`** — Move all 8+ inline springs into named presets with clear semantic names (e.g., `pressSpring`, `releaseSpring`, `chipSpring`, `tabSpring`) | `pandly_motion.dart` + all widget files | Single source of truth, easier tuning |
| **P1-2** | **Standardize press/release pattern** — Create a shared `SpringPressMixin` or helper that handles `onTapDown→spring(1.0)` / `onTapUp→spring(0.0)` with consistent velocity | All pressable widgets | Eliminates copy-paste spring code |
| **P1-3** | **Add skeleton loading for feed** — Shimmer or skeleton placeholders during image/data load | Feed screen | Reduces perceived latency |
| **P1-4** | **Add custom screen transitions** — At minimum, a shared page transition animation (e.g., slide-up with spring) for all navigation | `app_shell.dart` or route definitions | Feels more polished |
| **P1-5** | **Fix springs-vs-curves contradictions** — `ReactionPill` and `FeedCategoryChips` mix `SpringSimulation` with `AnimatedContainer(curve: Curves.easeOutCubic)`. Pick one system per widget | `reaction_pill.dart:82`, `feed_category_chips.dart:87` | Consistent motion language |

### P2 — Medium (Polish)

| # | Recommendation | File(s) | Impact |
|---|---------------|---------|--------|
| **P2-1** | **Add spring concurrency limit** — Cap simultaneous `AnimationController.unbounded` instances (e.g., max 20 per screen). Use `RepaintBoundary` + visibility detection to pause off-screen springs | Grid/list widgets | Prevents frame drops on scroll |
| **P2-2** | **Scroll-driven Rive** — Connect `SPACE_ANIMATION.riv` state machine to scroll position for parallax/progress effects | `space_rive_hero.dart` | More engaging hero |
| **P2-3** | **Reduce canvas background complexity** — From 200+ elements to ~50, or make it toggle-able. Consider replacing with a simpler gradient animation | `pandly_interactive_canvas_background.dart` | Reduces GPU load |
| **P2-4** | **Add gesture hints for tilt** — Subtle initial tilt animation on sticker appearance to hint at interactivity | `pandly_feed_sticker.dart` | Improves discoverability |
| **P2-5** | **Add `RuntimeStats` monitoring** — Track frame budget, spring count, shader compilation time in debug builds | New utility | Enables ongoing perf monitoring |
| **P2-6** | **Lottie asset optimization** — 523 emoji JSONs at ~41MB. Consider lazy loading, compression, or converting frequent emojis to sprite sheets | `assets/emoji/` | Reduces memory + load time |
| **P2-7** | **Standardize spring velocity values** — Currently vary from `-0.8` to `-2.0` across widgets. Define velocity presets in `PandlyMotion` | Multiple files | Consistent feel |

---

## Appendix A: Spring Parameter Inventory

```
PandlyMotion.pillTravelSpring:     mass=1.00, k=320, ratio=0.81
PandlyMotion.dockMorphSpring:      mass=1.25, k=260, ratio=0.92
PandlyMotion.pressFeedbackSpring:  mass=1.00, k=500, ratio=1.00
PandlyMotion.jellySpring:          mass=1.00, k=260, ratio=0.76

ReactionPill._spring:              mass=0.45, k=420, damping=22
FeedCategoryChips._spring:         mass=0.50, k=400, damping=24
PandlyFeedTabs._spring:            mass=0.80, k=380, damping=28
PandlyStickerPressable._spring:    mass=0.82, k=410, damping=28

StickerStyle.pressSpring:          mass=0.72, k=540, damping=34
StickerStyle.releaseSpring:        mass=0.82, k=420, damping=24
StickerStyle.tiltReturnSpring:     mass=0.70, k=360, damping=29
StickerStyle.reducedMotion:        mass=0.75, k=500, damping=40

InertialOpticsController:          wN=26.0, ζ=0.86 (custom ODE)
```

## Appendix B: Continuous Animation Inventory

| Controller | File | `repeat()` | Conditional? |
|------------|------|------------|--------------|
| `_tickerController` | `pandly_interactive_canvas_background.dart:48` | Yes | ❌ No |
| `_clock` | `pandly_sticker_material.dart:110` | Yes | ⚠️ Only when `animateGrain=true` |
| `_breathingController` | `active_destination_lens.dart:128` | Yes | ❌ No |
| `_pulseController` | `popular_posts_section.dart:591` | Yes | ❌ No |
| `_glowController` | `popular_posts_section.dart:706` | Yes | ❌ No |
| `_lottieController` (×3) | `attachment_control_center_overlay.dart` | No (forward) | ✅ One-shot |
| `_pop` | `reaction_pill.dart` | No (animateWith) | ✅ On-tap only |

## Appendix C: AnimationController Count Estimate (Home Screen)

| Widget | Controllers | Notes |
|--------|-------------|-------|
| `PandlyInteractiveCanvasBackground` | 1 | Continuous |
| `SpaceRiveHero` (Rive) | 0 | Rive internal |
| `PandlyBannerCarousel` | 0 | PageController only |
| `PandlyFeedTabs` | 1 | Spring-driven |
| `FeedCategoryChips` | 4 (one per chip) | Spring-driven |
| `PandlyFeedSticker` (×N visible) | 2N | Press + tilt return |
| `PandlyStickerMaterial` (×N visible) | N | Clock (if animateGrain) |
| `PandlyStickerPressable` (×3 in cards) | 3 | Spring-driven |
| `_PureBentoCard` (×3) | 3 | Spring-driven |
| `_RoomBentoCard` (×N) | N | Spring-driven |
| `_GifPhotonicBadgeButton` | 1 | Spring-driven |
| `ReactionPill` (×N visible) | N | Spring-driven |
| `GlassIconButton` (×5 dock) | 5 | Spring-driven |
| `InertialOpticsController` | 0 | Stream-based |

**Estimated total on a typical home screen scroll:** 30-60+ AnimationControllers

---

*Audit conducted by opencode. All file references are relative to `/home/antoineceo/Descargas/PANDLY/`.*
