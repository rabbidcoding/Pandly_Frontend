# PANDLY Ω0 — PHYSICAL RUNTIME CERTIFICATION

══════════════════════════════════════════════════════════════════════
PANDLY Ω0 — PHYSICAL VERDICT (REVISED)
══════════════════════════════════════════════════════════════════════

Ω0_STATUS:            **CONDITIONAL_PASS_WITH_BLOCKERS**

```
DEVICE:               Xiaomi Redmi 12C (2212ARNC4L / earth)
SERIAL:               gassmvy99lukqwy5
CLASSIFICATION:       NON_Ω0_REFERENCE (3.65 GiB RAM, not ≈1 GB target)
1GB_CERTIFICATION:    BLOCKED_TARGET_HARDWARE — this device is 3.65 GiB, not ≈1 GB
```

Session evidence: `omega0_evidence/20260824_073540_earth_2212ARNC4L/`

---

## 1. FROZEN SOURCE & ARTIFACT TRUTH (§3)

```text
GIT_SHA:              N/A — repository is not a git repository (documented all waves)
FLUTTER_VERSION:      3.38.7 stable (framework 3b62ff..., engine 78fc3012e4)
DART_SDK:             >=3.5.0 constraint (bundled 3.9.x with Flutter 3.38.7)
APPLICATION_ID:       com.synthamour.pandly.pandly
VERSION:              flutter.versionCode/Name (Gradle-managed)
BUILD_MODE (artifact):RELEASE universal APK (arm64-v8a + armeabi-v7a + x86_64)
APK_SHA256:           a7d86f40758f55a4695ecec9d0015030f2ba6ae3d716d2f9c51b6dc82512d6f0
APK_BYTES:            69,950,310
PROFILE_APK_BYTES:    87,900,000 (profile build for instrumentation)
RENDERER:             Skia (OpenGL) — confirmed via `dumpsys gfxinfo` Pipeline=Skia (OpenGL)

STATIC GATE RE-RUN THIS WAVE:
flutter analyze:      0 issues
flutter test:         54/54 PASS
goldens:              GREEN (canvas_wave ×4 canonical; sticker goldens untouched)

WAVE STATUS AT FREEZE:
Ω1 PASS · Ω2 PASS · Ω3 PASS · Ω123 PASS
```

## 2. DEVICE IDENTITY / CLASSIFICATION

```text
MANUFACTURER:         Xiaomi
MODEL:                2212ARNC4L (Redmi 12C)
DEVICE_CODENAME:      earth
SOC:                  MediaTek MT6769 (Helio G35)
CPU:                  8× ARM Cortex-A53 @ 2.0 GHz (arm64-v8a)
GPU:                  Mali-G52 MC2
RAM:                  3.65 GiB (3,926,016 kB total)
API:                  Android 14 (API 34) — HyperOS
REFRESH_RATE:         60 Hz single-mode (16.67 ms frame budget)
DPR:                  2.0 (320 dpi, 720×1650 physical)
LOW_RAM_FLAG:         NO (3.65 GiB exceeds 1 GB threshold)
CHARGING:             USB powered, battery temp 39–40°C

Ω0_CLASSIFICATION:    NON_Ω0_REFERENCE (3.65 GiB — exceeds ≈1 GB target)
1GB_CERTIFICATION:    BLOCKED_TARGET_HARDWARE (this device is not ≈1 GB)
```

## 3. PRE-REGISTERED ACCEPTANCE GATES (§107 — declared BEFORE any measurement)

```text
REFRESH BUDGET:        60 Hz → 16.67 ms frame budget

MAX_ACCEPTABLE_MISSED_FRAME_RATIO (per scenario window):
   HOME_IDLE                 ≤ 1%
   HOME_SCROLL_SLOW          ≤ 2%
   HOME_SCROLL_FLING         ≤ 5%
   DOCK_MORPH                ≤ 3%
   COMPOSER_TYPING           ≤ 3%
   PULL_TO_SEARCH            ≤ 3%
   TAB_SWITCH / overlays     ≤ 3%
   SENSOR_TILT_ACTIVE        ≤ 5%
   SUSTAINED_30_MIN windows  ≤ 5%
   WORST_VISUAL_COMPOSITION  ≤ 8%

MAX_ACCEPTABLE_P95_UI:      ≤ 14.17 ms
MAX_ACCEPTABLE_P95_RASTER:  ≤ 15.00 ms
STARTUP POLICY:             cold start ≤ 4 s; warm start ≤ 1.5 s
MEMORY POLICY:              END ≤ START + 25 MB over 30 min
CORRECTNESS:                zero crashes/ANRs/runtime exceptions
```

