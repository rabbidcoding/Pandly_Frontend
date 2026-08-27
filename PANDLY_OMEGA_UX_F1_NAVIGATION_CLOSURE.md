# PANDLY ΩUX-F1 — NAVIGATION CLOSURE REPORT

Phase 1 · Navigation / Information Architecture / IndexedStack Activation
Date: 2026-08-25 · Flutter 3.38.7 stable · Dart 3.10.7
Authority: `PANDLY_OMEGA_UX_IMPLEMENTATION_PLAN.md` §1.1 (UX-002), X-03 ruling, F1 mandate §0–§73.

---

## 1. BASELINE (frozen before any change)

| Item | Value |
|---|---|
| Source identity | NOT a git repository — identity recorded via file inventory in this report (no VCS snapshot available) |
| Working tree | No VCS; deletions/edits applied directly |
| `flutter analyze` | **0 issues** |
| `flutter test` | **54/54 PASS** |
| Goldens | GREEN (`canvas_motion_golden_omega2_test.dart` — pins TEST_ONLY canvas, untouched) |

Baseline was green → Phase 1 implementation authorized.

## 2. ARCHITECTURE BEFORE

```
MaterialApp.home → HomeScreen (ONLY reachable screen)
  Scaffold
   └─ LiquidGlassView
       ├─ backgroundWidget: Stack[ SafeArea(feed scroll) , pull-pill , search overlay ]
       └─ child:            Stack[ PandlyAdaptiveDock , AttachmentControlCenterOverlay ]

Dock taps mutated `_dockController.selectedIndex` → NOTHING consumed it.
ExploreScreen / ChatScreen / ProfileScreen: IMPLEMENTED_UNREACHABLE (sole importer = dead AppShell).
AppShell: IMPLEMENTED_UNREACHABLE, hosts rival AdaptiveSuperellipseDock + wrong case-2 mapping.
Back button: no PopScope anywhere — Android back exited the app under open overlays.
```

## 3. ARCHITECTURE AFTER

```
MaterialApp.home → HomeScreen (root shell)
  PopScope(canPop:false)                      ← back precedence owner
   └─ Scaffold
       └─ LiquidGlassView                      ← glass context preserved for ALL tabs
           ├─ backgroundWidget: Stack[
           │     ValueListenableBuilder<int>(selectedIndexListenable)
           │       └─ IndexedStack(index)
           │            ├─ [0] TickerMode → KeyedSubtree('pandly_tab_home') → _homeTabBody()
           │            ├─ [1] TickerMode → ExploreScreen('pandly_tab_circles')
           │            ├─ [2] SizedBox.shrink()      (slot = composer morph, not a body)
           │            ├─ [3] TickerMode → ChatScreen('pandly_tab_chats')
           │            └─ [4] TickerMode → ProfileScreen('pandly_tab_profile')
           │     pull-pill (Home-only affordance) ,
           │     search overlay ]
           └─ child: Stack[ PandlyAdaptiveDock , AttachmentControlCenterOverlay ]
```

Single source of navigation truth: `AdaptiveDockController._selectedIndex`
(`ValueNotifier<int>`; exposed via `selectedIndexListenable`). The dock consumes
`ChangeNotifier` notifications; the body consumes the int-only listenable — one
stored value, two consumers, zero drift, and composer typing/focus notifications
still never rebuild the feed (OPT-002 invariant held; regression test passes).

## 4. DESTINATION MODEL (canonical)

| ID | Index | Label | DEFAULT_ICON | SELECTED_ICON | Body | STATE_RETENTION |
|---|---|---|---|---|---|---|
| home | 0 | Inicio | home_outlined | home_rounded | `_homeTabBody` (feed) | YES (scroll, overlays) |
| circles | 1 | Círculos | bubble_chart_outlined | bubble_chart_rounded | `ExploreScreen` | YES |
| create | 2 | Crear | add_rounded | add_rounded | — (dock composer morph) | n/a |
| chats | 3 | Chats | chat_bubble_outline_rounded | **chat_bubble_rounded** (fixed) | `ChatScreen(demoMessages)` | YES |
| profile | 4 | Perfil | person_outline_rounded | person_rounded | `ProfileScreen` (locale switcher live) | YES |

Body index == dock index with ZERO mapping layer (placeholder slot 2).

## 5. APPSHELL ADJUDICATION (mandate §6)

**Decision: D — RETIRE.** Evidence: X-03 prohibits wiring it as root; its case-2
routed to legacy HomeScreen instead of Explore (`app_shell.dart:83-84`); it owns
a rival dock (`AdaptiveSuperellipseDock`, duplicate `DockMode` enum) and a utility
deck belonging to the old IA. Live value transferred BEFORE deletion: demo chat
messages seed (`app_shell.dart:28-31`) moved into `HomeScreen._demoChatMessages`.

