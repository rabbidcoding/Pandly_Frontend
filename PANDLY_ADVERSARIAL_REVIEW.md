# PANDLY ADVERSARIAL REVIEW — WAVE I (ΩUX)
## Independent Review of Waves A–H · Gates the Master Verdict

**Date:** 2026-08-25
**Reviewer:** Independent Adversarial Reviewer
**Method:** Every sampled claim re-checked against `/home/antoineceo/Descargas/PANDLY/lib/` source; cross-document diffing of all 14 Wave A–H documents; contrast ratios recomputed from first principles; import graphs re-derived by grep over all 87 Dart files.
**Verdict up front:** The audits are **directionally sound but not merge-ready**. ~80% of spot-checked file:line claims verify exactly. However, the wave set contains **10 material factual errors**, **12 cross-document contradictions**, and enough duplicated findings that a naive implementation plan would double-count roughly a third of its work. Several P0s attack dead code or fail recomputation. Details below; corrected priorities in §6.

---

## 1. FACTUAL VERIFICATION — Sampled Claims vs. Code

### 1.1 VERIFIED CORRECT (evidence re-derived)

| # | Claim (source doc) | Verification |
|---|---|---|
| V1 | `graphiteMist` = `#2E2E30` core vs `#17191D` design_system (Constitution P1) | ✅ `core/theme/pandly_colors.dart:15` vs `design_system/colors/pandly_colors.dart:11` |
| V2 | Exactly 4 springs in `PandlyMotion` w/ params m/k/ζ = 1.0/320/.81, 1.25/260/.92, 1.0/500/1.00, 1.0/260/.76 (Motion §1.1, Constitution App.A) | ✅ `pandly_motion.dart:17–42`, values exact |
| V3 | `Color(0x2CE6533C)` hardcoded at `app_shell.dart:111` (Constitution P13) | ✅ line 111 |
| V4 | `Semantics` at `adaptive_superellipse_dock.dart:150` (Constitution P4) | ✅ line 150 |
| V5 | Exponent ladder organic 3.5 → modal 4.8 (Constitution P14, Pixel Craft §2.2) | ✅ `pandly_geometry.dart:30–35` |
| V6 | Radius conflicts compact 15↔16, standard 17↔20, large 20↔24, hero 32↔40 across three systems (Constitution P11, Visual §4.1, Pixel Craft §2.1) | ✅ `core/theme/pandly_radii.dart` vs `pandly_geometry.dart:7–24` |
| V7 | `main.dart` mounts HomeScreen directly; AppShell never imported (IA §1.1, Cross-Sys header, Journeys header) | ✅ `main.dart:52–54` imports `features/home/presentation/screens/home_screen.dart`; grep confirms no importer of `app_shell.dart` |
| V8 | AppShell case 2 routes to HomeScreen instead of ExploreScreen (IA Rec #2) | ✅ `app_shell.dart:83–84` |
| V9 | Dead callbacks `onHeaderTap/onMoreTap/onCommentsTap/onViewAllCommentsTap: () {}` at post_card.dart:37,38,45,46 (IA §4.3, Social §1.3, Journeys J2) | ✅ exact lines |
| V10 | Font family mismatch `'ABCDiatype'` vs `'Diatype'` (Visual P0.5) | ✅ `core/theme/pandly_typography.dart:16` vs `design_system/typography/pandly_typography.dart:17` |
| V11 | `PremiumGlassSurface` default `borderRadius: 17.0` (Visual P1.5) | ✅ `premium_glass_surface.dart:17` |
| V12 | Exactly 7 `PandlySpacing.*` references codebase-wide (Visual §3.1) | ✅ recount = 7 |
| V13 | 48 `Icon(` widgets; 27 claimed Semantics refs ≈ actual 19–23 depending on counting method (Visual §6, App.B) | ✅ Icon=48 exact; Semantics imprecise (see W4) |
| V14 | Accelerometer chain gameInterval → spring step → notifyListeners; wN=26, ζ=0.86 (Motion §2.1, Cross-Sys F6.1, Contract A7) | ✅ `inertial_optics_controller.dart:75–90` |
| V15 | `_pulseController`/`_glowController` infinite repeats at popular_posts_section.dart:591/:706 (Motion, Cross-Sys F3.6, Contract A4/A5) | ✅ exact lines, 1200ms/1400ms reverse repeats |
| V16 | 523 emoji JSONs, 41MB bundled (Motion §2.3, Cross-Sys App.B, Red Team §2.2, Journeys J8, Contract §7.2) | ✅ `ls assets/emoji \| wc -l` = 523; du = 41M |
| V17 | Composer send fakes 600ms delay then always `success` (States §1, Cross-Sys F5.2, Journeys J3) | ✅ `screens/home_screen.dart:436–441` |
| V18 | “Ver 0 comentarios” renders when totalComments == 0 (States §3, §5) | ✅ `top_comments_card.dart:60–63` special-cases only `== 1` |
| V19 | Dock `minWidth: 320` inside `Positioned(left:16,right:16)` → overflow < 352px (States §5) | ✅ `pandly_adaptive_dock.dart:153–157` |
| V20 | Voice duration hardcoded `Duration.zero`; `updateVoiceDuration` has zero callers (States §5, Cross-Sys F2.4) | ✅ `pandly_adaptive_dock.dart:184`; controller :130–133 unreferenced |
| V21 | Zero error/retry/offline strings in ARBs (States §1) | ✅ grep = 0 hits in app_en/app_es.arb |
| V22 | Third-party IP art ships in `assets/Post_Mockups/` (Red Team threat #2) | ✅ rabbid_*.jpg ×4, angry_bird_listening.jpg, loona_profile.jpg, lolbit_profile.jpg ×2, miss_head*.jpg ×3, pomni_profile.jpg — directory bundled via pubspec |
| V23 | Duplicate Hero tag `'pandly-profile-avatar-hero'` in two simultaneously-mounted trees (Cross-Sys F1.3) | ✅ `profile_status_header.dart:56` + `attachment_control_center_overlay.dart:1061` |
| V24 | `onVoiceStart` never passed by HomeScreen → long-press mic dead (Cross-Sys F2.4, Journeys J3) | ✅ dock declares param (:22,41,201); home_screen passes onSend/onVoiceCancel only |
| V25 | Hardcoded Spanish in always-visible dock (“Escribe un mensaje…”, “Desliza para cancelar”) (Cross-Sys F5.5) | ✅ `pandly_adaptive_dock.dart:19`, `voice_recording_content.dart:39` |
| V26 | No `PopScope`/`WillPopScope`, no `ErrorWidget.builder`, no `FlutterError.onError`, exactly one `Navigator.push` (Cross-Sys F1.2, States §1, IA §1.4, Journeys header) | ✅ all four greps confirm |
| V27 | Chats tab uses outline icon for BOTH active/inactive states (Pixel Craft §8.1) | ✅ `screens/home_screen.dart:65–66` |
| V28 | Import split counts: core typography 11 files / DS typography 5; core colors 20 files (Visual §1.2, §2.1) | ✅ recounted: 11/5 and 20 — exact |
| V29 | `mockPosts` const list at `post_models.dart:125`; hardcoded `genderSymbol: '♀'` at :132; MX-Spanish copy :135+ (Red Team §2.1, §3.1) | ✅ exact |
| V30 | ProfileScreen is 133 lines of locale picker + version tag (IA App.B, Trust/Safety evidence) | ✅ wc -l = 133 |

**Score: 30/30 sampled verifiable claims reproduce at the cited location.** The audits' file:line discipline is genuinely strong — rare in audit sets of this size.

### 1.2 WRONG OR MATERIALLY MISLEADING claims

| # | Claim (source) | Reality (evidence) | Impact |
|---|---|---|---|
| **W1** | Constitution P9: “ChatScreen uses `core/theme/pandly_colors.dart` and HomeScreen uses `design_system/colors/pandly_colors.dart`” | **Reversed.** Active `screens/home_screen.dart:6–8` imports **core** theme; `chat_screen.dart:3` imports **design_system**. Worse: *every* importer of DS colors (`app_shell.dart`, legacy home, chat, explore, profile, bento, dock, theme — 10 files) is **dead code**. The live tree is 100% core-palette. | The flagship example of the Constitution's consistency principle cites the wrong files. Migration scoping changes completely: adopting DS tokens means migrating ~20 live files, not 5. |
| **W2** | Constitution P4 anti-pattern: “mutedGray (#7D8592) on graphiteMist (#17191D) ≈ 3.2:1 — below AA” | Recomputed WCAG ratio: **4.73:1 — passes AA** for normal text. (Even against core's lighter `#2E2E30` it is 3.64:1.) | The Constitution's only quantitative accessibility example is arithmetically wrong; its prescription (switch to coolSilver) solves a non-existent AA failure. Legibility-at-small-sizes remains a real but *different* issue. |
| **W3** | Social Loop §1.1 & §6.1: “CircleDiscoveryOverlay” exists; `onCircleTap` “shows overlay but no feed” (`popular_circles_section.dart:247`) | **No such class anywhere** (grep: 0 hits). Line 249 is `widget.onCircleTap?.call(circle)` with a null callback — tapping does nothing. | A fabricated component name entered the loop inventory; the circle-tap failure is actually *more* severe than described (dead, not degraded). |
| **W4** | Accessibility §2: “The `Semantics` widget is used in exactly 2 places” | **19 `Semantics(` calls across 8 files**: dock system (navigation content, attachment button, voice button, overlay ×8), stickers (feed sticker, sticker text), `popular_posts_section.dart:408`. Visual audit's “27 refs” is also off (23 word-hits). | Accessibility's headline “no screen reader support” is overstated; the correct statement is “~70% of interactive surfaces lack semantics; dock/sticker families already model the pattern.” Changes effort estimate for A11y P0-2. |
| **W5** | Social Loop §7.3: “970+ bundled emojis” | **523** Lottie JSONs (verified twice). | 2× overstatement in the one area Social Loop scores Pandly best-in-class. |
| **W6** | Motion C5 P0-2 & Accessibility rec #10: gate/pause the canvas background's `_tickerController.repeat()` — “stops continuous CPU drain” / “runs continuously” | `PandlyInteractiveCanvasBackground` has **zero usages** — removed from HomeScreen in Ω0-R (per Wave H §1-A1) and confirmed by grep. It cannot burn a single cycle. Cross-System D (F6.4) got this right. | Two P0s attack dead code. Motion C5 was written *after* Ω0-R and is stale. |
| **W7** | Accessibility §1.4.3 table: `textTertiary` (#75FFFFFF) on black “~3.4:1 → **P0**”; `textDisabled` “~2.0:1”; `textSecondary` “~5.3:1” | Composites on black: textTertiary → #757575 = **4.56:1 → passes AA** (barely); textDisabled → **2.48:1**; textSecondary → **8.63:1**. Systematic understatement. | One claimed P0 (#55 row) actually passes. Direction of other rows holds, but the numbers cannot be trusted for remediation targeting without recomputation. |
| **W8** | Pixel Craft priority fix **#1 (S1)**: opaque black shadow at `pandly_bottom_navigation.dart:141`; fix #5 nav-lens formula `:191`; also A11y touch-target rows citing `pandly_bottom_navigation.dart:66,98,129`; Visual radius rows `:51,157` | `PandlyBottomNavigation` has **zero usages** (orphaned with panda_hero, home_top_toolbar, quick_action_card — verified by grep; Cross-System D listed these as orphans but Pixel Craft/A11y/Visual didn't get the memo). | The Pixel Craft list's top ship-order item is unshippable — it edits a ghost. Its *live* sibling finding (chat tab icon, `home_screen.dart:65`) survives. |
| **W9** | Red Team §2.2: binary carries “~70MB+ of assets”; “7.6MB Rive games” counted | `assets/Games_Rive/` is **not listed in pubspec assets** → `wrong_way_racer.riv` (7.9MB) does not ship. Bundled total ≈ **62MB**, not 70MB+. | Directionally right (still egregious), number inflated ~13%. Also `pubspec.yaml:58` cited for emoji is actually line 60. |
| **W10** | Visual §1.2: header says “Design System color imports (**5 files**)” then lists 9 items | Actual count including relative imports: **10 files** — and all 10 are dead-code paths (see W1). The doc contradicts itself and misses the structural point. | Reinforces W1: the “authoritative” palette has no live consumer. |

### 1.3 IMPRECISE but immaterial (noted, not flagged)

- Locale count drifts per document: Social Loop “6 languages,” Red Team “es/en/de/fr/pt (5),” Accessibility “5 languages.” Truth: **7 supportedLocales** (`app_localizations.dart`: en, es, es-MX, pt, pt-BR, de, fr), **6 chips** in the profile picker, 5 generated language classes.
- Hardcoded-color census: Visual claims ~193 `Color(0x…)` outside token files; recount = 183 (excluding both token files). `Colors.*` raw: 255 claimed / 258 counted. Within tolerance; direction correct.
- States audit says “~90 Dart files”: actual 87.
- Social Loop cites surprise-card callbacks at deck `:39`; IA cites `:19–24`; both describe the same nullable-constructor pattern (real issue: HomeScreen instantiates the deck with no callbacks, `screens/home_screen.dart:224`).

---

## 2. CROSS-DOCUMENT CONTRADICTIONS

| ID | Documents in conflict | Contradiction | Recommended resolution |
|---|---|---|---|
| **X-01** | Motion C5 P0-2 + Accessibility #10 **vs** Cross-Sys F6.4 + Wave H A1 | Canvas background is a live CPU hazard (two docs demand gating) **vs** removed/dead since Ω0-R (code confirms: 0 usages) | Strike Motion P0-2 and A11y #10. Record canvas only as Wave H's conditional revival path (§2.2 Justify-or-Die). Motion C5 needs an errata stamp. |
| **X-02** | Constitution P8/P9 **vs** IA/Cross-Sys/Journeys | Constitution treats `app_shell.dart` as the living architecture exemplar (“the AppShell architecture already demonstrates progressive disclosure”; “ChatScreen/HomeScreen literally different products”) **vs** three docs proving AppShell is unreachable dead code | Amend Constitution: replace AppShell exemplar with `screens/home_screen.dart` dock morph; fix the reversed color-import example (W1). A constitution citing dead code as its positive example will mislead every new engineer. |
| **X-03** | IA P0 #1/#2 **vs** Cross-Sys P0 #5 + Journeys fix #1 | IA prescribes **wiring AppShell as root**; Cross-Sys and Journeys prescribe **switching body on selectedIndex inside HomeScreen (IndexedStack) and deleting AppShell**. Mutually exclusive architectures for the same P0. | Adopt Cross-Sys/Journeys route: switch body on `_dockController.selectedIndex`; delete AppShell + second dock. Wiring AppShell would resurrect the duplicate dock, utility deck, and wrong case-2 mapping that Waves D/G want buried. |
| **X-04** | Visual C4 §6.3 (“27 Semantics refs… most in dock”) **vs** Accessibility C6 (“exactly 2 places”) | Both can't be right; neither is (19 calls / 8 files) | Re-baseline: semantics exist in dock+sticker families; feed/post/circle/chips surfaces have none. Scope A11y work to the gaps, credit the existing patterns as templates. |
| **X-05** | Wave H A9 (KILL banner auto-advance) **vs** Motion C5 (P2: fix easing inconsistency) **vs** Accessibility #11/#42 (add pause control) | Three different dispositions for the same timer: kill vs tune vs pause-button | Wave H is marked BINDING and supersedes: delete auto-advance. Do not spend effort building pause controls for a killed feature. |
| **X-06** | Constitution P11/P13 (design_system is sole authority; core deprecated) **vs** reality that DS is consumed only by dead code (W1/W10) | The mandated authority is currently a parallel universe | Sequence token migration as: add missing tokens to DS (oledBase-equivalents, textPrimary/Secondary/Tertiary, intenseRed replacements) → flip 20 live-file imports → delete core. Constitution success-metric wording (“grep returns one file”) is fine; the migration plan must acknowledge the live-tree scope. |
| **X-07** | Social Loop §7.3 (“970+ emojis… best-in-class strength”) **vs** Red Team §2.2 / Wave H §7.2 (41MB bundle = install-conversion tax; slim to 9) | Same asset base praised as differentiator and condemned as existential threat | Not a factual conflict but a framing hazard: implementation plan must adopt Wave H's slimming without Social Loop's “preserve all 523 bundled” implication. |
| **X-08** | Trust/Safety P0 volume (10 items before ANY public beta) **vs** Red Team §2.4 (“treat live rooms as v2… defer”) **vs** Roleplay P0s (character wizard, role switching = ship blockers) | T&S says stranger-mechanics must ship WITH full safety stack *or be deferred*; Roleplay meanwhile demands character creation/role-switching as P0 launch blockers. If rooms/Bottle/Voice defer, several Roleplay P0s lose their launch-blocker status. | Re-stage Roleplay P0-1/P0-2 to P1 pending the product-loop decision. T&S's own “defer equally acceptable” clause governs. |
| **X-09** | Accessibility P0-15/16 (“increase to minimum 44×44”, cites WCAG 2.5.8) **vs** its own §4.1 heading (“2.5.8 Target Size (Minimum 24×24 CSS px)”) | Doc conflates WCAG 2.5.5/AAA + Apple HIG 44pt with 2.5.8's actual 24px AA minimum — while quoting the 24px standard two sections earlier | Standardize: enforce 24dp minimum (WCAG AA) everywhere + 44dp where layout allows (GlassIconButton's 44dp slop-expansion pattern is the right mechanism — resizing the dense reaction cluster would break its design). |
| **X-10** | States P0 framing (“block backend integration — do first”) **vs** Red Team threat #1 (ship one real backend loop first) | Sequencing inversion risk: States wants state machinery before integration; Red Team wants the loop itself immediately | Compatible if ordered: States' `design_system/states/` package + error surfaces (week 1–2) → repository seam + ListView.builder (Red Team week 2–3) → first real loop. Make the dependency explicit in the plan. |
| **X-11** | Pixel Craft S1 #1 (opaque shadow, dead widget — W8) **vs** Cross-Sys P2-16 (delete orphan widgets incl. pandly_bottom_navigation) | One doc's top fix is another doc's deletion target | Delete the orphans first (Cross-Sys wins); transfer any still-relevant findings (opaque shadow pattern) to the live `ActiveDestinationLens` shadow inventory before deletion. |
| **X-12** | Motion C5 §5.4 “Minimum hit target ✅ … 44dp touch slop on glass buttons” **vs** Accessibility §4.1 (26px pills “borderline FAIL”, join button FAIL) | Same codebase declared compliant-by-slop in one audit and failing in another | Truth: GlassIconButton expands slop to 44; ReactionPill/_CircularAddPill/join button do not. A11y audit is right on the specific widgets; Motion's blanket ✅ is wrong. Fix the four named widgets, don't relitigate the pattern. |

---

## 3. DEDUPED FINDING REGISTRY

Canonical IDs for the Master Verdict and implementation plan. “Sources” lists the waves that independently reported the same underlying issue — plan against the canonical ID **once**, not N times.

| Canonical ID | Issue (deduplicated) | Sources | Disposition |
|---|---|---|---|
| **UX-001** | Duplicate token systems: 2× PandlyColors, 2× PandlyTypography (+font-name mismatch), 3× radii, 2× ThemeData (core mounted, DS dead); 20 live files on core | Const P1/P11/P13 · Visual §1–2, §4, P0.1–P0.5 · Pixel §2.1/§7.6 · XSys F5.3/P1-10 | Single migration epic |
| **UX-002** | Dock destinations don't navigate; Explore/Chat/Profile unreachable; AppShell+legacy HomeScreen+second dock are dead (~430 lines working UI trapped) | IA §1.2 crit., P0-1/2 · XSys F2.5/P0-5 · Journeys J7/J1 · Red Team §0 | One epic: body switch on selectedIndex; delete orphans |
| **UX-003** | 15+ dead tap handlers (surprise cards ×3, rooms ×5, circles/ver-todos, post header/menu/comments/view-all, GIF/messages/groups/notifications) | IA §4.3 · Social §1.3/App.A · Journeys J1/J2/J5/J6 · Roleplay P0-3 | Wire-to-stub epic (detail screens can be minimal sheets) |
| **UX-004** | Create loop lies: fake send success, message vanishes, no template/format picker | States §1 · XSys F5.2 · Journeys J3 | Epic: truthful composer→post pipeline |
| **UX-005** | Idle-animation stack on Redmi 12C: sensor@gameInterval→setState, breathing lens, 10 badge pulses, banner timer, Rive autoplay; no visibility gating | Motion §2 · XSys F6.1/F3.6/F3.3 · Contract A1–A11 · A11y §5 | Wave H owns it; execute Week-1 KILL list |
| **UX-006** | Emoji bundle: 41MB/523 Lottie in APK, grid animates ~all visible cells | Motion §2.3/P2-6 · RT §2.2 · XSys P2-17 · Journeys J8 · Contract §7.2 | Wave H lazy-load contract |
| **UX-007** | Overlay layering/back-gesture chaos: search under dock, keyboard lifts dock over modals, emoji sheet behind keyboard, no PopScope, dup Hero tag | XSys F1.1–F1.5, F2.1–F2.3, F7.1–F7.3 · IA P1-12 | One coordinator epic (OverlayCoordinator + PopScope + unfocus rules) |
| **UX-008** | Comment journey broken: reply/thread missing, view-all dead, “Ver 0 comentarios” bug | Social P0-4/5 · Journeys J2 · States §3/P0-6 | Includes the 0-comments guard |
| **UX-009** | Search dead-end: gesture excellent, query lifecycle void; also no results surface states | IA §4.4 · Social §4.1 · Journeys J9 · States §3/§6-10 | Client-side filter first |
| **UX-010** | Global error/crash surface absent (ErrorWidget.builder, FlutterError.onError, branded ErrorStateView) | States §1/P0-5 | Unique to States |
| **UX-011** | Skeleton/loading/empty states absent app-wide; spinner clashes with glass | States §2/§3 · Motion P1-3 | States package epic |
| **UX-012** | Screen-reader gaps on live surfaces: no semantics on posts/reactions/chips/tabs/images; alt-text missing | A11y §1.1.1, §2, §4.1.2 · Visual P1.3 | Template off dock/sticker patterns |
| **UX-013** | Keyboard/focus support absent outside stickers (no focus rings, no focus management, no skip nav) | A11y §2.1.1, §2.4.x | Desktop/web-contingent staging |
| **UX-014** | Contrast failures on glass composites + sub-10px type (recompute ratios first — see W2/W7) | A11y §1.4.3, §6 · Const P4 (math corrected) | Re-measure, then fix survivors |
| **UX-015** | Reduced-motion not honored globally (sensor, pulses, Rive, canvas-n/a); MotionTier ladder needed | A11y §5.2, P0-12/17 · Contract §6 | Wave H MotionTier supersedes |
| **UX-016** | Touch targets <24dp on live widgets (reaction pills, circular pills, join button, ver-comentarios link) | A11y §4 | Slop-expansion, not resize |
| **UX-017** | Feed architecture: eager Column of const mockPosts; no builder/slivers/repository/timestamps | RT §2.1/threat 6 · Social P1-6 · States §2 note | Pre-backend seam epic |
| **UX-018** | T&S baseline absent: age gate, report/block/mute, filters, ToS/guidelines, CSAM hook, teen defaults, crisis resources, deletion/export | T&S P0-1..10 · RT §2.7/moderation math · Social §6.4 · IA gap table | Client-side stubs pre-backend; schema now |
| **UX-019** | Third-party IP assets in binary (Rabbids/Rovio/ViziePop/Cawthon/CN) + fandom-room legal posture | RT threats 2/8 | Immediate purge |
| **UX-020** | Share/repost/virality mechanics absent | Social P0-2 · Roleplay P0-5 · Journeys J2/J4 | Fold into UX-003 post-menu sheet |
| **UX-021** | Push notifications/retention loops absent (streaks, badges, unread, timestamps rendering) | Social P0-3/P1-6/§2.2 · RT threat 9 · Journeys J11 | Blocked on backend; client badge affordance exists unused |
| **UX-022** | Character creation / role switching nonexistent (roleplay premise unimplemented) | Roleplay P0-1/2 · Journeys J10.3 | Re-staged per X-08 |
| **UX-023** | Persistence layer absent (reactions/joins/drafts die with process) | Journeys J11/fix5 · Social §2 | shared_preferences epic |
| **UX-024** | Localize hardcoded strings (dock ES, pull-pill “Buscar en Pandly…”); state strings missing from ARBs | XSys F5.5 · States P0-7 | Small epic |
| **UX-025** | Voice recording unreachable + Duration.zero lie + drag-to-cancel label false | XSys F2.4 · States §5/P1-18 | Wire-or-remove |
| **UX-026** | Draft race in close/openComposer delayed closures (250ms window wipes restored draft) | XSys F2.6/P2-13 | Generation-counter fix |
| **UX-027** | Three stacked filter systems, none connected (feed tabs, category chips, room filter pills) | XSys F3.5/P1-8 · IA §2.1 · Social §4 | Lift one, delete one |
| **UX-028** | Pixel-craft violations on live surfaces: chat icon pair, nested radii in surprise deck, 27 shadows→5, 9 reds→4, border-weight canon, gutter 12-vs-16, formatter M-branch bug, ⋯ teaser fade | Pixel Craft (live-surface subset) | Batch polish epic |
| **UX-029** | Lottie error handling missing on pills/picker (red-box risk in release) | States §5 | errorBuilder parity with stickers |
| **UX-030** | Pull-to-search false trigger during flings; future pull-to-refresh collision | XSys F3.1 · States §5 | Ownership rule |

**Double-counting warning:** UX-001 appears in ≥4 docs, UX-002 in ≥4, UX-003 in ≥4, UX-005 in ≥4, UX-006 in 5, UX-018 in 3. An implementation plan built by concatenating the wave recommendation tables would contain ~35–40% duplicate line items. Use this registry as the single backlog source.

---

## 4. COVERAGE GAPS — What No Document Audited

| Gap | Evidence of gap | Risk |
|---|---|---|
| **Onboarding / first-run / auth flows** | IA P2-19 is a single line (“Add onboarding/first-run flow”); T&S covers age-gate only; zero docs design sign-in/up UX, account recovery UI, or empty-account first-session choreography | Auth is the highest-friction journey in social apps; discovered late it forces IA reshuffles |
| **App icon / splash screen / launch sequence branding** | `flutter_launcher_icons` configured; nobody reviewed icon craft, adaptive-icon layers, splash compliance (Android 12+ SplashScreen API) | Launch-polish debt; store-review nit risk |
| **Notifications UI** (permission priming, notification center/sheet, badging rules) | Absence noted (Social §2.2, IA gap table) but no design exists anywhere; `hasNotificationDot` capability sits unwired | Retention channel unbudgeted |
| **Settings IA** (beyond the privacy list in T&S §3.2): account, display, data saver, motion tier toggle, about/licenses | T&S specifies privacy settings only; no settings navigation proposal | Settings screen will be invented ad hoc |
| **Localization QA** — translation quality de/fr/pt, pseudo-locale overflow testing, string-length budgets, RTL decision record | Red Team flags content-vs-chrome dialect problem (good) but no doc runs locale QA or records the RTL go/no-go (States §5 raises it, unanswered) | German/Portuguese overflow bugs found in production |
| **Tablet / foldable layouts** | States notes maxWidth 460 gutters + hardcoded 300 bubble cap; no two-pane proposal; foldable hinge/posture never mentioned | Tablet = stretched phone at launch |
| **Landscape mode** | One sentence in States (“no landscape layout anywhere”). Dock/overlays/keyboard-insets behavior unexamined | Landscape is a broken state today; nobody scoped it |
| **Store listing assets / screenshots / Data Safety form content** | Only T&S §3.5 mentions the Data Safety form in passing | Listing-day scramble; privacy-label mismatches cause removals |
| **Crash reporting & analytics selection** (Sentry/Crashlytics, consent mode, event taxonomy) | States demands logging hooks; nobody picks tooling, redaction policy, or consent gating (GDPR) | Instrumentation retrofitted blind later |
| **Update / forced-upgrade flow** | `Upgrade.json` (62KB) sits at repo root; zero docs mention client update UX, kill-switch, or min-version enforcement | Broken builds strand users with no upgrade path |
| **Web/desktop viability** | `web/`, `windows/`, `macos/`, `linux/` dirs exist; Red Team's pivot plan assumes “codebase already targets web” — unverified (shader/Impeller dependencies likely break web) | Pivot option may be illusory |
| **Test suite coverage audit** | `test/` exists (regression tests from Ω-waves referenced in older docs); no Wave A–H doc inventories coverage or golden strategy beyond Contract §4.2 caveat | Regression safety net unknown as refactors begin |
| **License compliance surface** (in-app licenses screen, AGPL §13 obligations, attribution) | Zero mentions across all 14 docs (see §5.1) | Legal exposure independent of store review |

---

## 5. FEASIBILITY CHALLENGES

### 5.1 License conflict: AGPL-3.0 + “Pandly Inc.”
The repo LICENSE is **GNU AGPL-3.0**; `liquid_glass_easy` is MIT (fine); google_fonts/sensors_plus Apache-ish (fine). No audit addresses:
1. **AGPL §6/§13 obligations attach to the shipped app.** Store distribution is permitted, but requires source offer + license notices in-app (“About/Licenses” screen doesn't exist — none of the 14 docs noticed).
2. **§13 network copyleft reaches the planned backend.** T&S/Red Team push hard toward server contracts (age bands, report schemas, ASR pipelines). Under AGPL, users interacting with that server over a network are entitled to the *combined* source of modifications. If Pandly Inc. intends proprietary infrastructure or future relicensing, every line written now deepens the entanglement. This is a board-level decision the audit set silently assumes away.
3. **Vendor T&S stacks (Yoti/Persona/k-ID/Hive/Rekognition) are SaaS, not linked works** — permissible, but their output feeds an AGPL system; contract terms should be checked for indemnity flow-through. Costed nowhere.
4. The IP-asset purge (UX-019) is doubly mandatory: infringing assets are incompatible with AGPL redistribution *and* store terms.

### 5.2 Low-end target (Redmi 12C) tensions
- **Wave H is the only doc that takes the device seriously** — its idle budget (B1–B3) is the correct backbone. Conflicts:
  - **Google Fonts runtime fetching** (current behavior) on Go-class devices with intermittent connectivity = FOUT + data cost. Visual P2.4 (bundle fonts) aligns; make it P1, not P2 — but bundling adds ~1–2MB against Wave H's −40MB, net fine.
  - **Accessibility P0-1 “convert ALL GestureDetector to InkWell”** would destroy the custom spring pressables (jelly press physics live in Listener/GestureDetector chains). Feasible alternative: keep gestures, wrap with Semantics+Focus (the PandlyFeedSticker pattern proves it). Blanket conversion is impractical and unnecessary.
  - **T&S teen ASR monitoring of live audio** is server-side cost-per-minute forever; Red Team's “live rooms are v2” is the only budget-compatible answer. These two docs agree in effect but never say so explicitly — the plan must encode it.
  - **Wave H test farm** (nightly Redmi 12C device-lab with gfxinfo/top assertions) is real infra cost for a team this size; consider a single physical device + scheduled job instead of a “farm.”
- **41MB emoji removal vs. offline-first Gen Z markets:** Wave H's fallback-glyph chain handles it. Endorse.

### 5.3 Recommendations that are impractical or mutually undermining
1. **IA's “wire AppShell as root” (P0 #1)** — resurrects a second dock, an unmounted theme, a buggy index map, and the utility deck that three other waves want deleted. Superseded (X-03).
2. **Pixel Craft's ship-order #1** — edits dead code (W8). Re-queue the *pattern* against live lenses.
3. **Constitution P12 “≤3 concurrent springs”** is unenforceable as stated — a single sticker grid instantiates 2 controllers per visible card (Motion App.C estimates 30–60 controllers during scroll). Wave H's ambient-license model is the enforceable version; P12 should cite it rather than a raw count.
4. **Constitution P15 “exactly 3 typography levels max per screen”** conflicts with the current 19-size reality and with Pixel Craft's own recommended 6-step ramp. Pick one number (6) and amend.
5. **A11y's “automated accessibility audit score ≥95 on every screen” success metric** — no such tooling exists in-repo (no accessibility scanner CI); metric without harness = dead letter. Either fund the harness (Flutter `integration_test` + semantic dump diffs) or drop the number.
6. **Trust/Safety P0-6 “CSAM hash-match hook at ingest” rated S–M:** client-side hash matching is not meaningfully implementable (the hash corpus cannot ship safely in-client); the real deliverable is the ingest API slot + vendor contract. Effort rating understated unless rescoped to “schema slot only.”
7. **Social Loop P0-3 “wire push notifications” as ship blocker** — impossible pre-backend; the honest client-side P0 is the permission-priming + badge affordances. Re-stage.

---

## 6. REVISED TOP-20 PRIORITY LIST

Method: start from all items claimed P0 across waves (IA 5, Social 5, Roleplay 5, Motion 3, A11y 18, States 7, T&S 10, Cross-Sys 5, Red Team implicit 3 ≈ **61 claimed P0s**). Collapse duplicates per §3, strike dead-code/wrong items (W6, W8, W2), then rank by (real-user impact ÷ effort) with legal/store risk weighted above UX polish. Effort: S ≤1d, M ≤1wk, L >1wk.

| Rank | ID | Item | Why it outranks the others | Effort |
|---|---|---|---|---|
| 1 | UX-019 | **Purge third-party IP assets from binary** (+CI hash ban-list) | Only item that blocks a listing by itself regardless of everything else; hours of work | S |
| 2 | UX-002 | **Make dock navigation real** (body switch on selectedIndex; wire existing Chat/Profile/Explore; delete AppShell + orphans) | Un-breaks the app's core mental model for every user, every session; the screens already exist | M |
| 3 | UX-003 | **Wire or disable all dead taps** (surprise cards, rooms, circles/ver-todos, post header/menu/comments) — minimal detail sheets count | Ends the “loudest buttons do nothing” betrayal documented in J1/J2; disabling is acceptable interim | M |
| 4 | UX-004 | **Truthful create loop**: composer publishes into local feed (persisted) or relabels honestly + render the existing-but-dead error state | Fake success destroys trust faster than dead ends (J3 verdict); enum/motion tokens already exist | M |
| 5 | UX-010 | **Global crash/error surfaces** (ErrorWidget.builder → branded view; FlutterError.onError + dispatcher logging) | Cheap foundation every later epic depends on; protects brand during the churn of ranks 2–4 | S |
| 6 | UX-007 | **Overlay coordinator**: PopScope back handling, search-above-dock z-order, unfocus-before-sheet, Hero tag dedupe, keyboard-inset awareness | Six concrete reproducible breakages incl. latent Hero crash; isolated to HomeScreen stack | M |
| 7 | UX-025 | **Wire or remove voice recording** (pass onVoiceStart, drive duration ticker, real drag-cancel, mic-denied state) | Currently a lie in both directions (can't start; would show eternal 00:00); small, self-contained | S |
| 8 | UX-008 | **Comment journey**: fix “Ver 0 comentarios” guard + comments sheet w/ optimistic input + view-all destination | Comments are the deepest working engagement rung; bug fix is trivial, sheet reuses demoTopComments | S–M |
| 9 | UX-009 | **Search returns results** (client substring filter over posts/circles/rooms) + result/empty/error states | Best gesture in the app currently converts delight into distrust; afternoon-scale fix | S |
| 10 | UX-005 | **Execute Wave-H Week-1 KILLs**: banner auto-advance, pulse/glow loops, sensor demotion after settle, breathing license | Battery/CPU on the baseline device; contract already BINDING — this is execution, not design | M |
| 11 | UX-001 | **Token unification**: port missing tokens into design_system, mount full ThemeData, migrate 20 live files, delete core/theme (keep spacing as re-export) | Stops the bleeding that makes every future change 2×; prerequisite for theming/dynamic type | L |
| 12 | UX-017 | **Feed seam**: ListView.builder + PostRepository interface + timestamps field + resized decodes verification | Must land *before* backend or the retrofit becomes a rewrite (RT threat 6); cheap while mock | M |
| 13 | UX-006 | **Emoji slimming**: bundle 9, CDN manifest + LRU cache (Wave H §7.2) | −40MB APK = install-conversion win measured on every UA dollar | L |
| 14 | UX-018a | **Store-readiness safety stubs**: age gate (neutral DOB), ToS/guidelines acceptance, report flow skeleton w/ reason taxonomy on every content node, block/mute UI stubs, crisis-resources entry | Apple 1.2/Play Families rejection is guaranteed without these; stubbable client-side now | M–L |
| 15 | UX-023 | **Persistence primitives** (shared_preferences: reactions, joins, drafts, published posts, date-seeded shuffle) | Converts Day-2 from rerun to delta; unlocks meaning for ranks 3/4/8 | S–M |
| 16 | UX-012 | **Screen-reader pass on live surfaces**: Semantics(button/state) on reactions, chips, tabs, cards; alt labels on images/emoji; template = dock/sticker pattern | Largest a11y gap per effort; W4 shows the pattern already exists in-repo to copy | M |
| 17 | UX-024 | **Localize hardcoded strings** (dock, pull-pill) + author all state strings into 7-locale ARBs alongside components | 6-locale backfill compounds with delay; trivial while surfaces are being rebuilt anyway | S |
| 18 | UX-016 | **Touch-target fixes via slop expansion** on ReactionPill, _CircularAddPill/_CircularCommentsPill, join button, ver-comentarios link (≥24dp AA; 44dp slop) | Four widgets; avoids redesigning the dense cluster; closes the worst motor-accessibility fails | S |
| 19 | UX-015 | **MotionTier reduce-motion ladder** (OS setting + battery saver; sensor unsubscribe, static poster frames, blur halving) | Legal-adjacent (accessibility) and battery win in one mechanism; Wave H §6 is fully specified | M |
| 20 | UX-014 | **Contrast remediation — recomputed**: raise glass fill/border or add scrims only where measurement (not the flawed §1.4.3 numbers) shows failure; retire <10px functional type | Real failures exist (glass borders ~1.8:1, 8.5px pills) but the audit's table mislabels several passing pairs — measure first | M |

**Demotions worth stating openly:**
- *Push notifications* (Social P0-3) → blocked on backend; client-side badge/priming folded into UX-021 backlog. Not executable now.
- *Character creation wizard + role switching* (Roleplay P0-1/2) → P1, staged behind the product-loop decision (X-08). Building identity creation before any loop exists optimizes an empty stage.
- *Share button* (Social P0-2 / Roleplay P0-5) → folded into UX-003's post-action sheet; standalone virality mechanics remain P2 until there is content worth sharing.
- *Keyboard navigation everywhere* (A11y P0-1) → P2 for a touch-first Android/iOS product; revisit if web/desktop ships.
- *Skip-nav links, heading landmarks, aria-live regions* (A11y P0-5/8/18 partial) → P1: good practice, not beta blockers on a single-screen touch app.
- *Canvas background gating* (Motion P0-2, A11y #10) → **struck**: dead code (W6).
- *Post-detail + room-detail screens as separate P0 epics* (IA #4/#5) → merged into UX-003 as minimal sheets; full detail screens are P1 once routing exists.

---

## 7. GATE DECISION FOR MASTER VERDICT

**PASS WITH CONDITIONS.**

1. The evidence layer is trustworthy: 30/30 spot-checked citations resolve to accurate code. The wave set correctly identifies the two existential truths — *nothing navigates* and *no loop persists* — and the Red Team's strategic framing survives scrutiny.
2. Before the Master Verdict consumes these waves, apply: the 10 errata (§1.2), the 12 resolutions (§2), and the dedup registry (§3) as the sole backlog source. Treat Wave H as binding wherever it speaks (it is the only internally consistent performance authority).
3. The plan must add the 13 uncovered areas (§4) — at minimum auth/onboarding, notifications UI, update-flow, and license-compliance surfaces — or the Master Verdict should declare them out-of-scope explicitly rather than implicitly.
4. The AGPL question (§5.1) requires a business decision, not an engineering one. Flag it to Pandly Inc. before the backend contracts are drafted, because it is cheapest to answer before code exists.

*Reviewed adversarially. All counter-claims above carry reproducible evidence paths.*
