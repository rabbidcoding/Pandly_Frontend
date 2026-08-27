# PANDLY ΩUX MASTER VERDICT
## The Single Authoritative Synthesis of the 251-Section UI/UX Audit

| | |
|---|---|
| **Document ID** | PANDLY-OMEGA-VERDICT-v1 |
| **Date** | 2026-08-25 |
| **Authority** | Supreme over Waves A–H where any conflict exists. `PANDLY_ADVERSARIAL_REVIEW.md` (Wave I) is incorporated by reference and wins every factual dispute against earlier waves. |
| **Inputs** | 14 wave documents (Constitution, IA, Social Loop, Roleplay, Visual, Motion, Accessibility, Trust & Safety, States, Cross-System, Red Team, Pixel Craft, User Journeys, Canvas/Motion Contract) + Adversarial Review |
| **Canonical backlog** | UX-001 … UX-030 (§4 of this document; full detail in Adversarial Review §3) |

---

## 1. EXECUTIVE SUMMARY

### Is Pandly shippable today?

**No.** Not conditionally, not behind a flag, not as a limited beta. Three independent findings each block launch on their own, and they compound:

1. **The shipped binary contains third-party IP art** (Rabbids/Ubisoft, Angry Birds/Rovio, Loona/VivziePop, Lolbit/FNAF, Miss Heed/Cartoon Network) rendering in the main feed — instant delisting/lawsuit exposure the moment any store listing goes public.
2. **Navigation does not navigate.** All five dock destinations render the same HomeScreen. Explore, Chat, and Profile screens exist, work, and are unreachable. The dock lens slides, haptics fire, and nothing changes.
3. **There is no product loop.** The create button fakes a success animation while discarding the message. Nothing persists. Day 2 is indistinguishable from Day 1. Of eleven walked user journeys, exactly one (reactions) is complete.

On top of these, a UGC social app with **zero trust & safety surface** (no age gate, no report/block, no ToS, no CSAM hook) is guaranteed rejection under Apple Guideline 1.2 / Play Families policy before a single user is harmed — which is currently the only mercy in the situation.

### What is Pandly?

A **world-class design system wearing a social app costume**. One screen renders six hardcoded mock posts over an exceptional liquid-glass, superellipse, spring-physics foundation. The craft layer would embarrass most funded startups. The product layer does not exist yet: no backend dependency in `pubspec.yaml`, no persistence package, no accounts, no notifications, no share, no follow — the string "follow" appears nowhere in the codebase.

The numbers tell one story from every angle: social loop health **3.3/10**, roleplay health **2.1/10**, journey completion average **2.86/10**, WCAG 2.1 AA compliance **23%**, trust & safety **≈0.5/10**. Only Pixel Craft (**6.5/10**) scores above water, and it scores above water *because* the underlying geometry and glass engineering is genuinely excellent beneath the token chaos.

### The single-sentence assessment

> **Pandly is a museum-grade set built for a play that was never written — beautiful enough to ship as a demo, broken enough to kill a company if shipped as a product, and recoverable within one quarter because every fatal defect has been located to a file and line.**

---

## 2. SCORECARD

Scores synthesize each wave's own measurement, adjusted per Adversarial Review corrections (see §7). Weights favor launch-blocking dimensions; weights were set before scores were assigned.