## 6. SCREEN REACHABILITY CLASSIFICATION (§29)

| Screen | Classification before | Action | After |
|---|---|---|---|
| HomeScreen (active) | ACTIVE_REACHABLE | WIRE_AS_IS (extracted body verbatim) | ACTIVE_REACHABLE (tab 0) |
| ExploreScreen | IMPLEMENTED_UNREACHABLE | WIRE_AS_IS | ACTIVE_REACHABLE (tab 1) |
| ChatScreen | IMPLEMENTED_UNREACHABLE | WIRE_WITH_MINIMAL_COMPATIBILITY_FIX (demo messages param seeded) | ACTIVE_REACHABLE (tab 3) |
| ProfileScreen | IMPLEMENTED_UNREACHABLE | WIRE_AS_IS (riverpod locale switcher works) | ACTIVE_REACHABLE (tab 4) |
| legacy HomeScreen | IMPLEMENTED_UNREACHABLE | RETIRED (name-collision hazard) | DELETED |
| AppShell | IMPLEMENTED_UNREACHABLE | RETIRED (see §5) | DELETED |

No placeholder surfaces needed (§30): all three wired screens render complete,
honest UI. Known quality limits of those screens are inherited as-is per §31-33
(no redesign in F1).

## 7. STATE OWNERSHIP (§14)

| Concern | Owner |
|---|---|
| Selected destination index | `AdaptiveDockController` (single field) |
| Composer mode/draft/send states | `AdaptiveDockController` |
| Search overlay visibility | `_HomeScreenState` |
| Attachment overlay visibility | `_HomeScreenState` |
| Background/SafeArea/glass context | Root `Scaffold` + `LiquidGlassView` (single; no nested Scaffolds introduced — §13 ✓) |
| Per-tab local state (scroll, filters, joins) | Each destination subtree (retained by IndexedStack) |
| System chrome/insets | Framework; dock reads `MediaQuery` slices as before |

Tab-change reset rule (plan §1.1): switching destination closes the composer
(`saveDraft:true` default), dismisses the search overlay, unfocuses
(`FocusManager.primaryFocus`) — keyboard can never migrate across tabs.

## 8. BACK MODEL (§18-19) — implemented precedence

1. Pushed routes (emoji picker sheet) — handled by Navigator above this scope
2. Attachment Control Center overlay — back closes it
3. Search overlay — back closes it
4. Composer (any mode) — back closes it, draft saved
5. Root destination — `SystemNavigator.pop()` (app exit; NO tab cycling)

Implementation: single `PopScope(canPop:false, onPopInvokedWithResult)` on the
root scaffold. Proven by tests (maybePop asserts overlay dismissed + app alive).

## 9. ACTIVE DESTINATION LENS FIX (§9-10)

Root cause: `_getIconForIndex()` hardcoded a private icon map and ignored
`widget.icon` — selected Perfil rendered `person_outline_rounded`.
Fix (smallest complete): lens now receives the canonical `destinations` list and
renders `destinations[index].activeIcon`; duplicate mapping eliminated (§7).
Icon contract repaired: Chats selected = `chat_bubble_rounded` (filled variant
of the SAME symbol — was outline-in-both-states, Pixel Craft Ledger S2).
Selected-destination Semantics added INSIDE the Positioned (role=button,
selected=true, label) so screen readers announce the active tab (§35); parent-
data chain verified intact (initial wrapper mistake caught by OPT-002 test and
corrected).

## 10. FILES CHANGED

Production (4):
- `lib/features/adaptive_dock/application/adaptive_dock_controller.dart` — selection stored in `ValueNotifier<int>`; new `selectedIndexListenable`; dispose updated
- `lib/features/adaptive_dock/presentation/widgets/active_destination_lens.dart` — `destinations` param replaces unused `icon`; `_iconForIndex/_labelForIndex` from registry; selected-tab Semantics
- `lib/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart` — passes `destinations` to lens
- `lib/features/home/presentation/screens/home_screen.dart` — PopScope back model; IndexedStack body with TickerMode + Keys; transient-layer reset on tab change; Chats icon contract; canonical registry doc-comment; `_homeTabBody` extraction (verbatim)

Deleted (~1,250 dead lines, X-11):
- `lib/app_shell.dart` · `lib/design_system/dock/adaptive_superellipse_dock.dart` (+ dir) ·
  `lib/features/home/presentation/home_screen.dart` (legacy) ·
  `lib/features/home/presentation/widgets/{pandly_bottom_navigation,home_top_toolbar,panda_hero,quick_action_card}.dart` ·
  `lib/features/javascript_lab/` (empty)

