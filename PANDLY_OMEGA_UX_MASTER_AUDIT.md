# PANDLY ΩUX MASTER AUDIT — CAPSTONE
## Unified Close-Out of the ΩUX Audit Program (Waves A–K)

| Field | Value |
|---|---|
| Document | `PANDLY_OMEGA_UX_MASTER_AUDIT.md` |
| Date | 2026-08-25 |
| Role | Capstone — collapses all specialist waves into one decision document. References; never duplicates. |
| Authority | Closes the program opened by `PANDLY_OMEGA_UX_MASTER_VERDICT.md`. Hierarchy of proof: **code > Adversarial Review (Wave I) > batch-1 specialist artifacts > Master Verdict v1 > early waves.** |
| Inputs (batch-1) | Council Research · Screen-State Atlas · Motion Physics Matrix · Design System Audit · Competitive UX Benchmark · Visual Craft Ledger · Canvas/Motion Contract |
| Governance inputs | Master Verdict · Adversarial Review (W/X binding) · Implementation Plan (Wave K) |
| Production impact | **None. Read-only audit. Zero production files modified.** |

---

## §0 AUDIT SCOPE & METHOD

**Audited surface.** Exactly one surface is user-reachable and therefore auditable as product: **HomeScreen** (`lib/features/home/presentation/screens/home_screen.dart`, mounted at `main.dart:52–54`) — taxonomy **ACTIVE_REACHABLE** per the Atlas. The app is a single screen plus six overlays; "navigation" is a state machine mutating an integer nobody renders (`home_screen.dart:417–435`).

**Out of scope as product, in scope as evidence.** `ExploreScreen`, `ChatScreen`, `ProfileScreen`, `AppShell`, the legacy bento HomeScreen, and `AdaptiveSuperellipseDock` are **FUTURE/UNWIRED** (`IMPLEMENTED_UNREACHABLE`/`DEAD` — Atlas §1/§3). They are treated separately as drift risk and wire-targets (they matter to UX-002 sequencing and DS-001 escalation), never scored as user experience.

**Method.**
1. Every factual claim carries a `file:line` pointer re-derived by the specialist artifacts and spot-checked by the Adversarial Review (**30/30 sampled citations resolved exactly**, V1–V30).
2. Where artifacts conflict, the binding correction register governs: **W1–W10** errata and **X-01–X-12** resolutions (`PANDLY_ADVERSARIAL_REVIEW.md`). Most consequential: the live tree is 100% core-palette (W1/W10); the canvas background is dead code (W6/X-01); the famous opaque-shadow S1 edited a ghost (W8/X-11).
3. Expert-lens judgments in §1 are scored **only from verified council members**; the seven verification-failed dossiers are excluded from weighting (note under the matrix).
4. Scoring bands and weights in §5 are carried unchanged from the Master Verdict; only evidence-revised dimensions move, each with a stated justification.

**Doc aliases used throughout:** Council = `UX_COUNCIL_RESEARCH_PANDLY.md` · Atlas = `PANDLY_SCREEN_STATE_ATLAS.md` · Matrix = `PANDLY_MOTION_PHYSICS_MATRIX.md` · DS Audit = `PANDLY_DESIGN_SYSTEM_AUDIT.md` · Benchmark = `PANDLY_COMPETITIVE_UX_BENCHMARK.md` · Ledger = `PANDLY_VISUAL_CRAFT_LEDGER.md` · Contract = `CANVAS_MOTION_PRODUCT_CONTRACT.md` · Verdict = `PANDLY_OMEGA_UX_MASTER_VERDICT.md` · Adversarial = `PANDLY_ADVERSARIAL_REVIEW.md` · Plan = `PANDLY_OMEGA_UX_IMPLEMENTATION_PLAN.md`.

---

## §1 UNIFIED_EXPERT_LENS_MATRIX

Mandatory collapse of the expert-lens passes onto the ten HomeScreen surfaces. Scale 1–5 per lens (5 = embodies the doctrine). Every judgment is grounded in a specialist artifact, not opinion.