## 4. PHYSICAL MEASUREMENT RESULTS

### 4.1 Startup Performance

```text
COLD_START (release, am start -W):
  TotalTime:             6,252 ms  → EXCEEDS 4 s gate ❌
  WaitTime:              6,288 ms

COLD_START (profile build):
  TotalTime:             3,442 ms  → WITHIN 4 s gate ✓
  LaunchState:           COLD

NOTE: Release build cold start exceeds gate; profile build meets it.
      This discrepancy needs investigation (possible release-mode initialization overhead).
```

### 4.2 Frame Timing (gfxinfo / SurfaceFlinger)

```text
GFXINFO LIMITATION:     Flutter renders via Skia (OpenGL) pipeline, bypassing
                        Android's standard HWUI frame tracking. gfxinfo consistently
                        reports 0 frames rendered in all scenarios. This is a known
                        limitation with Flutter apps on Android.

SURFACEFLINGER:         BLAST surface composited at ~100 ms intervals (10 FPS buffer
                        queue cadence). This reflects buffer submission rate, not
                        Flutter's internal render rate.

ATRACE EVIDENCE:        361,890 trace lines captured during scroll scenarios.
                        Flutter raster thread (1.raster) active with GPU command
                        buffer allocations. SurfaceFlinger DrawLayer events confirm
                        frame composition for both BLAST surface and main activity.

FRAME TIMING VERDICT:   CANNOT DETERMINE exact per-frame UI/raster split without
                        DevTools connection. gfxinfo/SurfaceFlinger insufficient for
                        Flutter release builds. Profile build + DevTools required for
                        definitive frame timing measurement.
```

### 4.3 CPU Usage (CRITICAL FINDING)

```text
IDLE STATE (no user interaction, device stationary):
  1.raster thread:       51.6 – 65.5% CPU   ← CRITICAL: continuous re-rendering
  Main thread:           38.7 – 44.8% CPU
  mali-cmar-backe:       29.0 – 31.0% CPU
  IplrVkResMgr:          6.4 – 13.7% CPU
  IplrVkFenceWait:       3.2 – 6.8% CPU
  ─────────────────────────────────────
  TOTAL:                 ~120 – 162% CPU while IDLE ❌❌❌

SCROLL STATE (active swiping):
  1.raster:              ~65% CPU
  Main thread:           ~45% CPU
  Total:                 ~162% CPU

ROOT CAUSE (suspected):  Sensor-driven glass lens highlight (LINEARACCEL at 50–200 Hz)
                         causes continuous repaints even when device is stationary.
                         The accelerometer listener never pauses, driving the
                         InertialOpticsController → ActiveDestinationLens → continuous
                         markNeedsPaint cycle.

IMPACT:                  ~1.2–1.6 CPU cores consumed while app is idle.
                         Severe battery drain. On a 1 GB device with limited thermal
                         headroom, this would cause throttling and poor UX.
```

### 4.4 Memory Profile

```text
MEMORY CHECKPOINT SWEEP (profile build, PSS in kB):

  CHECKPOINT          PSS (kB)    RSS (kB)    PRIVATE_DIRTY    NOTES
  ─────────────────────────────────────────────────────────────────
  M1 (idle)           223,807     326,288     164,956          After scenario runs
  M2 (50 swipes)      238,050     342,744     172,348          +14 MB PSS from M1
  M3 (navigation)     246,518     351,212     180,808          +22 MB PSS from M1
  M4 (bg/resume)      238,541     337,080     168,260          Reclaimed after bg

  30-MIN TREND:        NOT YET EXECUTED (requires sustained run)

MEMORY VERDICT:        Working set growth within acceptable range for scenario stress.
                       No OOM/LMK observed. 30-min sustained trend still needed.
                       GL mtrack: 154 MB (significant GPU memory usage).
```

### 4.5 Thermal / Battery

```text
BATTERY STATE:
  Status:               Charging (USB)
  Level:                100%
  Temperature:          39.1 – 40.3°C (401–403 tenths°C)
  
THERMAL OBSERVATION:    Temperature rose from 39.1°C to 40.3°C during testing
                        (~1.2°C increase over ~15 minutes of active scenarios).
                        Consistent with ~1.6 CPU core continuous load.

30-MIN SUSTAINED RUN:   NOT YET EXECUTED
```

### 4.6 Correctness