Tests (3):
- `test/navigation/dock_navigation_test.dart` — NEW (12 tests)
- `test/regression/cross_wave_omega123_test.dart` — lens host signature
- `test/regression/glass_sensor_omega2_closure_test.dart` — lens host signature

## 11. VERIFICATION RESULTS

| Gate | Result |
|---|---|
| `flutter analyze` | **0 issues** |
| Full suite | **66/66 PASS** (54 legacy + 12 navigation) |
| Goldens | GREEN, zero golden edits required (OLD/NEW/WHY: none — canvas golden untouched; dock had no golden pinning) |
| Ω1 regression | PASS (all OPT suites green) |
| Ω2 regression | PASS (glass/sensor/canvas goldens green) |
| Ω3 regression | PASS (decode-bounds suites green) |
| Ω123 regression | PASS (cross-wave suite green) |

### New navigation proofs (test names)
one dock · home initially selected · Círculos→Explore + filled icon · Chats→filled
icon (hardcoded-persona regression guard) · Perfil→person_rounded (defect guard) ·
scroll round-trip preserved · draft survives back-close + reopen · back closes
attachment overlay · back closes search overlay · selected semantics exposed ·
320dp @ 3.0x scale nav-clean · structural RTL green.

### Test-discovered product truths encoded
- While composing, the dock IS the composer: nav row hidden ⇒ tab switching is
  intentionally impossible mid-composition; draft safety path is BACK.
- Lens icon reflects physical lens position during spring flight; tests pump the
  jelly-spring settle window (~1.2s fake-async) before asserting selected glyphs.

## 12. Ω3 EXTENSION AUDIT (§40-42)

Newly reachable screens reference **zero image assets/providers** (icon + text
only; Profile avatar is an emoji Text). No new decode bounds enter the memory
model; no bundled asset resurrection. **NEWLY_REACHABLE_ASSET_AUDIT: PASS (N/A —
no image call sites wired).**

Note: DS palette/typography and `BentoCard/RoluGlassLens` gain their FIRST live
consumers through these screens — updates the "DS has 0 live consumers" fact
from UX-SYS-001 evidence base (does not change the P2-SYSTEMIC ruling or the
X-06 sequencing plan).

## 13. RESPONSIVE / SEMANTICS (§35-37, §59-61)

- 320dp logical width @ 3.0x text scale: dock subsystem renders and switches all
  four bodies with **zero navigation-origin overflow exceptions**.
- Structural RTL: one dock, destinations reachable, no exceptions.
- Offstage IndexedStack subtrees excluded from semantics tree (verified: single
  selected-destination label; retention asserted with skipOffstage:false).
- Hidden-work guard: every retained destination wrapped in `TickerMode(enabled:
  index==selected)` — Rive/ticker-driven idle work mutes while offscreen and
  resumes on return (resume semantics preserved; §38-39 honored without lifecycle refactor).

## 14. PHYSICAL SANITY

| Item | Result |
|---|---|
| Redmi 12C install/tab-responsiveness/memory/idle | **BLOCKED** — `adb devices` empty (device offline all session) |
| Startup regression vs 3158ms median | **NOT_MEASURED** (device offline). Static analysis: 3 extra ListViews build eagerly (~trivial, static data, offstage paint skipped); risk assessed LOW, must verify on-device next reconnect |
| Idle runtime regression | **NOT_MEASURED** (device offline). TickerMode mitigation in place; banner Timer finding below |

## 15. REGRESSIONS FOUND & HANDLED DURING WAVE (all fixed in-wave)

1. Semantics wrapper around lens broke Positioned parent-data → moved inside (caught by OPT-002 baseline test).
2. Duplicate `didUpdateWidget` removal removed BOTH copies during dedup → restored single copy (caught by new icon tests).

## 16. REMAINING UX FINDINGS (recorded, NOT fixed here — scope discipline §64/68)

| ID | Finding | Destination wave |
|---|---|---|
| RF-01 | Pre-existing content overflows at 320dp: `popular_circles_section.dart:156` (+117px), `:388` (+82px) | Content/craft (UX-028 family) |
| RF-02 | Banner auto-advance Timer still ships (X-05 kill pending) AND now fires while Home is offstage-retained | Phase 3 motion compliance |
| RF-03 | Label/scent: tab 'Círculos' presents ExploreScreen's worlds list | IA copy decision (post-F1) |
| RF-04 | Orphaned l10n keys (`utilityDeckTitle/toolDice/toolVoice/toolMusic/toolSticker`) after AppShell deletion | Phase 2 ARB regen |
| RF-05 | Composer send still fakes success + discards text (home_screen onSend) | Phase 1 epic 1.7 (UX-004) |
| RF-06 | Voice recording unreachable + `Duration.zero` timer lie | Phase 1 epic 1.10 (UX-025) |
| RF-07 | Draft-race 250ms window (UX-026) unchanged | Phase 1 epic 1.3 |
| RF-08 | Retap-active-destination = no-op (documented intentional; scroll-to-top undecided) | Product decision post-beta |
| RF-09 | `bento_blocks.dart` live-consumer status changed after deletions — hygiene recheck | Phase 2 |