| Dimension | Score /10 | Weight | Basis |
|---|---:|---:|---|
| Information Architecture | **2.0** | 12% | 5 dock tabs → same screen; Explore/Chat/Profile unreachable; ~430 lines of working UI dead; zero deep links; one `Navigator.push` in the entire app |
| Social Loop | **3.3** | 10% | Wave C2 direct measurement; distribution 2/10, social graph 1/10, retention 2/10, monetization 0/10 |
| Roleplay | **2.1** | 6% | Wave C3 direct measurement; premise unimplemented (character creation 0/10, role switching 0/10); discovery chrome 7/10 |
| Visual System | **4.0** | 8% | Two live-conflicting color classes, 183 hardcoded hex values, 115 fontSize overrides, 7 spacing-token references codebase-wide; corrected per W1: the "authoritative" design_system palette has **zero live consumers** — every file importing it is dead code |
| Motion System | **4.5** | 7% | World-class spring craft (4 canonical presets) undermined by 13 divergent parameter sets, 30–60 concurrent controllers in scroll, and an idle-CPU stack that fails the baseline device; Wave H BINDING contract defines the fix |
| Accessibility | **2.3** | 9% | 23% WCAG 2.1 AA compliance, 42 issues (18 P0); corrected per W4/W7 — semantics exist in 19 calls across 8 files (not 2) and several contrast rows pass on recomputation, but keyboard support, focus visibility, sub-10px type, and sub-24dp targets remain real failures |
| Trust & Safety | **0.5** | 14% | One orphan comment referencing server sync is the entire safety surface; no age gate, report, block, mute, filter, ToS, guidelines, CSAM hook, teen defaults, or crisis resources |
| States (Error/Loading/Empty) | **2.5** | 8% | Happy-path prototype: one designed error fallback (`AssetImageSafe`), one spinner, zero empty states, dead error enum, faked send success, "Ver 0 comentarios" bug, zero error strings in any ARB |
| Cross-System Coherence | **3.0** | 6% | Search renders under the dock; keyboard lifts the dock over modals; emoji sheet opens behind the keyboard; duplicate Hero tag = latent crash; three unconnected filter systems; every component islands its own state |
| Pixel Craft | **6.5** | 6% | "Excellent bones and no discipline": exemplary geometry engine, sticker stroke system, and glass stacking — beside 27 shadow recipes, 9 brand reds, 7 border weights, 19 font sizes, 3 counter formatters |
| Journey Completion | **2.9** | 10% | Wave G direct measurement: **2.86/10** across 11 journeys; J8 Reactions (8.5) is the only complete journey; J3 Creation actively lies |
| Performance | **3.5** | 4% | Idle budget blown on baseline device (breathing lens + game-interval sensor + 10 badge pulses + banner timer + Rive); 41MB emoji bundle; eager Column feed with full-resolution decodes; offset by genuine scroll smoothness, shader warmup, and Ω0-R root-cause science |

### **WEIGHTED OVERALL SCORE: 2.8 / 10**

Interpretation bands: 0–3 = prototype · 3–5 = alpha · 5–7 = beta · 7–8.5 = shippable · 8.5+ = competitive. **Pandly is a prototype.** That is a statement of fact, not of hopelessness — prototypes become products through the ranked list in §4, and the audit set has already priced that work.

---

## 3. THE THREE EXISTENTIAL ISSUES

Each of these alone prevents launch. Evidence citations carry Adversarial Review verification status (V = independently re-derived, correct).

### Existential Issue #1 — Third-party IP assets in the shipped binary (UX-019)

**Evidence:** `assets/Post_Mockups/` contains and bundles (via pubspec) rabbid_\*.jpg ×4, angry_bird_listening.jpg, loona_profile.jpg, lolbit_profile.jpg ×2, miss_head\*.jpg ×3, pomni_profile.jpg [V22]. These render in the main feed of the running app. Correction applied: the binary totals ≈62MB, not "70MB+" — `assets/Games_Rive/` is not listed in pubspec and does not ship [W9]. Direction unchanged; the infringing directory ships today.

**Impact:** Store delisting on first complaint without court argument; Ubisoft/Rovio enforcement is corporate and fast; FNAF/Hazbin rights-holders are historically protective. Under the repo's AGPL-3.0 license, redistributing infringing assets is additionally incompatible with §6 source obligations. At 500k users a delisting is functionally bankruptcy. Probability-weighted, this is the single cheapest catastrophe to prevent in the entire program.

**Fix outline:** Purge the directory; replace with original art (mock data needs no real fandom imagery); add a CI asset hash ban-list so this class of defect cannot recur. Effort: **S** (hours). It is rank #1 of the revised top-20 precisely because it costs almost nothing and blocks everything.

### Existential Issue #2 — Navigation is dead (UX-002)

**Evidence:** `main.dart:52–54` mounts HomeScreen directly; grep confirms no importer of `app_shell.dart` [V7]. All five dock destinations mutate `selectedIndex` and render the same HomeScreen body — no switch exists (`home_screen.dart:146–469`). ExploreScreen, ChatScreen, ProfileScreen are complete and reachable only from the dead AppShell, whose case 2 itself routes to the wrong screen [V8]. ~430 lines of *working* UI (chat with bubbles/timestamps, language switcher, explore worlds) sit orphaned.

**Impact:** The app's core mental model — a tab bar — is false advertising on every session for every user. The dock is the most polished element on screen; it demonstrates motion implying progress that never arrives, which journeys J7/J10 identify as the worst kind of feedback. No navigation means no profiles, no chats, no discovery — i.e., no social app.