| SCREEN | JOBS | IVE | KARE | ATKINSON | BRICHTER | DUARTE | AU | CHURCHILL | ZHUO | STEWART | WALKIN | BUXTON | OFFICE_DISCOVERABILITY | SYNTHESIS |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| **Dock+Lens** | 1 · steers nothing, fails how-it-works | 5 · glass physics materially honest | 2 · lens renders wrong icons | 2 · prefetch feeds nothing | 4 · drag obeys mass honestly | 2 · motion promises, nothing changes | 2 · every tap debits trust | 2 · ritual destinations unreachable | 1 · interface lies subconsciously | 2 · broken for every outlier | 4 · sub-100 ms drag response | 3 · natural gesture, arbitrary mapping | 1 · visible features functionally absent | masterpiece actuator, disconnected drivetrain |
| **Feed post card** | 2 · header/menu/comments dead | 3 · deliberate chrome-free spine | 2 · four avatar treatments collide | 2 · authorship affordances inert | 2 · smooth scroll, 40-second exhaustion | 2 · mixed physics one gesture | 2 · repetition reads as abandonment | 1 · social nodes are paintings | 2 · "Ver 0" shames silence | 2 · outlier states unhandled | 4 · crisp press feedback | 2 · alternatives never explored | 2 · ⋮ promises, delivers void | pretty mural, social nodes painted |
| **Reaction system** | 5 · the one working journey | 4 · warm reduction, certified recipe | 3 · 523 words, no dictionary | 5 · personal pills feel owned | 4 · velocity-seeded honest pop | 4 · motion originates at touch | 5 · speed here builds trust | 4 · expression as social ritual | 3 · honest today, amnesia tonight | 4 · outlier expressives served | 5 · flow-budget compliant | 3 · novel mechanic, unbounded palette | 3 · discoverable entry, dead overflow | the finished product hiding inside |
| **Composer entry (+)** | 1 · celebrates destroying your words | 3 · craftiest lie in app | 3 · token cursor, rogue reds | 1 · tool deletes the work | 1 · fabricated delay, fabricated success | 2 · truthful travel, false arrival | 1 · worst trust tax levied | 1 · creation ritual decapitated | 1 · success state is fraud | 1 · scale multiplies betrayal | 2 · fast road off cliff | 1 · create costume, chat actor | 1 · prime slot, wrong promise | the app's most expensive lie |
| **Search overlay** | 1 · query enters, nothing exits | 4 · genuinely lovely spotlight glass | 3 · legible chrome, legible hint | 2 · tool with no output | 4 · rubber-band physics exemplary | 3 · teaches causality, betrays it | 1 · slot machine, empty payline | 2 · ignores cohort's front door | 2 · manufactures hope, delivers blankness | 2 · punishes search-native generation | 4 · escalating haptics responsive | 1 · five-minute sketch prevents this | 2 · two doors, no room | world-class gesture, void payoff |
| **Emoji picker** | 4 · picks, pops, toggles reliably | 3 · coherent except corner trespass | 4 · emotional alphabet at thumb-size | 4 · honest backend seams | 2 · fifteen tickers one sheet | 3 · curve impersonates missing morph | 2 · install tax, forever | 4 · identity currency, well minted | 3 · scale without wayfinding | 3 · depth outruns ergonomics | 3 · first-open hinges on slimming | 3 · delivery redesign competently specified | 3 · enterable, unnavigable inside | working delight, delivery debt |
| **Banner carousel** | 3 · renders well, moves uninvited | 4 · continuous depth scale certified | 3 · radius family respected | 3 · invisible machinery sound | 1 · timer spends user battery | 1 · motion without meaning, literally | 2 · unrequested motion taxes calm | 2 · megaphone, not conversation | 2 · moving furniture strains trust | 2 · low-end devices pay most | 2 · decode jank breaks flow | 2 · alternative never argued | 2 · position unknowable, indicator absent | certified craft, sentenced motion |
| **Profile status header** | 2 · avatar opens wallet instead | 4 · squircle discipline at 7 dp | 3 · mixed weights at rest | 2 · identity hardcoded, literally | 4 · presses properly velocity-seeded | 4 · tilt earned, symmetric rest | 3 · calm face, twitching hands | 3 · presence visible, persona locked | 3 · presence claim currently harmless | 2 · 145 dp badge, zero payload | 5 · 44 dp slop, gold standard | 3 · half-answers identity query | 1 · three buttons, three lies | polished face, dead hands |
| **Control center** | 2 · settings button closes overlay | 2 · refraction of nothing | 3 · playful bento, rogue hairlines | 3 · hidden Poker-Face craftsmanship | 2 · thirteen filters, zero visuals | 4 · shared-element flight works | 3 · easy exit, unclear purpose | 2 · personhood rendered as wallet | 2 · currency without meaning | 3 · rewards curious outliers | 4 · instant, scene-scoped Lottie | 4 · dismissal overdetermined, good | 1 · settings leads nowhere | wealth HUD, refracting nothing |
| **Ambient background** | 2 · no job, real cost | 2 · churns instead of breathing | 2 · noise lacking vocabulary | 4 · Ω0-R surgery exemplary | 1 · idle stack fails 12C | 1 · no finger, no meaning | 1 · battery drained silently | 1 · nonconsensual attention capture | 1 · ten pulses, ten anxieties | 1 · fails at hundred million | 2 · competes with actual content | 3 · revival properly gated | 2 · noise hides the signal | silence is the feature |
| **MEAN** | 2.4 | 3.4 | 2.8 | 2.5 | 2.6 | 2.4 | 2.1 | 2.3 | 2.0 | 2.2 | 3.5 | 2.5 | 1.7 | — |

**Cell anchors (traceability).** Dock+Lens: Atlas §2#1/#10, Ledger §1 (C1/C2 certified; icon-map S2), UX-002. Post card: `post_card.dart:37–46`, Ledger §2–3, J2/J4. Reaction: J8 8.5/10, Ledger §4 (C6–C8), Benchmark D3=4. Composer: `home_screen.dart:436–441` [V17], Atlas §2#2–5, J3. Search: Atlas §2#7–8 (no `onChanged`/`onSubmitted`), J9. Emoji: Atlas §2#16, Ledger §7 (B6), Contract A10/§7.2. Banner: Ledger §6 (C11 certified; indicator absent), Contract A9/X-05. Header: Ledger §11 (C15/C17/C18), `profile_status_header.dart:194,202,216`. Control center: Atlas §2#9, Ledger §12 (B10), `home_screen.dart:459–463`. Ambient: Ω0-R removal, Contract §1.1 (A1–A9), Matrix §4.

**Exclusion note (binding).** Seven council dossiers failed independent verification and are **excluded from all weighting**: Lemay, Kelley, Owen, Manson, Gomez, Knudsen, Sealls (Council Part 1 CAUTION blocks + FACT-CHECK LOG F-07/F-14/F-19/F-20/F-27). Pellican (PARTIAL, MEDIUM-LOW) informs no column. The 13 column lenses above are verified or corpus-verified; all carry equal weight; no lens holds a veto.

**Per-surface ranking (mean of 13 lenses):**