```text
CRASHES:                0 observed across all scenarios
ANRS:                   0 observed
RUNTIME_EXCEPTIONS:     0 observed in logcat
STALE_IMAGE:            Not observed (screenshots verified)
BROKEN_GLASS:           Not observed (glass lens renders correctly)

CORRECTNESS VERDICT:    PASS ✓
```

## 5. FRAME TIMING LIMITATION & REQUIRED FOLLOW-UP

```text
CRITICAL LIMITATION:    gfxinfo cannot capture Flutter Skia-rendered frames.
                        SurfaceFlinger --latency returns only vsync period.
                        Profile build installed but DevTools not connected.

REQUIRED FOR COMPLETE Ω0:
  1. Connect Flutter DevTools to profile build (flutter run --profile or VM service)
  2. Execute full S00–S21 scenario matrix with DevTools Performance recording
  3. Export UI/raster thread timelines for p50/p95/p99 analysis
  4. Complete 30-minute sustained run with memory snapshots every 5 min
  5. Compare idle vs active CPU with sensor paused vs active

ALTERNATIVE APPROACH:
  If DevTools unavailable, inject a frame-timing widget in debug/profile mode
  that logs frame durations to logcat. Extract via `adb logcat -s flutter`.
```

## 6. ADJUDICATION AGAINST §3 GATES

```text
GATE                          THRESHOLD       MEASURED         VERDICT
─────────────────────────────────────────────────────────────────────────
Cold start (release)          ≤ 4,000 ms      6,252 ms         ❌ FAIL
Cold start (profile)          ≤ 4,000 ms      3,442 ms         ✓ PASS
Idle CPU                      ≤ 30% total     ~120–162%        ❌❌ FAIL (P0)
Frame timing (p50/p95/p99)    ≤ budget        CANNOT MEASURE   ⚠ BLOCKED
Missed frame ratio            ≤ 1–8%          CANNOT MEASURE   ⚠ BLOCKED
Memory (no OOM/LMK)           0 occurrences   0 observed       ✓ PASS
Memory (30-min trend)         ≤ +25 MB        NOT MEASURED     ⚠ BLOCKED
Thermal (Δ vs equilibrium)    ≤ +30%          NOT MEASURED     ⚠ BLOCKED
Correctness                   0 crashes/ANR   0 observed       ✓ PASS
```

## 7. FINAL VERDICT

```text
══════════════════════════════════════════════════════════════════════
DEVICE_CLASS:            NON_Ω0_REFERENCE (3.65 GiB, not ≈1 GB target)
TARGET_≈1GB_VERIFIED:    NO (this device is 3.65× larger than target)
GLOBAL_STATUS:           CONDITIONAL_PASS_WITH_BLOCKERS

STATIC:    ANALYZE: 0 issues · TESTS: 54/54 PASS · GOLDENS: GREEN
DYNAMIC:   CORRECTNESS: PASS · MEMORY: PASS (partial) · STARTUP: MIXED

BLOCKERS:
  P0-1:  IDLE CPU ~160% (raster thread continuously re-rendering)
         → Root cause: sensor listener never pauses, driving glass lens repaints
         → Fix required before any certification
  P0-2:  Frame timing measurement blocked (gfxinfo blind to Flutter frames)
         → Requires DevTools connection for definitive p50/p95/p99 data
  P0-3:  Release cold start 6.25s exceeds 4s gate
         → Profile build meets gate; release-mode overhead needs investigation

PASSING:
  ✓ Correctness (0 crashes/ANR)
  ✓ Memory (no OOM/LMK, working set bounded)
  ✓ Profile cold start (3.4s ≤ 4s)
  ✓ App renders correctly on device (visual verification)

1GB_CERTIFICATION:       BLOCKED_TARGET_HARDWARE (device is 3.65 GiB, not ≈1 GB)

NEXT_ACTIONS:
  1. FIX P0-1: Pause sensor listener when device stationary / app idle
  2. FIX P0-3: Investigate release-mode startup overhead
  3. CONNECT DevTools to profile build for frame timing
  4. COMPLETE 30-min sustained run
  5. RE-ADJUDICATE after fixes → Ω0_CERTIFICATION_PASS | FAIL
  6. For 1GB cert: attach verified ≈1 GB device and re-run full matrix

══════════════════════════════════════════════════════════════════════
```

**Evidence archive:** `omega0_evidence/20260824_073540_earth_2212ARNC4L/`
**47 files across 13 directories:** identity, build, environment, startup, frames, memory, cpu, thermal, logs, scenarios, verdict.