**Fix outline:** Per contradiction resolution X-03, **do not resurrect AppShell** (that would revive the duplicate dock, the utility deck, and the wrong index mapping). Switch the HomeScreen body on `_dockController.selectedIndex` (IndexedStack), wiring the existing screens; delete AppShell, the legacy HomeScreen, the second dock, and orphan widgets. Reset overlay/composer state on tab change. Effort: **M** (~1 week). Unlocks 4+ journeys simultaneously.

### Existential Issue #3 — No product loop exists (composite: UX-003, UX-004, UX-023)

**Evidence:** The composer fakes a 600ms delay then always reports success while discarding the message (`home_screen.dart:436–441`) [V17]. 15+ tap handlers are `() {}` no-ops across surprise cards, rooms, circles, post headers, comments, menus [V9]. Zero persistence packages in pubspec; reactions, joins, and drafts die with the process. The string "follow" does not exist in the codebase. Red Team threat #1 (probability 1.0, impact fatal).

**Impact:** Creation lying is worse than creation missing — it teaches users the app deceives them (J3 verdict: median abort ~25s). With no persistence there is no Day-2 delta; with no dead-tap repair there is no Day-1 depth. Nothing retains anyone because there is nothing to retain anyone *to*. Every other investment (glass, springs, emoji volume) depreciates to zero while this holds.

**Fix outline:** In order — (a) make the composer truthful: publish into a locally persisted feed or relabel honestly, and render the existing-but-dead error enum; (b) wire-or-disable all dead taps (minimal detail sheets count); (c) add `shared_preferences` persistence for reactions/joins/drafts/published posts; (d) then ship ONE real backend loop (post → react → notify → return) on managed infrastructure within 90 days of deciding to — Red Team kill criterion #2 makes that deadline itself a pivot trigger. Client-side effort: **M**; backend loop: separate track.

---

## 4. CANONICAL ISSUE REGISTRY SUMMARY

UX-001…UX-030, grouped by theme. Severity reflects the revised priority order (Adversarial Review §6). Effort: **S** ≤1 day · **M** ≤1 week · **L** >1 week. **This registry is the sole backlog source** — an implementation plan assembled by concatenating the wave recommendation tables would contain ~35–40% duplicate line items.

### Theme A — Legal & Safety (ship-blockers)

| ID | Issue | Severity | Effort |
|---|---|---|---|
| UX-019 | Third-party IP assets in binary (Rabbids/Rovio/ViziePop/Cawthon/CN) | **FATAL — blocks listing by itself** | S |
| UX-018 | T&S baseline absent: age gate, report/block/mute, filters, ToS/guidelines, CSAM ingest slot, teen defaults, crisis resources, deletion/export | P0 — guaranteed store rejection; schema now, stubs pre-backend | M–L |

### Theme B — Core Function (the app must do what it shows)

| ID | Issue | Severity | Effort |
|---|---|---|---|
| UX-002 | Dock destinations don't navigate; Explore/Chat/Profile unreachable; AppShell + second dock dead | P0 | M |
| UX-003 | 15+ dead tap handlers (surprise cards, rooms, circles/ver-todos, post header/menu/comments/view-all) | P0 | M |
| UX-004 | Create loop lies: fake send success, message vanishes, no template/format picker | P0 | M |
| UX-025 | Voice recording unreachable + `Duration.zero` lie + false drag-cancel label | P0 | S |
| UX-008 | Comment journey broken: reply/thread missing, view-all dead, "Ver 0 comentarios" bug | P0 | S–M |
| UX-009 | Search dead-end: excellent gesture, void query lifecycle | P0 | S |
| UX-017 | Feed architecture: eager Column of const mockPosts; no builder/slivers/repository/timestamps — must land **before** backend | P0-pre-backend | M |
| UX-023 | Persistence layer absent (reactions/joins/drafts die with process) | P1 | S–M |
| UX-027 | Three stacked filter systems, none connected | P1 | M |
| UX-020 | Share/repost/virality absent (fold into UX-003 post-action sheet) | P1 | M |
| UX-021 | Push notifications/retention loops absent (streaks, badges, unread) — **blocked on backend**; client priming/badge affordances only | P1 | L |
| UX-022 | Character creation / role switching nonexistent — re-staged P0→**P1** per X-08 pending product-loop decision | P1 | L |