## 17. UX SCORE (same rubric, affected dimensions ONLY — §69)

| Dimension | Before | After | Basis |
|---|---|---|---|
| IA / Navigation / Wayfinding | 1.0 | **6.0** | All destinations reachable+different (proven), single source of truth, state+scroll+draft preservation (proven), coherent back precedence (proven), selected semantics (proven). Held below 7 by: scent mismatch RF-03, no deep links, retap policy undecided, Explore/Chat/Profile depth still minimal. |
| Product clarity (partial) | — | improved | Loudest buttons no longer lie about navigation; untested dimensions untouched. |

Unchanged by design: Typography, Color, Roleplay, Trust, Motion, Accessibility
(beyond the one selected-tab Semantics gain), Performance.

Weighted overall (Verdict weights, IA 12%): 2.82 → **≈3.4 / 10**. This is a
navigation-closure delta, NOT a product verdict change.

---

════════════════════════════════════════════════════════════════════
PANDLY ΩUX-F1 — NAVIGATION CLOSURE
════════════════════════════════════════════════════════════════════

STATUS: CLOSED — ΩUX-F1_CLOSURE_PASS (static); physical sanity BLOCKED (device offline)

ANALYZE: 0 issues
TESTS: 66/66 PASS (54 legacy + 12 new navigation)
GOLDENS: GREEN (zero edits; OLD/NEW/WHY = none required)

PRIMARY_DESTINATIONS: home(0) · circles(1)=ExploreScreen · create(2)=composer morph · chats(3)=ChatScreen · profile(4)=ProfileScreen

ACTIVE_REACHABLE_BEFORE: 1
ACTIVE_REACHABLE_AFTER: 4 (home, explore, chat, profile)

APP_SHELL_DECISION: RETIRED (D) — X-03; live value (chat seeds) transferred pre-deletion
INDEXEDSTACK: PASS
STATE_PRESERVATION: PASS
SCROLL_PRESERVATION: PASS
COMPOSER_DRAFT_SAFETY: PASS
BACK_BEHAVIOR: PASS
SEMANTICS: PASS
SELECTED_ICON_CORRECTNESS: PASS
RESPONSIVE: PASS (nav-scoped; RF-01 content overflows recorded)
TEXT_SCALE: PASS (3.0x nav-clean)
RTL_STRUCTURE: PASS
Ω1_REGRESSION: PASS
Ω2_REGRESSION: PASS
Ω3_REGRESSION: PASS
Ω123_REGRESSION: PASS
NEWLY_REACHABLE_ASSET_AUDIT: PASS (N/A — zero image sites in wired screens)
REDMI_PHYSICAL_SANITY: BLOCKED (adb empty)
STARTUP_REGRESSION: NOT_MEASURED (device offline; static risk LOW)
IDLE_RUNTIME_REGRESSION: NOT_MEASURED (device offline; TickerMode mitigation in place)

UX_SCORE_BEFORE: 2.82 / 10
AFFECTED_RUBRIC_SCORE_AFTER: IA/Navigation/Wayfinding 1.0 → 6.0 (weighted overall ≈3.4)

REMAINING_P0: UX-004 truthful send (RF-05) · UX-010 branded error surface · IP asset purge (user-deferred, documented) · push-notification loop backend-gated
REMAINING_P1: overlay coordinator UX-007 (Hero-tag dup, sheet unfocus rules) · persistence UX-023 · comments UX-008 · search results UX-009 · voice honesty UX-025 · feed seam UX-017 · RF-02 banner-offstage timer · RF-03 scent copy
REMAINING_P2: RF-01 320dp content overflows · RF-04 ARB regen · RF-09 bento hygiene · token unification (P2-SYSTEMIC watch)

NEXT_PHASE: read plan — ΩUX-F2 DESIGN SYSTEM SOURCE-OF-TRUTH CLOSURE (or continue PHASE 1 epics 1.2-1.10 client-first; plan sequence governs)

FINAL_DECISION: ΩUX-F1_CLOSURE_PASS — Navigation is real; one dock; one truth;
four reachable destinations; nothing silently destroyed. Physical Redmi
verification owed at next USB window before any beta claim.
════════════════════════════════════════════════════════════════════