| Rank | Surface | Mean | Reading |
|---|---|---:|---|
| 1 | Reaction system | **4.00** | Best-in-class; proof the team can finish something. |
| 2 | Emoji picker | 3.15 | Real delight; delivery and wayfinding debt. |
| 3 | Profile status header | 3.00 | Certified craft; dead buttons poison it. |
| 4 | Control center | 2.69 | Rich, energetic, purpose-confused. |
| 5= | Dock+Lens | 2.38 | Superb actuator, zero drivetrain. |
| 5= | Search overlay | 2.38 | Superb gesture, zero payoff. |
| 7 | Banner carousel | 2.23 | Certified geometry; unconsented motion (X-05). |
| **8** | **Feed post card** | **2.15** | **Worst-3: the primary social surface is a mural — every node inert (J4, W3).** |
| **9** | **Ambient background** | **1.77** | **Worst-3: unlicensed loops on the baseline device; Ω0-R removed the worst offender; Wave-H kills still pending (Atlas §2#15).** |
| **10** | **Composer entry (+)** | **1.46** | **Worst-3: actively lies — animates success while discarding the message (V17). The most corrosive surface in the product.** |

---

## §2 FINDINGS CONSOLIDATION

Canonical registry UX-001…UX-030 (sole backlog of record — Adversarial §3) re-statused against batch-1 evidence. Nothing here duplicates registry detail; it records only what changed or what re-verification pinned.

| ID | Issue (shorthand) | Status | Batch-1 delta & evidence | Source artifact |
|---|---|---|---|---|
| UX-001 | Duplicate token systems | **REVISED** | Severity confirmed **P2-SYSTEMIC, not escalatable today**: palette war latent (DS colors: 10 importers, all dead — W1/W10); the *visible* harm is geometry (12 live corner radii), spacing (21-value ad-hoc ladder), type (26 raw sizes), 3 simultaneous brand reds. Four escalation-watch conditions formalized — any one flips it P1. | DS Audit §2, DS-001 |
| UX-002 | Navigation dead | **CONFIRMED** | Body never switches on `selectedIndex` (`home_screen.dart:417–435`); `prefetchDestination` fills a set nobody consumes (`adaptive_dock_controller.dart:61–68`). IndexedStack ruling X-03 stands. | Atlas §2#1, §5 |
| UX-003 | 15+ dead taps | **CONFIRMED** | Inventory formalized: ≈20 live occurrences incl. header messages/groups/GIF (`profile_status_header.dart:194,202,216`), mic long-press = haptic only, surprise deck ×3 bare-mount, rooms ×5, circles null-bubble (W3: total failure, not degraded). | Atlas §4 |
| UX-004 | Create loop lies | **CONFIRMED** | Discard pipeline pinned (`home_screen.dart:436–441` [V17]); success gives zero feedback beyond field clearing; error enum has **zero callers and no renderer** (spec-through-controller drift). | Atlas §2#3–5 |
| UX-005 | Idle-animation stack | **CONFIRMED** | Kills (A2/A4/A5/A9) specified but unexecuted; **banner `Timer.periodic` still ships despite the X-05 KILL** (`banner_carousel.dart:43–52`) — active compliance gap. | Atlas §2#15; Contract §1.1 |
| UX-006 | 41 MB emoji bundle | **CONFIRMED** | 523 files/41 MB [V16]; lazy-load contract (9 bundled + CDN manifest + LRU 20 MB) unchanged; mock-manifest-first adaptation accepted. | Contract §7.2; Plan §3.5 |
| UX-007 | Overlay chaos | **CONFIRMED** | Hero tag collision at both mount points (`profile_status_header.dart:56` + `attachment_control_center_overlay.dart:1061`); composer draft + `_isSearchVisible` + `_isAttachmentOverlayVisible` leak across virtual tabs. | Ledger §12; Atlas §5 |
| UX-008 | Comment journey broken | **CONFIRMED** | "Ver 0 comentarios" guard [V18] stands; Ledger adds slop-expansion of the view-all link to fix scope. | Adversarial V18; Ledger §10 |
| UX-009 | Search dead-end | **CONFIRMED** | Downgraded from "weak search" to **visual mockup**: TextField has no `onChanged`/`onSubmitted`, no results surface exists (`home_screen.dart:325–393`). | Atlas §2#7 |
| UX-010 | Crash/error surface absent | **CONFIRMED** | No `ErrorWidget.builder`, no `FlutterError.onError`, one `Navigator.push` repo-wide [V26]. | Adversarial V26 |
| UX-011 | Skeleton/empty states absent | **CONFIRMED** | States-package contract (GlassSkeleton/Empty/Error/AsyncState) unchanged; retrofit points enumerated. | Plan §2.2 |
| UX-012 | Screen-reader gaps | **REVISED** | Coverage re-baselined (W4/X-04): 19 `Semantics(` / 8 files; **~29% of first-paint controls labeled, feed-body interactions 0%**; in-repo template identified (dock pattern) — effort drops, scope sharpens to a 12-item gap list. | DS Audit §6 |
| UX-013 | Keyboard/focus support | **CONFIRMED** | Stands at P2, touch-first deferral per demotions. | Adversarial §6 |
| UX-014 | Contrast + sub-10 px type | **REVISED** | Measure-first mandate stands (W2/W7); sub-10 px functional type **confirmed live at 4 sites**: 8 px overlay counters, 8.5 px circle chip, 9.5 px circle meta/overlay label. | DS Audit §3.5 (DS-009) |
| UX-015 | Reduced-motion global | **CONFIRMED** | Zero `textScaler` reads outside stickers (`pandly_sticker_text.dart:41`); `disableAnimationsOf` honored at exactly one live site (`active_destination_lens.dart:303`). MotionTier ladder is the fix. | DS Audit §5.1/5.3 |
| UX-016 | Touch targets <24 dp | **CONFIRMED** | Four named widgets stand (X-12); fix mechanism certified in-repo: GlassIconButton 44 dp slop expansion (C15). | Ledger §4/B12, C15 |
| UX-017 | Feed architecture | **CONFIRMED** | Eager `Column` of six const posts, exhausted in ~40 s; repository seam must precede backend (Red Team threat #6). | Benchmark D2; Plan §1.8 |
| UX-018 | T&S baseline absent | **CONFIRMED** | Client stub set + age gate before ANY public build; stranger mechanics deferred (T&S/Red-Team/X-08 consensus). | Verdict §4 Theme A; Plan P4 |
| UX-019 | Third-party IP assets | **CONFIRMED** | Purge scope widened to repo-root strays (`Rabbids.jpg`, `Rosa.jpg`, `wrong_way_racer.riv`) + CI hash ban-list; binary ≈62 MB not 70+ (W9). | Plan Phase 0 |
| UX-020 | Share/virality absent | **CONFIRMED** | Folded into UX-003 post-action sheet; standalone epic stays parked. | Plan §1.4 |
| UX-021 | Push/retention loops | **CONFIRMED** | Backend-blocked; client priming/badge affordances only. | Plan §3 |
| UX-022 | Character creation/role switch | **CONFIRMED** | Parked behind product-loop decision (X-08); Option-B candidate. | Plan §3 |
| UX-023 | Persistence absent | **CONFIRMED** | `shared_preferences` primitives specced; joins demonstrably reset on rebuild (`popular_circles_section.dart:130–146`). | Plan §1.5; Atlas §2#13 |
| UX-024 | Hardcoded strings | **CONFIRMED** | Always-visible Spanish pinned: dock placeholder, "Desliza para cancelar", pull-pill [V25]; zero error/offline strings in ARBs [V21]. | Adversarial V21/V25 |
| UX-025 | Voice recording unreachable | **CONFIRMED** | Mechanics pinned: `onVoiceStart` never passed by HomeScreen; `Duration.zero` timer lie (`pandly_adaptive_dock.dart:184`); cancel wired but can never fire [V20/V24]. Wire-or-remove stands. | Atlas §2#6 |
| UX-026 | Draft race | **CONFIRMED** | 250 ms wipe window in delayed closures; generation-counter fix unchanged. | Plan §1.3 |
| UX-027 | Three stacked filter systems | **REVISED** | Adds a fourth inconsistency: two competing "selected filter" *languages* — chip tint vs glass lens (`popular_posts_section.dart:200–222`) — consolidate to one with UX-027. | Ledger §5 |
| UX-028 | Pixel-craft violations | **REVISED** | Headline S1 **RETIRED** (opaque shadow lived in orphaned `pandly_bottom_navigation.dart` — W8/X-11); live lens shadow **CERTIFIED** (C1). Formatter M-branch S1 **CONFIRMED LIVE** (`post_footer.dart:301–307` → "+1500K"-class at ≥1M). Full live S2 set re-enumerated as B1–B13 (chats icon, lens icon map, deck nested radii, emoji-sheet corners, hairlines, red collapse, gutter 12→16, border weights, ControlCenter refraction, hero sticker, PGS default 17, slop targets). | Ledger §0, §4, Summaries A–B |
| UX-029 | Lottie errorBuilder missing | **CONFIRMED** | Release red-box risk on pills/picker; parity fix unchanged. | Plan §1.10 |
| UX-030 | Pull-to-search false triggers | **CONFIRMED** | Latch mechanics documented (`_hasTriggeredSearchHaptic`, `home_screen.dart:186–189`); ownership rule lands with UX-007. | Atlas §2#8 |

**New batch-1 findings (proposed registry additions):**

| ID | Finding | Severity | Source |
|---|---|---|---|
| N-01 | **Lens icon-map bug:** `_getIconForIndex` hardcodes its own 5-icon map, never reads `widget.icon`, renders outline glyphs for *selected* Chats (idx 3) and Profile (idx 4) — two sources of truth, one already wrong (`active_destination_lens.dart:225–239,305–306`) | S2 | Ledger §1/B1–B2 |
| N-02 | **Font delivery:** entire UI text stack is network-fetched (Inter/Newsreader/AzeretMono via google_fonts; declared ABC Diatype/Arizona/Azeret never bundled) → cold-start FOUT, offline-first-run platform fallback, plus an `'ABCDiatype'` vs `'Diatype'` naming trap that fires at bundling time | P1 (DS-014) | DS Audit §4 |
| N-03 | **Dock overflow:** `minWidth:320` inside 16 px insets ⇒ guaranteed RenderFlex overflow <352 px viewports on the permanent component [V19] | P1 (DS-015) | DS Audit §5.2 |
| N-04 | **Large-text clipping:** fixed-height shells (dock 64/68/100, overlay tiles 145/58/36/32, circles 220×115) clip at ≥~1.5× OS font scale; scaling support exists only in stickers — inconsistent scaling is itself visible | P1 (DS-016) | DS Audit §5.3 |
| N-05 | **Spring drift quantified:** 14 definition sites / 13 unique sets / 8 accidental-drift; 3 of 4 canonical presets orphaned (only P4 used); ζ anomalies S10=0.65, S12a/b=1.03 (over-damped); 11 curve-vs-spring contradictions (C1–C11); **zero >600 ms settling outliers** — all sets clear the 400 ms acceptance ceiling when velocity-seeded | Migration epic (Contract §4) | Matrix §§1–8 |
| N-06 | **Responsive posture:** no breakpoint system (three magic widths: 320/420/460), zero orientation handling anywhere (0 grep hits), landscape unexamined | P2 (DS-018) | DS Audit §5 |

---

## §3 CANVAS_MOTION_CONTRACT DECISION

### Decision: **HYBRID** — interaction-driven base + one licensed identity pulse + edge-triggered punctuation.

### The product-principle argument (no CPU data consulted)

1. **Attention hierarchy — content outranks chrome.** HomeScreen is a stage for identity play and social ritual (Churchill, Ondrejka — Council B4/C6); Council doctrine #7 says presence beats content and content beats furniture. A system that animates itself continuously competes with the very friendships it exists to surface. ⇒ Not **AMBIENT_FOREVER**.
2. **Brand identity — the material is the mascot.** Pandly's personality is a living gel: the jelly spring is its voice, the breathing lens its pulse (Dye's "alive but calm"; Ive's material honesty — Council A2/A5). Benchmark D7=5 is the only dimension where Pandly leads the entire market; a strictly still chrome (**INTERACTION_DRIVEN**) would amputate the brand's one world-class asset and undershoot Gen Z kinetic taste (Sterling's caution, Council D9). ⇒ Not purely INTERACTION_DRIVEN either.
3. **Visual noise vs social content priority.** Council disagreement-resolution #1: *"performance-minimalism governs SYSTEM behavior; expression-maximalism governs USER content. Never let the system decorate itself."* Unlicensed loops (badge pulses, banner auto-advance) are the system decorating itself — categorically out.
4. **Motion purpose.** Doctrine #3 (Duarte/Sterling/Brichter): every animation explains origin, destination, transformation. The breathing lens carries real information — *"this dock is awake and the lens is yours"* — but only for an attendee. Information expires when attention expires. Hence a **licensed, revocable** pulse, not a permanent one.
5. **Pandly personality.** A creature hums one identifying note while you are in the room and goes silent when you leave. That is precisely HYBRID: stillness by default, life on contact, punctuation on meaningful events.

### Precise ambient license on HomeScreen (all clauses mandatory)

An ambient animation runs on HomeScreen **iff every clause holds** (codifying Contract §3.2 as product law):

1. **Allowlisted** — the only sanctioned ambient chrome today is **A3 dock-lens breathing** (`active_destination_lens.dart:128`). Max **1** ambient animation app-wide; contention resolves first-come, loser `.stop()`s.
2. **Tier FULL** — no OS reduce-motion, no battery saver, battery >15% (`MotionTier.of(context)`; REDUCED/MINIMAL pin breathScale to exactly 1.0).
3. **Visible** — VisibilityDetector ≥0.15 visible fraction.
4. **Attended** — user interacted with the shell within the last 30 s; otherwise stop and pin phase-neutral (breathScale = 1.0 exactly).
5. **Cheap & revocable** — ≤2% CPU on the Redmi 12C profile, registered proposal (Contract §2.2), revoke ≤250 ms on scene exit / invisibility / tier drop / backgrounding.

Plus the **Cause-2 whitelist** (edge-triggered punctuation, once per transition, never loops): M1–M7 of Contract §3.1 (message arrival · reaction landing · live⇄offline · unread crossing · send result · connectivity · recording start/stop).

Two classification rulings this decision adds:

- **A8 Rive space hero = CONTENT, not ambient chrome.** It is media (like a video), governed by visibility gating (pause <0.15, poster-frame at REDUCED, unload at MINIMAL) and does **not** consume the single ambient license, which stays reserved for identity chrome (A3).
- **A1 canvas revival**, if it ever wins a Justify-or-Die vote, must live inside a user-initiated scene **and** take the single license from A3 (first-come). Auto-spawn remains permanently dead.

### Runtime optimization obeys the contract (reconciliation with Contract §1 dispositions)

| Item | Contract disposition | Verdict under HYBRID |
|---|---|---|
| A1 canvas ticker | KILL ambient mode | ✔ Consistent — no scene, no license, no cause. Stays dead pending a winning §2.2 proposal. |
| A2 self-spawn waves | KILL | ✔ Textbook doctrine violation ("which finger caused this?" — none). |
| A3 lens breathing | GATE | ✔ **Is** the licensed hybrid pulse — the entire allowlist. |
| A4/A5 badge pulse/glow | KILL continuous · KEEP edge-trigger | ✔ Exactly Cause-2 M3; execute the Week-1 kill. |
| A6 shader grain clock | GATE scene-scoped | ✔ Scene-only; consumes the license slot if it ever runs (first-come). |
| A7 accelerometer chain | GATE hard | ✔ Tilt is a *finger analog* (continuous user input), not ambience — sampling demotion + repaint scoping stand. |
| A8 Rive hero | GATE | ✔ Reclassified CONTENT-media (above); gating unchanged. |
| A9 banner auto-advance | KILL | ✔ Unconsented rotation is ambient without license. **Compliance flag: the Timer still ships (`banner_carousel.dart:43–52`) — deletion overdue (Atlas §2#15).** |
| A10 emoji grid Lottie | GATE | ✔ Pressed-cell-only = interaction-born; static frame 0 elsewhere. |
| A11 overlay Lottie tiles | KEEP scene-scoped | ✔ Overlay-open is a user-initiated scene; `animate:false` at MINIMAL. |

Enforcement stays exactly as contracted: budgets B1–B7, `TickerRegistry` allowlist, CI greps (`check_motion_contract.dart`), MotionTier ladder, acceptance tests T1–T14. **This decision ratifies the Contract's disposition list; it adds the product philosophy the Contract implied but never stated.**

---

## §4 THE FINAL TWENTY QUESTIONS

**1. Is Pandly immediately understandable?**
Visually yes, functionally no. First paint reads instantly as a glassy social feed (Benchmark D1=4; shader-warmup jank-free launch) — but within two taps the mental model falsifies itself: five dock destinations mutate an integer nobody renders (`home_screen.dart:417–435`) and the loudest affordances dead-tap (Atlas §4). Users learn what Pandly looks like; they cannot learn what it does, because it does not yet do anything. (Atlas §5; UX-002/003.)

**2. Is visual hierarchy stronger than decoration?**
The instincts are right — quiet glass under loud glass is a deliberate, certified hierarchy (Ledger §10 C10), and the superellipse ladder is geometric continuity, not ornament (C3). But decoration volume overwhelms it: ~13 effective reds on one screen (DS Audit §3.1), five hairline whites for one job (Ledger §13), pulsing badges and an uninvited carousel (Contract A4/A5/A9). Hierarchy loses ties it should win. (DS-005; Ledger B7/B8.)

**3. Does it feel like ONE coherent product?**
The material language is singular — glass, squircle, jelly everywhere (Benchmark D8=4) — but the product is one feed plus six overlays (Atlas §5), with three finished screens trapped behind a dead shell (X-03) and a second dock/theme/color system existing as a parallel universe (W1/W10). One aesthetic; zero products. (UX-001/002.)

**4. Does its social model make sense?**
As design, emphatically yes: sessions-not-posts, presence-first, circles, personas — exactly the Discord/Ondrejka/Roblox patterns the Council distilled (doctrine #7; Council Part 2). As built, no: the string "follow" does not exist in the codebase (J4; D10=1), commenter names aren't even widgets (`top_comments_card.dart:85`), joins reset on restart (`popular_circles_section.dart:130–146`). A social model drawn beautifully on a wall with no plumbing behind it.

**5. Does roleplay feel native rather than bolted on?**
Bolted on — decorated, not implemented. The presentation layer is loving (aliases, gender glyphs, sticker-stroke display type), but character creation and role switching score zero in code (roleplay health 2.1/10; UX-022 parked per X-08). Persona is the stated premise and the unbuilt room. (Verdict §2; Benchmark D4=2 vs market 3.14.)

**6. Does motion communicate instead of distract?**
Both, split along the Contract's fault line: caused motion communicates superbly — dock morph, pull-to-search haptic escalation, reaction overshoot (Duarte-compliant origin/destination; D7=5, +2.57 vs market) — while uncaused motion distracts (banner timer, ten badge pulses). Matrix C1–C11 shows even caused motion is split between springs and curves. The fix is not less motion; it is *licensed* motion. (§3 above.)

**7. Does glass serve content rather than compete with it?**
Mostly serves: `PremiumGlassSurface` layers shadow→border→sheen→specular in physically plausible order (C9), and the comments card deliberately whispers beneath it (C10). It competes where physics goes fake — ControlCenter's eight lenses refracting a featureless scrim (Ledger B10) — and where 13 glass surfaces run with the overlay open (Ledger §12 census). Glass is the house style; two rooms misuse it.

**8. Are typography/spacing/icons/radii/motion governed by coherent systems?**
Only motion approaches governance (single spring source; 13→4 consolidation fully specified — Matrix §6). Geometry is genuinely systemic (exponent ladder C3) but unenforced (12 live corner values; PGS default 17 betrays canon — B11). Typography (26 raw sizes, network-fetched families), spacing (21-value ad-hoc ladder, 6 token refs in 1 file), icons (rounded/outlined interleaved; chats glyph wrong in both states), shadows/strokes/opacities (0 tokens, 27 hand-rolled shadows) are craft without law. (DS Audit §1/§3; DS-001…DS-013.)

**9. Can new users understand it?**
Seconds 0–3 yes; the following minutes, no. First *working* interaction (a reaction) sits ~10 s and two viewports deep; everything above it is vaporware; Day 2 is byte-identical to Day 1 (J1/J2/J11; D9=2 vs market 3.50). Zhuo's beginner's-mind test fails on honesty grounds, not comprehension grounds.

**10. Can expert users become fast?**
No expert path exists to become fast *on*: no persistence, no power affordances, a feed exhausted in ~40 s (D2=1); Telegram-grade partition patterns are impossible while navigation is a placebo. Speed potential is visible (sub-100 ms lens drag; C14/C15 patterns) but pointed at nothing. Council doctrine #8's "defining minority" has no door.

**11. Can people trust it?**
Currently the app *teaches* distrust with unusual efficiency: a success animation for a discarded message (V17; J3's verdict — worse than absence), a slot-machine pull gesture paying nothing (J9), a false drag-cancel label (UX-025), and a ≈0.5/10 trust-and-safety surface. Au's law — simplicity and speed are trust — is inverted: the fastest, prettiest interactions are the lies. This deficit caps every other score.

**12. Can disabled users operate it?**
Minimally. ~29% of first-paint controls carry labels; feed-body interactions sit at 0% semantics (DS Audit §6); text scaling is supported only inside stickers (§5.3); the dock structurally overflows below 352 px viewports (DS-015); reduced-motion honored at exactly one live site. The certified 44 dp slop pattern (C15) proves the team knows how — coverage, not capability, is the gap. (UX-012/014/015/016; WCAG AA ≈23%.)

**13. Can it survive localization?**
Structure yes, surface no. Seven supportedLocales and an ARB workflow exist, but the always-visible dock and pull-pill are hardcoded Spanish [V25], zero error/offline strings exist in any ARB [V21], the display-painter bakes Latin-script assumptions (red team §3.1), and no RTL decision or locale QA has been recorded (Adversarial §4). German overflow bugs are schedulable today. (UX-024; N-02 compounds it — fonts fetched at runtime.)

**14. Can it survive 100M users?**
Not in this incarnation: no backend dependency in `pubspec.yaml`, an eager `Column` of six constants for a feed (UX-017), 41 MB of emoji riding every install (UX-006), idle budgets failing the baseline device until Wave H executes, moderation economics unmodeled, and the AGPL §13 network-copyleft question unanswered before backend contracts (Adversarial §5.1). The program's own answer — fenced beta with pre-committed pivot triggers — exists precisely because scale is not survivable by default. (Verdict §6; Plan C1–C7.)

**15. Does it have unmistakable Pandly identity?**
Yes — the strongest affirmative in this audit. Liquid-glass maximalism + exponent-ladder superellipse geometry + proportional sticker-stroke typography + jelly physics is identifiable at a glance (D8=4; the Ledger's 18 certifications describe a signature, not an accident). The risks are decay and imitation (Benchmark Part 4 rates the material COPYABLE, the typography NOVELTY), not indistinctness.

**16. Which current surfaces are genuinely best-in-class?**
(a) The **reaction system end-to-end** — the only complete journey (J8 8.5/10; D3=4) with the M-branch formatter (C6), pill recipe (C7), personal-pill isolation (C8); (b) the **pull-to-search gesture** — logarithmic rubber-band + progressive haptics + latch discipline (Atlas §2#8); (c) the **dock morph transition** nav⇄composer (C16); (d) **`PremiumGlassSurface` engineering** (C9); (e) the **superellipse engine** (C3/C4); (f) the **measurement-driven FeedTabs underline** (C14 — already designated the fix template for the dock).

**17. Which are merely attractive?**
Dock+Lens (physics-perfect, goes nowhere), banner carousel (certified geometry, sentenced motion), emoji picker sheet (charming grid, broken delivery), profile status header (polished, three dead buttons), control center (energetic, refracts nothing, settings leads nowhere). Each scores high on IVE/WALKIN and fails JOBS/Harris — beauty without consequence.

**18. Which are worse than competitors?**
Ranked by Benchmark deltas: **creation entry** (1 vs market 3.86 — largest gap in the matrix, against its hardest bar), **navigation shell** (1 vs 3.57), **feed model** (1 vs 3.29), **social-graph mechanics** (1 vs 3.00), **onboarding TTV** (2 vs 3.50), and **persona layer** (2 vs 3.14 — last place in the dimension that is Pandly's entire premise). The shape is the indictment: craft stockpiled on the lowest-bar dimension (motion, mean 2.43), absent on the highest.

**19. What must change before production?**
The precondition chain, in order, none skippable: IP purge (UX-019) → real navigation via IndexedStack + orphan deletion (UX-002, X-03) → wire-or-disable every dead tap (UX-003) → truthful create loop with rendered error state (UX-004) → crash surfaces (UX-010) → overlay coordinator + Hero dedupe (UX-007) → voice/comments/search honesty (UX-025/008/009) → Wave-H Week-1 kills incl. the still-shipping banner timer (UX-005) → feed seam before any backend byte (UX-017) → safety stubs + age gate before ANY public build (UX-018). Full sequencing, tests, exit gates: Plan Phases 0–4 (~67 engineer-days realistic). (Verdict §6.)

**20. What absolutely must NOT be changed?**
The certified-craft register (Ledger Summary C, 18 entries) is protected by decree — Q20's full answer lives there. Non-negotiables in brief: the superellipse exponent ladder and its clamp (C3/C4); sticker-stroke proportionality ×0.18 / .025 / .012 (C5); lens shadow alpha discipline and the layout-derived X-formula incl. the live 420 cap (C1/C2); ReactionPill M-branch formatter, pill recipe, personal-row boundary (C6–C8); PremiumGlassSurface stack order (C9); quiet-glass construction (C10); carousel geometry independent of its killed cadence (C11); image-grid consistency (C12); emoji gutters (C13); GlobalKey-measurement pattern (C14); 44 dp slop mechanism (C15); dock morph pairs (C16); 7 dp presence dot (C17); toolbar rest-symmetry (C18). Regressions against this register are audit findings, not refactorings.

---

## §5 SCOREBOARD

Weights unchanged from Verdict §2 (set before scoring). Only dimensions moved by batch-1 evidence carry deltas; every delta justified.

| Dimension | Wave-K final | Verdict v1 | Δ | Justification (source) |
|---|---:|---:|---:|---|
| Information Architecture | **2.0** | 2.0 | 0 | Atlas confirms with precision (one feed + six overlays; ~1,900 deletable lines); no new direction. |
| Social Loop | **3.3** | 3.3 | 0 | Benchmark corroborates externally: D3=4 reaction strength vs D10=1 graph absence — the v1 shape exactly. |
| Roleplay | **2.1** | 2.1 | 0 | No batch-1 artifact touched roleplay substance; X-08 parking unchanged. |
| Visual System | **4.0** | 4.0 | 0 | Offsetting revisions: palette war downgraded to latent (W1) ⇄ fragmentation upgraded in granularity (12 radii, 21 spacings, 26 sizes) + new font-delivery defect DS-014. Net zero. |
| Motion System | **4.75** | 4.5 | **+0.25** | Matrix §4/§7: **zero settling outliers >600 ms**; all 13 sets within band when velocity-seeded; sensor exception documented and mechanically mappable. Drift is semantic (wrong preset), not pathological — risk was overstated; migration map exact. |
| Accessibility | **2.2** | 2.3 | **−0.10** | DS Audit §5–6 adds confirmed active-surface failures beyond v1: zero `textScaler` handling, fixed-height clipping at ≥1.5× (DS-016), dock overflow <352 px (DS-015) — partially offset by the sharper (smaller) semantics-gap scope (W4). |
| Trust & Safety | **0.5** | 0.5 | 0 | Unchanged; still the heaviest-weighted floor. |
| States (Error/Loading/Empty) | **2.5** | 2.5 | 0 | Atlas pins the dead error enum and fake-success detail; direction and magnitude unchanged. |
| Cross-System Coherence | **3.0** | 3.0 | 0 | Overlay-leak and Hero-collision confirmations match v1 pricing; Hero-flight proof was already credited. |
| Pixel Craft | **6.5** | 6.5 | 0 | Offset: 18 certifications + retired ghost-S1 (positive) ⇄ 13 live S2s enumerated + effective-red count worse than claimed (negative). Net zero. |
| Journey Completion | **2.9** | 2.9 | 0 | Benchmark independently reproduces the one-journey shape. |
| Performance | **3.5** | 3.5 | 0 | Settling fears retired (Matrix) ⇄ banner-Timer compliance gap confirmed live (Atlas §2#15). Net zero. |

### **WEIGHTED OVERALL: 2.82 / 10** *(v1: 2.81 · Δ +0.01)*

Interpretation bands unchanged: 0–3 = **prototype** · 3–5 alpha · 5–7 beta · 7–8.5 shippable · 8.5+ competitive. **Pandly remains a prototype — marginally better-understood than at v1, not meaningfully better-built, because nothing has been executed yet.** Distance to beta remains the Plan's realistic ~67 engineer-days, and the Verdict's ruling stands verbatim: **DO NOT LAUNCH; DO NOT ABANDON.**

---

## §6 ARTIFACT INDEX

Every ΩUX-program document, its one-line purpose, and where this capstone consumes it.

| Document | Purpose (one line) | Consumed by |
|---|---|---|
| `UX_COUNCIL_RESEARCH_PANDLY.md` | Value system: verified-expert dossiers (7 unverified excluded), 13 competitor HOME patterns, 10 binding doctrines. | §1 columns, §3 principles, §4 |
| `PANDLY_SCREEN_STATE_ATLAS.md` | Line-verified reachability/state/dead-code census proving HomeScreen = ACTIVE_REACHABLE. | §0, §1, §2, §4 |
| `PANDLY_MOTION_PHYSICS_MATRIX.md` | Every spring site classified (13 sets, 8 drift, ζ anomalies, 0 settling outliers, C1–C11). | §2 N-05, §3, §5 |
| `PANDLY_DESIGN_SYSTEM_AUDIT.md` | Canonical token audit; UX-SYS-001 held at P2-SYSTEMIC with escalation watch; responsive/a11y inventories. | §2, §4, §5 |
| `PANDLY_COMPETITIVE_UX_BENCHMARK.md` | Outside-in HOME benchmark: Pandly #14/14 at 2.50; gaps ROI-ranked; moats rated honestly. | §1, §4 Q16–Q18, §5 |
| `PANDLY_VISUAL_CRAFT_LEDGER.md` | Live-surface pixel ledger: 60 rows, 18 certifications, 1 live S1, 13 S2, protected C-register. | §1, §2 UX-028, §4 Q16/Q20 |
| `CANVAS_MOTION_PRODUCT_CONTRACT.md` | BINDING motion/engineering agreement: dispositions, idle budgets, MotionTier, T1–T14. | §3 (decided & ratified) |
| `PANDLY_ADVERSARIAL_REVIEW.md` (Wave I) | Fact gate: 30/30 verifications, W1–W10 errata, X-01–X-12 resolutions, canonical UX-001–030 registry. | §0, §2 backbone |
| `PANDLY_OMEGA_UX_MASTER_VERDICT.md` | Supreme synthesis v1: 2.8/10 prototype; DO NOT LAUNCH / DO NOT ABANDON; strategy Option A. | §2, §4 Q19, §5 baseline |
| `PANDLY_OMEGA_UX_IMPLEMENTATION_PLAN.md` (Wave K) | Executable 5-phase roadmap (45/67/106 eng-days) keyed to the registry-only backlog. | §4 Q19, §6 |
| **`PANDLY_OMEGA_UX_MASTER_AUDIT.md`** | **This document — capstone: lens collapse, findings consolidation, contract decision, Twenty Questions, final scoreboard.** | — |
| `PANDLY_DESIGN_CONSTITUTION.md` | Product design laws; pending mandatory X-02 amendments (AppShell exemplar, W1/W2 corrections). | Referenced via §2 UX-001 |
| `PANDLY_IA_AUDIT.md` | Information-architecture wave; origin of UX-002/003. | Incorporated by Verdict |
| `PANDLY_SOCIAL_LOOP_AUDIT.md` | Loop-health wave (3.3/10); origin of UX-020/021/027. | Incorporated by Verdict |
| `PANDLY_ROLEPLAY_UX_AUDIT.md` | Roleplay-health wave (2.1/10); P0s demoted per X-08. | Incorporated by Verdict |
| `PANDLY_VISUAL_SYSTEM_AUDIT.md` | Visual-language wave; counts corrected by W1/W10; superseded on live surface by Ledger. | Incorporated by Verdict |
| `PANDLY_MOTION_SYSTEM_AUDIT.md` | Motion wave; its canvas P0 struck per X-01/W6 (dead code). | Incorporated by Verdict |
| `PANDLY_ACCESSIBILITY_AUDIT.md` | WCAG wave; baselines corrected by W4/W7, standards by X-09/X-12. | Incorporated by Verdict |
| `PANDLY_TRUST_SAFETY_AUDIT.md` | T&S wave (≈0.5/10); UX-018 owner; stranger-mechanics deferral consensus. | Incorporated by Verdict |
| `PANDLY_STATES_AUDIT.md` | Error/loading/empty wave; owners of UX-010/011/029. | Incorporated by Verdict |
| `PANDLY_CROSS_SYSTEM_AUDIT.md` | Overlay/coherence wave; UX-007 owner; co-author of the IndexedStack ruling. | Incorporated by Verdict |
| `PANDLY_RED_TEAM_AUDIT.md` | Threats/legal/scale; kill criteria adopted verbatim as beta governance. | Incorporated by Verdict |
| `PANDLY_PIXEL_CRAFT_AUDIT.md` | Pixel-craft wave; live-surface subset superseded by the Ledger (W8 quarantine). | Incorporated by Verdict |
| `PANDLY_USER_JOURNEYS.md` | Eleven walked journeys; completion 2.86/10; J8 the sole pass. | Incorporated by Verdict |
| `ADVERSARIAL_REVALIDATION_PANDLY.md` | Predecessor revalidation pass preceding Wave I. | Historical |
| `OMEGA0_PHYSICAL_RUNTIME_CERTIFICATION_PANDLY.md` · `OMEGA0_REFERENCE_RUNTIME_CLOSURE_PANDLY.md` · `OMEGA2_RENDERING_CLOSURE_PANDLY.md` · `OMEGA3_MEMORY_CLOSURE_PANDLY.md` · `OMEGA123_UNIFIED_CLOSURE_PANDLY.md` | Ω-engineering closure certificates (physical runtime / rendering / memory); establish the Ω0-R canvas-removal precedent the Contract supersedes. | §3 context |

---

## CLOSE-OUT STATEMENT

The audit program opened with a question — *what is Pandly?* — and closes with a measured answer: a world-class design system wearing a social app costume, now understood to file:line precision across every surface it actually renders. Batch-1 sharpened the picture without reversing it: the craft layer is even better certified than first claimed (18 protected properties), the product layer is even deader than described (search was not weak but absent; circles were not degraded but inert), and the two corrections that matter most for builders survive intact — wire the navigation you already built, and stop animating things that never happened. Every remaining delta between prototype and product is located, priced, and ordered in the Implementation Plan. Nothing in this document changes production code; everything in it changes what production code must do next.

**— ΩUX Master Audit (capstone), Waves A–K closed, 2026-08-25**