### Theme C — Truthfulness & State Machinery

| ID | Issue | Severity | Effort |
|---|---|---|---|
| UX-010 | Global crash/error surface absent (ErrorWidget.builder, FlutterError.onError, branded ErrorStateView) | P0 | S |
| UX-011 | Skeleton/loading/empty states absent app-wide; spinner clashes with glass | P0 | M |
| UX-024 | Localize hardcoded strings (Spanish-only dock, pull-pill); author state strings into 7-locale ARBs alongside components | P1 | S |
| UX-029 | Lottie errorBuilder missing on pills/picker (red-box risk in release) | P1 | S |
| UX-026 | Draft race in close/openComposer delayed closures (250ms window wipes restored draft) | P2 | S |
| UX-030 | Pull-to-search false-triggers during flings; future pull-to-refresh collision | P2 | S |

### Theme D — Overlay & Interaction Coherence

| ID | Issue | Severity | Effort |
|---|---|---|---|
| UX-007 | Overlay layering/back-gesture chaos: search under dock, keyboard lifts dock over modals, emoji sheet behind keyboard, no PopScope anywhere, duplicate Hero tag (latent crash) | P0 | M |

### Theme E — Performance & Motion Discipline (Wave H owns execution)

| ID | Issue | Severity | Effort |
|---|---|---|---|
| UX-005 | Idle-animation stack on baseline device: sensor@gameInterval→setState, breathing lens, 10 badge pulses, banner timer, Rive autoplay; no visibility gating. Execute Week-1 KILL list | P0 | M |
| UX-006 | Emoji bundle: 41MB/523 Lottie files in APK, grid animates ~all visible cells → slim to 9 bundled + CDN manifest + LRU cache (−40MB APK) | P0 | L |
| UX-015 | Reduced-motion not honored globally; MotionTier ladder needed (Wave H §6 fully specified) | P0 | M |

### Theme F — Design System Unification

| ID | Issue | Severity | Effort |
|---|---|---|---|
| UX-001 | Duplicate token systems: 2× PandlyColors, 2× PandlyTypography (+font-name mismatch), 3× radii, 2× ThemeData — and per W1, **all 10 files importing the design_system palette are dead code; the live tree is 100% core-palette**. Sequence: port missing tokens to DS → mount ThemeData → migrate 20 live files → delete core | P0-foundational | L |
| UX-028 | Pixel-craft violations on live surfaces: chat icon pair, nested radii in deck, 27 shadows→5 elevation tokens, 9 reds→4, border-weight canon, gutter 12-vs-16, formatter M-branch bug, ⋯ teaser fade | P1 (batch) | M |

### Theme G — Accessibility (scope corrected by W4/W7/X-09/X-12)

| ID | Issue | Severity | Effort |
|---|---|---|---|
| UX-012 | Screen-reader gaps on live surfaces: no semantics on posts/reactions/chips/tabs/images; alt-text missing. Template off the existing dock/sticker patterns | P0 | M |
| UX-016 | Touch targets <24dp on live widgets (reaction pills, circular pills, join button, ver-comentarios link) — fix via slop expansion, not resize | P0 | S |
| UX-014 | Contrast failures on glass composites + sub-10px functional type — **recompute ratios first**; the wave tables contain arithmetic errors (W2/W7) | P0-after-recompute | M |
| UX-013 | Keyboard/focus support absent outside stickers — P2 for touch-first mobile; revisit if web/desktop ships | P2 | M–L |

### Demotions recorded for the record (from Adversarial Review §6)

Push notifications as standalone P0 → blocked on backend. Character wizard + role switching → P1 behind the loop decision. Standalone share epic → folded into UX-003. Keyboard-navigation-everywhere → P2. Skip-nav/landmarks/live-regions → P1, not beta blockers. Canvas-background gating (Motion P0-2, A11y #10) → **struck entirely**: dead code (W6). Post-detail and room-detail as separate epics → merged into UX-003 as minimal sheets.

### Explicitly declared out of audit scope (Adversarial Review §4 gate condition)

No wave audited: auth/onboarding flows, app icon/splash compliance, notification permission priming UI, settings IA beyond privacy, localization QA/RTL go-no-go, tablet/foldable/landscape layouts, store listing assets/Data Safety form, crash-reporting/analytics tooling selection, forced-upgrade flow (`Upgrade.json` sits unused at repo root), web/desktop viability, test-coverage inventory, and license-compliance surface (in-app licenses screen; AGPL obligations). **These gaps are hereby declared out of scope of Waves A–H and must be commissioned before public beta** — the AGPL question specifically is a board-level business decision, not an engineering one, and is cheapest to answer before backend contracts are drafted.

---

## 5. WHAT IS GENUINELY EXCELLENT

Honesty cuts both ways. The following are real, verified strengths — the reason this verdict says "recoverable" rather than "abandon."

1. **The superellipse geometry engine** (`pandly_geometry.dart`). Exponent ladder organic 3.5 → modal 4.8 with control-point length derived from exponent [V5]. Pixel Craft's finding stands: this is *real geometric continuity, not decoration* — the kind of system Apple ships. Its only flaw is that nothing enforces it.

2. **The sticker stroke system.** Proportional white stroke at `fontSize × 0.18` with keyline ×0.025 and inner-line ×0.012 across five presets — consistent, scalable, correct — plus textbook multi-stop gradient economy in the sticker painter. One rogue (the space-hero hand-built title) proves the system by violating it.

3. **The reaction system — the one finished journey (J8, 8.5/10).** Browse 523 animated emojis → pick → personal-pill mechanic → spring overshoot pop → toggle off, in ~4 seconds time-to-value. Personal custom reactions are a genuinely novel self-expression mechanic modeled correctly against the backend contract docs. Best-in-class versus Instagram's 8 fixed reactions.

4. **Glass craft.** `PremiumGlassSurface` is the best-engineered surface in the app: drop shadow → squircle border → diagonal sheen → top specular line → optional refraction, layered in physically plausible order, with soft/medium/elevated moving in lockstep. The dock morph (nav⇄composer) is the best transition in the product; pull-to-search with progressive haptics is arguably the best-implemented gesture in the app.

5. **The 523-emoji picker — engineered, not just big.** Catalog matches the bundle exactly, including numbering gaps [V16, verified twice]. 44dp grid targets. The problem is delivery (bundled weight), not construction — Wave H's lazy-load contract preserves the asset base while cutting the APK by 40.6MB.

6. **Test suite discipline.** Regression tests from the Ω-waves exist and run; Wave H specifies CI-enforceable acceptance tests (idle-ticker budget, spring purity greps, golden regeneration rules) that most funded teams never write. The instrumentation culture precedes the product it protects.

7. **Ω0-R root cause science.** When idle CPU exploded, the response was measurement, root-cause isolation down to the exact event chain (sensor@gameInterval → spring step → notifyListeners → setState → fragment shader), emergency removal of the offending widget, and certification documents. The Adversarial Review confirms the removal stuck [W6]. That is how a mature engineering org behaves under fire.

8. **The audit set itself.** 30 of 30 spot-checked file:line citations resolved to accurate code — rare discipline in audits of this size, and the reason this verdict can be written with confidence.

---

## 6. STRATEGIC RECOMMENDATION

### The options

- **(A) Fix-and-launch social app** — execute the canonical registry through Theme B, ship one real backend loop, geo/community-fenced beta.
- **(B) Pivot to AI companion / roleplay studio** — singleplayer-viable, Character.AI-adjacent, keeps character IP and glass craft, sidesteps cold-start.
- **(C) Design-system / product showcase** — license the visual system; abandon the product.

### Recommendation: **Option A — executed as a staged, fenced beta with pre-committed pivot triggers that lead to B.**

Reasoning, grounded in the evidence:

1. **A is the cheapest path to a real product because the product already half-exists.** Revised-top-20 ranks 1–9 (IP purge → navigation → dead taps → truthful create → crash surfaces → overlay coordinator → voice wiring → comments → search) are weeks of client-side work against UI that is largely *built and orphaned*. Option B, by contrast, requires building from zero the one layer with no footprint whatsoever: roleplay health is 2.1/10 with AI integration scored 0/10 — no character system, no memory, no prompt pipeline. B is a new product that happens to reuse a theme; it is not a pivot of this codebase so much as a restart wearing it.

2. **The one provably finished thing in Pandly is social.** The reaction loop (J8, 8.5/10) is the only complete journey. The engagement chrome — bento rooms, circle cards with avatar stacks, FOMO signage — demonstrably produces intent (journeys record FOMO spikes, curiosity, anticipation). The deficit is entirely connective tissue: navigation, truthfulness, persistence, backend. You fix deficits in what exists before you build what doesn't.

3. **Cold start — B's strongest argument — is addressable inside A, but B's moderation advantage is partly illusory.** Red Team's own mitigation for cold-start is not "become singleplayer"; it is *launch fenced*: one city, seeded communities, ≥500 users per community, with D7/D10 retention gates. An AI-companion product carries its own minor-safety regime (emotional-dependency guidance, EU AI Act exposure) that no audit has scoped — swapping one unspecced compliance surface for another.

4. **The pivot option has an unverified foundation.** The Red Team's platform trigger assumes "the Flutter codebase already targets web" — flagged by the Adversarial Review as unverified, with shader/Impeller dependencies likely breaking web. Before B is viable as a fallback, that assumption needs testing. A does not depend on untested assumptions.

5. **C is rejected decisively.** Licensing a design system whose flagship consistency principle cited the wrong files (W1), whose two color systems have never met in a live tree, and whose token layer is described by its own auditor as "two systems sleeping in one bed" means fixing UX-001 first anyway — at which point the system's value is realized inside the product it was built for. A showcase also forfeits the working product surfaces and the team's evident product ambition.

6. **Governance that makes A honest.** Adopt Red Team's kill criteria verbatim as pre-commitments: two seeded launches with D7 <10% or D30 <4% → execute pivot B; loop not shippable within 90 days of the decision → the team is a design team, reassess; any CSAE-adjacent incident or projected moderation cost >$0.05/DAU → kill stranger-mechanics immediately (they are deferred from v1 regardless, per the T&S/Red-Team/X-08 consensus: posts, circles, and asynchronous spaces first; Meet/Voice/Bottle and live rooms stay behind the moderation maturity line).

**Preconditions, non-negotiable, in order:** UX-019 (this week) → UX-002/003/004/010 (weeks 1–3) → UX-017 feed seam (before any backend) → UX-018 safety stubs + age gate (before ANY public build) → AGPL/business decision escalated to Pandly Inc. before backend contracts are drafted → then the managed-infrastructure loop, fenced beta, and the measurement gates above.

---

## 7. CORRECTIONS REGISTER

Downstream readers must never encounter the following claims. Each earlier-wave statement is superseded by the corrected fact. Source: Adversarial Review §1.2, verified against code.

| # | Earlier claim (source wave) | Corrected fact |
|---|---|---|
| **W1** | Constitution P9: "ChatScreen uses `core/theme` colors and HomeScreen uses `design_system` colors" | **Reversed.** Live HomeScreen imports **core**; ChatScreen imports **design_system**. Worse: every one of the 10 files importing DS colors (AppShell, legacy home, chat, explore, profile, bento, dock, theme) is **dead code**. The live tree is 100% core-palette. Migration scope: ~20 live files, not 5. |
| **W2** | Constitution P4: mutedGray (#7D8592) on graphiteMist (#17191D) ≈ 3.2:1 — below AA | Recomputed: **4.73:1 — passes AA**. The Constitution's only quantitative accessibility example was arithmetically wrong; legibility-at-small-sizes remains real but is a different issue. |
| **W3** | Social Loop: "CircleDiscoveryOverlay" exists; circle tap "shows overlay but no feed" | **No such class exists anywhere.** Line 249 is a null callback — tapping a circle does *nothing*. The failure is total, not degraded. |
| **W4** | Accessibility: "Semantics used in exactly 2 places"; Visual: "27 refs" | **19 `Semantics(` calls across 8 files** (dock system, stickers, room cards). The dock/sticker families already model the pattern; ~70% of interactive *other* surfaces lack semantics. A11y effort estimates drop accordingly; "no screen reader support" is overstated. |
| **W5** | Social Loop §7.3: "970+ bundled emojis" | **523** Lottie JSONs (verified twice). |
| **W6** | Motion C5 P0-2 & A11y rec #10: gate/pause the canvas background's repeat() — "stops continuous CPU drain" | `PandlyInteractiveCanvasBackground` has **zero usages** — removed in Ω0-R and confirmed by grep. It burns no cycles. Both P0s attacked dead code and are struck. Canvas survives only as Wave H's conditional revival path. |
| **W7** | Accessibility §1.4.3 contrast table (textTertiary "~3.4:1 → P0"; textDisabled "~2.0:1"; textSecondary "~5.3:1") | Composites on black: textTertiary **4.56:1 → passes AA**; textDisabled **2.48:1**; textSecondary **8.63:1**. The claimed P0 row passes; direction of others holds but numbers cannot drive remediation without recomputation (hence UX-014's measure-first mandate). |
| **W8** | Pixel Craft ship-order #1: opaque black shadow at `pandly_bottom_navigation.dart:141`; related rows citing that file | `PandlyBottomNavigation` has **zero usages** (orphaned, along with panda_hero, home_top_toolbar, quick_action_card). The top ship-order item edits a ghost. Transfer the opaque-shadow *pattern* to the live `ActiveDestinationLens` inventory; delete orphans (X-11). Its live sibling finding (Chats tab icon pair, `home_screen.dart:65`) survives. |
| **W9** | Red Team: binary carries "~70MB+ of assets"; 7.6MB Rive games counted; emoji at `pubspec.yaml:58` | `assets/Games_Rive/` is **not in pubspec** → `wrong_way_racer.riv` (7.9MB) does not ship. Bundled total ≈ **62MB**. Emoji declaration is at line **60**. Direction unchanged: still egregious. |
| **W10** | Visual §1.2 header: "DS color imports (5 files)" then lists 9 items | Actual: **10 files** including relative imports — and all 10 are dead-code paths (reinforces W1). The "authoritative" palette has no live consumer. |

### Standing contradiction resolutions (binding)

X-01 canvas gating struck (dead code) · X-02 Constitution must replace its AppShell exemplar and reverse its color example · X-03 **IndexedStack body-switch adopted; wiring AppShell as root is prohibited** · X-04 semantics re-baselined at 19 calls/8 files · X-05 banner auto-advance is KILLED per Wave H (build no pause controls) · X-06 token migration sequenced DS-first, then flip 20 live files, then delete core · X-07 adopt emoji slimming despite Social Loop's praise of volume · X-08 Roleplay P0-1/P0-2 demoted to P1 behind the product-loop decision · X-09 touch-target standard is 24dp AA minimum + 44dp slop where layout allows · X-10 States package lands weeks 1–2, repository seam weeks 2–3, then the loop · X-11 delete orphans first; transfer live findings · X-12 Motion C5's blanket hit-target ✅ is wrong; fix the four named widgets, don't relitigate the pattern.

### Arithmetic corrections carried throughout this verdict

Hardcoded colors: **183** (not 193) outside token files; `Colors.*`: **258** (claimed 255) · Dart files: **87** (not ~90) · locales: **7 supportedLocales** (en, es, es-MX, pt, pt-BR, de, fr), 6 picker chips, 5 generated classes · emojis: **523** · binary assets: **≈62MB** · Semantics calls: **19 across 8 files**.

---

## 8. VERDICT STATEMENT

Pandly is **not shippable today**, and this document is the finding of record establishing why: the binary carries third-party IP art that guarantees delisting or litigation on first contact with a storefront; the navigation shell accepts input and returns nothing, leaving three complete screens permanently unreachable; the create flow animates success for actions that never occur; nothing persists, nothing notifies, nothing connects; the trust-and-safety surface required of any UGC product touching a minor-heavy audience is absent in full; and the state, accessibility, and cross-system layers assume a happy path that real users will depart within their first two taps. Against that ledger stands work of unusual quality — a geometry engine with real mathematical continuity, a proportional sticker-stroke system, the best-engineered glass surface this reviewer has audited, one genuinely complete and delightful engagement loop, a performance contract most teams could not write, and a root-cause discipline that diagnosed its own crisis to the exact function call. The weighted condition of the product is **2.8/10 — a prototype**, and prototypes are not indictments; they are inventories. Every fatal defect named here has been located to a file and a line, priced in effort, and ordered against every other; the distance between Pandly and a defensible, fenced, honest beta is measured in weeks of known work, not quarters of unknown ones. Accordingly, the verdict of this audit program is: **DO NOT LAUNCH; DO NOT ABANDON. Purge the assets, wire the navigation, make creation true, build safety in before the first backend byte, take the AGPL question to the board, and ship one real loop to one fenced community — with the pre-committed retention gates that decide, on evidence, whether Pandly becomes a social app or hands its exceptional craft to the companion product waiting in option B.**

**This document closes the ΩUX audit program (Waves A–I). The canonical issue registry UX-001…UX-030 herein is the sole backlog of record. Where any prior wave contradicts this document or its incorporated Adversarial Review, this document prevails.**

*— ΩUX Master Verdict, 2026-08-25*
