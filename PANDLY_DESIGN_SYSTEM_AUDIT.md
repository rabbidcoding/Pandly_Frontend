# PANDLY DESIGN SYSTEM AUDIT — TOKEN SYSTEM (UX-SYS-001 CANONICAL)

> **Date:** 2026-08-25
> **Scope:** Canonical token-system audit — multiple visual sources of truth (UX-SYS-001), severity ruling, full token inventory, typography/loading, responsive behavior, semantics coverage, findings register.
> **SCOPE RULE:** `lib/features/home/presentation/screens/home_screen.dart` (mounted at `main.dart:52–54`) is the **ACTIVE_REACHABLE** surface. Severity judgments weight ACTUAL visible impact on HomeScreen. Unwired screens (`app_shell.dart` → legacy `features/home/presentation/home_screen.dart`, `chat_screen.dart`, `explore_screen.dart`, `profile_screen.dart`) count **only as drift risk** — zero user visibility.
> **CORRECTIONS APPLIED:** W1–W10 from `PANDLY_ADVERSARIAL_REVIEW.md` override earlier errors. Most consequential here: **W1/W10 — the design_system palette has ZERO live consumers** (all 10 DS-color importers are dead code); the active HomeScreen imports **core** theme via `main.dart`. W8 — `pandly_bottom_navigation`, `quick_action_card`, `home_top_toolbar`, `panda_hero`, `pandly_interactive_canvas_background` are orphaned (verified: zero importers each). All counts below were re-derived by grep for this audit.
>
> **No production changes made. Audit only — DO NOT CONSOLIDATE as a side effect of reading.**

---

## REACHABILITY MAP (basis for every ruling below)

```
main.dart ──► core/theme/pandly_theme.dart (minimal ThemeData, bodyMedium only)
          └─► screens/home_screen.dart ──► CORE colors/typography/spacing
                                          ├─► design_system/geometry (squircle borders)   [LIVE]
                                          ├─► shared/premium_glass_surface.dart           [LIVE renderer]
                                          ├─► features/home/widgets/* (10 live widgets)   [LIVE]
                                          ├─► features/adaptive_dock/**                   [LIVE]
                                          └─► shared/glass_icon_button.dart               [LIVE]
main.dart ──► ShaderWarmupOverlay ──► design_system/liquid_glass/rolu_glass_styles.dart      [LIVE, offscreen 1×1 @ 0.01 opacity only]

DEAD TREE (zero importers upstream): app_shell.dart → features/home/presentation/home_screen.dart,
chat/explore/profile screens, design_system/{theme,typography,bento,dock}, DS PandlyColors.
ORPHANS (zero importers at all): quick_action_card, home_top_toolbar, pandly_bottom_navigation,
pandly_interactive_canvas_background, panda_hero.
```

Import-graph evidence: `grep importers of app_shell = 0`; legacy home/chat/explore/profile imported only by `app_shell.dart:10–13`; orphan files have zero importers (greps run 2026-08-25).

---

# SECTION 1 — UX-SYS-001: MULTIPLE VISUAL SOURCES OF TRUTH

## 1.1 Semantic Equivalence Table

Call-site counting method: import statements per file (`grep -rln`) × token references (`grep -c 'Class\.'`). LIVE = reachable from `main.dart`; DEAD = imported only by dead code; ORPHAN = imported by nothing.

### COLORS

| SEMANTIC_INTENT | CORE_VALUE (`core/theme/pandly_colors.dart`) | DESIGN_SYSTEM_VALUE (`design_system/colors/pandly_colors.dart`) | GLASS_VALUE (`rolu_glass_tokens.dart`) | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|
| Background base | `oledBase #000000` (:10) | `graphiteMist #17191D` (:11) | — | Core: 20 files / 66 refs (**52 reachable**, rest orphaned); DS: 10 files / **0 live** | 1 live, 4 dead | Scaffold is pure black on Home (`home_screen.dart:150`); DS claims #17191D but is never rendered | **core** (only live def); DS candidate blocked by W1 |
| Background secondary | `oledSurfacePrimary #222224` (:11), `softGraphite #363638` (:16) | `softGraphite #1E2127` (:14) | — | Same split as above | 1 / 4 | Name collision: core softGraphite (#363638) ≠ DS softGraphite (#1E2127) | core (live); values diverge 2× lightness |
| "Graphite mist" surface | `graphiteMist #2E2E30` (:15) | `graphiteMist #17191D` (:11) | — | Same-name, different-color collision (V1 ✅) | — | If DS ever mounts, same token flips 2 shades darker | Must be resolved before any migration |
| Surface elevated | `slateGlass #252A32` (:17) | `slateGlass #252A32` (:17) — identical | — | LIVE refs: `profile_status_header.dart:81,295`, `popular_circles_section.dart:603`, `post_header.dart:51`, `asset_image_safe.dart:72`, `glass_icon_button.dart:163` | 1 | None (values agree) | Either — only agreeing pair |
| Divider/line | `mistLine #313743` (:18) | `mistLine #313743` (:20) — identical | — | Live refs: 0 (only dead legacy home:51); bento (dead) uses it | 0 live | None today; latent | Either |
| Text primary | `textPrimary = white @95%` (:30) | `snowWhite #F5F7FA` (:37) | — | Core model: baked into live typography base (`core/theme/pandly_typography.dart:17`); direct `textPrimary` refs live: 0; DS model: 0 live | 1 | Opacity-composited white vs solid off-white — subtly different on glass | core model (live); DS needs text-opacity tokens (X-06) |
| Text secondary | `textSecondary = white @65%` (:31) | `coolSilver #A9B0BC` (:40) | — | `textSecondary`: 7 live refs (posts/circles/header/dock); `coolSilver`: 1 live (`navigation_dock_content.dart:73`) | 1 | Both render simultaneously on Home dock row — two different "secondary" grays visible together | Unify eventually; document duality |
| Text tertiary | `textTertiary = white @46%` (:32) | `mutedGray #7D8592` (:43) | — | `textTertiary`: 1 live (`top_comments_card.dart:67`); mutedGray: 0 live | 1 | Comment-count text color differs from every other secondary text | core (live) |
| Accent PRIMARY red | `intenseRed #FF2D20` (:21) | **`redPandaEmber #E6533C`** is DS's primary (:24) | `identityTint 0x22E6533C` (:26) | intenseRed live: circles ×6 (:174–202), voice_recording:55, orphan nav ×2; redPandaEmber live: dock cursor (`dock_text_field.dart:31`) | 1 | Two different "primary" reds on the SAME surface (circle hearts vs dock cursor) | Contested — see §3.1 |
| Accent glow/hover | `emberGlow #FF6A4D` (:25) | `emberGlow #FF6A4D` (:27) — identical value | `activeTint 0x22FF6A4D` (:27) | Live: 0 (all 10 refs in dead files) | 0 | None (unused on Home) | Either |
| Accent deep/pressed | `burntRed #C63D2F` (:26) | `burntRed #C63D2F` (:30) | — | Live: 0 | 0 | Unused | Either |
| Warm secondary | `softFurOrange #F08A5B` (:27) | `softFurOrange #F08A5B` (:33) | — | Live: 0 (dead explore/chat/profile only) | 0 | Unused | Either |
| Accent hot (core-only) | `luminousRed #FF3B30` (:22), `activeOrangeRed #FF4B0A` (:23) | *(no equivalent)* | — | luminousRed: theme-only (`core/theme/pandly_theme.dart:16`); activeOrangeRed: orphan quick_action_card:28,128 | 0–1 | luminousRed value re-implemented as literal `0xFFFF3B30` in live `voice_send_button.dart:57` | core, but literal duplicates it |
| **De-facto brand red (UNTOKENIZED)** | — | — | — | `Color(0xFFFF453A)` hardcoded ×9 live sites: `home_screen.dart:286,292,302`, `feed_category_chips.dart:26`, `pandly_surprise_cards_deck.dart:92,94`, `profile_status_header.dart:306,335`, `space_rive_hero.dart:56`, `glass_icon_button.dart:235,237` | 1 | This is what users actually see as "Pandly red" — exists in NO token system | New token required |

### RADII

| SEMANTIC_INTENT | CORE (`pandly_radii.dart`) | DESIGN_SYSTEM (`pandly_geometry.dart`) | GLASS (`rolu_glass_tokens.dart`) | PREMIUM_GLASS default | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|---|
| compact | 15 (:9) — **dead**: 0 importers | 16 (:14) | 16 (:36) | — | Live hardcodes 16: `popular_posts_section.dart:203,242` | 1 | 15 never renders; 16 is live norm | DS/Glass agree @16 |
| **standard** | **17** (:10) — dead | **20** (:17) | **20** (:37) | **17.0** (`premium_glass_surface.dart:17`) | Explicit live overrides: 20 (`home_screen.dart:345`, `voice_send_button.dart:53`); **18** (`popular_circles_section.dart:324,329`, `top_comments_card.dart:37`); 17 leaks via every `PremiumGlassSurface()` that omits borderRadius | 1 | Three different "standard" corners visible simultaneously on Home (search 20 · circle cards 18 · default glass 17) | DS 20 — but 17 leak must close first |
| large/card | 20 (:11) — dead | 24 (:19) | card 24 (:38) | — | Live uses **22**: `post_single_images.dart:32,119` | 1 | Post images match neither 20 nor 24 | DS 24 |
| hero | 32 (:13) — dead | 40 (:22) | 40 (:42) | — | Live: 0 (dead DS theme only) | 0 | — | DS 40 |
| dock | — | — | dock 27 (:40) | — | Live: `pandly_adaptive_dock.dart:125–129` (27 normal / 31 multiline — 31 is off-token) | 1 | Dock obeys Glass tokens; 31 invented ad hoc | RoluGlassRadii.dock |

### SPACING

| SEMANTIC_INTENT | CORE (`pandly_spacing.dart`) | DESIGN_SYSTEM | GLASS | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|
| Scale steps xs–xxl | 4/8/12/16/20/24 (:5–10) | *(no equivalent)* | *(no equivalent)* | **6 live refs, 3 distinct tokens, 1 file** (`screens/home_screen.dart:195,197,218,225,229,233`); V12 ✅ recount = 7 incl. definition | 1 | None where used; everywhere else raw numbers | core (sole owner) |
| Semantic gaps | pageH 12, toolbarGap 12, heroGap 8, quickActionsGap 10, sectionGap 14 (:12–16) | — | — | 3 of 5 tokens used; `topToolbarToHeaderGap`/`heroToQuickActionsGap` = 0 refs | 1 | `SizedBox(height: 14)` hardcoded right next to token use (`home_screen.dart:237`) | core |
| Ad-hoc ladder | *(undefined)* | — | — | **21 distinct numeric values** in live tree: 1,2,3,3.5,4,5,6,7,8(×24),10(×21),12,14(×8),16,20,22,24,28,52,58,300 | 1 | Off-scale values 3,5,6,7,10,14,22 dominate gutters users see | Tokens exist; adoption is the failure |

### TYPOGRAPHY

| SEMANTIC_INTENT | CORE (`core/theme/pandly_typography.dart`) | DESIGN_SYSTEM (`design_system/typography/pandly_typography.dart`) | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|
| UI base style | `diatypeBase` — fontFamily **'ABCDiatype'**, color `textPrimary` (95% white) (:14–21) | `diatypeBase` — fontFamily **'Diatype'**, color `snowWhite` (#F5F7FA) (:15–22) | Core: 11 files (9 reachable, 2 orphaned); DS: 7 files (**0 live** — all dead, W10 corrected) | 1 / 4 | Font-name mismatch (V10 ✅); neither family is bundled → both resolve to nothing; live text is really Google Inter | core (live); name must unify at bundling time |
| Editorial | `arizonaBase` italic 'ABCArizona'→Newsreader (:23–34) | `loreHeading`/`loreBody`/`quote` 'Arizona'→Newsreader (:137–188) | Core: live via hero/editorial paths; DS: 0 live | 1 / 4 | Same substitution strategy; DS adds sizes core lacks | Merge later |
| Mono/instrument | `azeretBase`, `liveBadge`, `counterText` (:36–110) | `instrument`, `cyberCounter` (:191–225) | Core live: dock/overlay badges; DS: 0 live | 1 / 0 | Identical font, divergent colors (core textSecondary vs DS emberGlow) | core |
| Named styles | userName 17.5, sectionTitle 18, actionTitle 15.5, searchHint 13.5, editorialHero 23, editorialSub 12, circleName 13.5, circleMembers 11 (:46–122) | Full Material3 TextTheme, 15 styles 48→11 (:24–127) + metadata (:129) | Widgets bypass BOTH: **57 raw `fontSize:` overrides in live tree** | 1 | Mounted app theme carries ONLY `bodyMedium` (`core/theme/pandly_theme.dart:19–21`) → `Theme.of(context).textTheme` is stock Flutter dark, not Pandly | core styles are de facto canon; DS TextTheme is the better artifact, currently dead |
| TextTheme mount | `TextTheme(bodyMedium: diatypeBase)` (core theme) | `textTheme` 15 styles (DS theme, dead) | `main.dart:43` mounts **core** | 1 | Any `Theme.of` consumer gets Flutter defaults | Single-theme migration epic |

### SHADOWS

| SEMANTIC_INTENT | CORE | DESIGN_SYSTEM | GLASS | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|
| Elevation/shadow tokens | *(none)* | *(none)* | *(none)* | **Zero shadow tokens exist in any system.** 27 inline `BoxShadow(` in live tree + 1 dead (total 28) | 1 | See §3.6 dedupe: 27 definitions → 7 distinct visual outcomes, all hand-rolled | No candidate — token class must be created |

### GLASS OPACITIES

| SEMANTIC_INTENT | CORE (`PandlyColors.glass*`) | DESIGN_SYSTEM (`RoluGlassAppearanceTokens`) | PREMIUM_GLASS_SURFACE levels | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|
| Fill | `glassFillBase 0x0E ≈ 5.5%` (:42) | `neutralTint 0x1A ≈ 10.2%` (:24), `elevatedTint 0x24 ≈ 14.1%` (:25) | soft 3.5% / medium 5.5% / elevated 8.5% (`premium_glass_surface.dart:52–62`) | **Core glass tokens: 0 consumers anywhere** (grep: 0 hits outside own file). Rolu tints: consumed only by `rolu_glass_styles.dart` → whose only live consumer is the 1×1 offscreen shader-warmup lens (`shader_warmup_service.dart:37–41`). PGS levels: **the actual renderer of every HomeScreen glass surface** (5 live call-site files) | 1 | Coincidence alert: core fillBase 5.5% == PGS medium 5.5%, but border/highlight pairs disagree (core 18%/17% vs PGS 20%/18%) — near-duplicate, independently derived, guaranteed to drift | PGS levels (live renderer); fold others into it |
| Border | `glassBorderMain 0x2E ≈ 18%` (:44), `glassBorderBottom 0x12 ≈ 7%` (:45) | *(tints double as borders)* | soft 14% / med 20% / elev 26% (:64–74) + hardcoded `0x33FFFFFF` in `navigation_dock_content.dart:48` | Mixed | 1 | Dock border 20% vs card border 14–26% by level vs nav-content literal 20% | PGS |
| Highlight | `glassHighlightTop 0x2B ≈ 17%` (:43) | — | soft 12% / med 18% / elev 24% (:76–86) | PGS only | 1 | Near-match, independent derivation | PGS |
| De-facto 4th system | — | — | — | Raw alpha soup: `withValues(alpha:)` ∈ {0.06,0.12,0.15,0.25,0.3,0.5,0.6,0.75}; `withAlpha()` ∈ 21 distinct ints {20…240} across live tree | 1 | Every opacity level is bespoke | — |

### MOTION / SPRINGS

| SEMANTIC_INTENT | CORE (`core/motion/pandly_motion.dart`) | DESIGN_SYSTEM | GLASS | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|
| Springs | 4 springs m/k/ζ: pillTravel 1.0/320/.81, dockMorph 1.25/260/.92, pressFeedback 1.0/500/1.00, jelly 1.0/260/.76 (:17–42) — V2 ✅ | *(none)* | *(none)* | `jellySpring` ×6 LIVE files (glass_icon_button:53, profile_status_header:254, circles:291, deck:172, posts:394, lens:201); `appleSpringOverShoot` live ×1 (lens:120) | 1 | Healthy single source — best-behaved token family | core (uncontested) |
| Durations | 8 tokens 95–340ms (:6–13) | — | — | Live dock **duplicates token values as raw literals**: `Duration(milliseconds: 340)` ×2 == `dockMorph` (`pandly_adaptive_dock.dart:159,168`); 220ms switcher (:178); PGS 140ms ≈ pressUp 145 (`premium_glass_surface.dart:149`); `home_screen.dart:341` 300ms easeOutBack matches nothing | 1 | Values match today; nothing enforces tomorrow | core + adoption fix |
| Curves | 4 curves (:48–51) | — | — | 1 live consumer (lens:120); dock/search hand-roll Cubic(0.22,1.0,0.36,1.0) literally twice (`pandly_adaptive_dock.dart:160,169`) — which equals `expressive` | 1 | `expressive` token exists; dock rewrote it inline | core |

### STROKES

| SEMANTIC_INTENT | CORE | DESIGN_SYSTEM | GLASS | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|
| Stroke widths | *(no stroke token class)* | *(none)* | OpticalBorder params (saturation/intensity, not px) | Live distinct widths: **0.8** (`premium_glass_surface.dart:109`), **0.9** ×3, **1.0** ×8 (nav:48, feed tabs:96–97, overlay:39,271,328,383…), **1.2** ×2, **1.5** bloom halo (`glass_icon_button.dart:126`); dead tree adds 1 (bento) and 2 (`profile_screen.dart:29`) → 6–7 weights codebase | 1 | Hairline weight varies per widget with no rule | None — create token class |

### OPACITY LEVELS (non-glass)

| SEMANTIC_INTENT | CORE | DESIGN_SYSTEM | GLASS | CALL_SITES | SCREEN_COUNT | VISIBLE_DIFFERENCE | CANONICAL_CANDIDATE |
|---|---|---|---|---|---|---|---|
| Text opacity ladder | 95/65/46/30% (:30–33) | *(solid colors instead)* | — | 8 live refs (secondary ×7, tertiary ×1); primary/disabled: 0 direct | 1 | Two competing philosophies (opacity vs solid) both visible on Home | core ladder |
| Decorative alpha ladder | *(none)* | *(none)* | — | ~29 distinct levels (21 int alphas + 8 fractional) | 1 | Untokenized noise | None |

**Table verdict:** Of 10 token categories, exactly **one (springs)** has a single uncontested live source. Colors/radii/spacing/typography each have 2–4 competing definitions; shadows/strokes/opacity have **no token system at all** and survive purely as inline literals.

---

# SECTION 2 — SEVERITY RULING FOR UX-SYS-001

Baseline classification: **P2-SYSTEMIC** (per audit charter). Escalation criteria evaluated against ACTIVE_REACHABLE evidence only:

### 2.1 Critical screen inconsistency — ON ACTIVE SURFACE?
**Verdict: PARTIAL YES (geometry/spacing), NO (palette).**
- Palette duplication: **NOT user-visible.** Every pixel of HomeScreen color comes from the core palette + literals; the DS palette renders nowhere (W1/W10; DS importers = 10 dead files, verified §1.1).
- Radius: **VISIBLE.** Three different "standard" corners visible simultaneously on Home (search bar 20 (`home_screen.dart:345`), circle cards 18 (`popular_circles_section.dart:324,329`), post grid 16 (`popular_posts_section.dart:203`), default glass 17 (`premium_glass_surface.dart:17`)). Side-by-side in the first viewport: profile header (34px buttons, 18-halo) → hero → deck (squircle) → posts (16/20).
- Spacing: **VISIBLE.** 21-value ad-hoc ladder governs the scroll rhythm (§1 SPACING).

### 2.2 Broken hierarchy?
**Verdict: PARTIAL YES.** The mounted theme defines exactly one text style (`core/theme/pandly_theme.dart:19–21`); the 15-style DS TextTheme is dead. Result: 26 distinct raw font sizes in the live tree (§3.5) with no enforced ramp — hierarchy exists visually but is maintained by hand, and sub-10px functional text survives (§3.5).

### 2.3 Trust/confusion impact?
**Verdict: LOW–MODERATE.** Users never see two contradictory products (the classic symptom of this finding) because the second system is unreachable. What they do see — inconsistent corner geometry, drifting gutter rhythm, three reds on one screen — reads as sloppiness, not deception. Trust-critical failures live in other findings (UX-003/UX-004), not here.

### 2.4 Major accessibility inconsistency?
**Verdict: ADJACENT, not caused by UX-SYS-001.** Sub-10px functional text (8/8.5/9.5 — §3.5) and zero textScaler support on fixed heights (§5.3) are real on the active surface, but they would persist even under a single token system; they are catalogued separately (DS-009, DS-016). No a11y metric flips on palette consolidation alone.

### 2.5 Core navigation inconsistency?
**Verdict: NO (for this finding).** Navigation is broken functionally (UX-002), and one visual nav bug exists (chats tab outline-for-both-states, `home_screen.dart:65–66`, V27 ✅) — but that bug is not produced by token duplication. Dock visuals themselves consistently consume core colors + Glass radii.

### 2.6 Brand fragmentation across major surfaces?
**Verdict: NOT MANIFESTABLE TODAY — PURE DRIFT RISK.** There is exactly ONE reachable surface; fragmentation requires ≥2. However, the fragmentation load is pre-armed and quantified: the moment UX-002 wires Chat/Explore/Profile (which import DS colors + DS typography + DS theme), users would see TWO palettes, TWO text-color models, and a 20-vs-17 radius flip between Home and every other tab. Additionally the live tree is already fragmenting internally against the DS spec (17/18 corners, 11 red literals, unmounted TextTheme), so "adopt DS" is no longer a rename — it is a 20-file migration with value decisions.

### FINAL RULING: **STAYS P2-SYSTEMIC**

Justification (call-site/screen-count based, not theoretical):
- User-visible harm on the single active screen is real but bounded: corner-geometry mix (16/17/18/20/22/27), spacing-rhythm noise, 3 simultaneous brand reds, unmounted text theme. None blocks ship; all erode craft.
- The scariest half of the finding (DS-vs-core palette war) is **latent by construction**: 10 DS-importing files × 0 reachable routes. A P1 rating requires user impact; dead code has none.
- Effort asymmetry confirms P2: consolidation touches ~20 live files (W1 rescoping) and must precede theming/dynamic-type work — systemic debt, not a launch blocker.

**ESCALATION-WATCH CONDITIONS (any one ⇒ re-rule P1):**
1. UX-002 lands (body-switch on `selectedIndex`, AppShell deleted) wiring Chat/Explore/Profile WITHOUT prior token migration — two palettes become user-visible across 4 surfaces.
2. Any new screen imports `design_system/theme/pandly_theme.dart` while `main.dart:43` still mounts core — theme divergence goes live.
3. A second surface ships with `PremiumGlassSurface` default radius (17) next to DS-spec 20 surfaces — geometry conflict doubles.
4. Core palette edits begin (e.g., changing `graphiteMist`) under the belief DS is authoritative — consumers won't update (they reference core or literals), proving the drift is unmanageable.

---

# SECTION 3 — TOKEN INVENTORY BY CATEGORY

Legend: **PROD** = in production use on HomeScreen (ACTIVE_REACHABLE); **TOK** = covered by a token; **HARD** = hardcoded literal.

## 3.1 Brand Reds — known "~9 variants", actual enumeration

**Hardcoded red-family literals reachable on Home (11 distinct hexes):**

| # | Hex | Where on Home |
|---|-----|---------------|
| 1 | `#FF453A` | Pull-pill border/glow/icon (`home_screen.dart:286,292,302`); chips `_accent` (`feed_category_chips.dart:26`); deck gradient+accent (`pandly_surprise_cards_deck.dart:92,94`); avatar bloom (`profile_status_header.dart:306,335`); hero `_red` (`space_rive_hero.dart:56`); icon-button red (`glass_icon_button.dart:235`, shadow `0x77FF453A`:237) |
| 2 | `#D70015` | Deck gradient partner (`pandly_surprise_cards_deck.dart:92`) |
| 3 | `#FF3B30` | Send-button gradient stop (`voice_send_button.dart:57`) — equals token `luminousRed`, duplicated as literal |
| 4 | `#FF2D20` | Recording glow `0x99FF2D20` (`voice_recording_content.dart:58`); send gradient (`voice_send_button.dart:58`); placeholder tint `0x33FF2D20` (`asset_image_safe.dart:74`) — equals token `intenseRed` |
| 5 | `#FF5B37` | Photonic bloom border+glow (`glass_icon_button.dart:123,131`) |
| 6 | `#FF8843` | Outer bloom layer (`glass_icon_button.dart:136`) |
| 7 | `#FF7A59` | Press-state fill (`glass_icon_button.dart:173`) |
| 8 | `#FFE0D6` | Bloom inner pale peach (`glass_icon_button.dart:197`) |
| 9 | `#801008` | Dark maroon gradient stop (`voice_send_button.dart:59`; orphaned copy at `pandly_bottom_navigation.dart:166`) |
| 10 | `#FF2D55` | LIVE badge + glow (`popular_posts_section.dart:663,761`) |
| 11 | `#CCFF2D20` | Lens prismatic red (`active_destination_lens.dart:404`) |

**Token aliases live on Home:** `intenseRed` (circle accents ×6, `popular_circles_section.dart:174–202`; recording icon, `voice_recording_content.dart:55`), `redPandaEmber` (composer cursor, `dock_text_field.dart:31`). Zero live refs: `emberGlow`, `burntRed`, `softFurOrange`, `activeOrangeRed` (orphan-only), `luminousRed` (theme-declaration-only).

**Score:** PROD reds = 11 HARD + 2 TOK (themselves duplicated by 2 of the literals) ⇒ **~13 effective red values, 1 screen.** The de-facto brand red `#FF453A` (9 sites) has no token at all.

## 3.2 Grays / Surfaces

Tokenized (PROD): `oledBase` (scaffold, `home_screen.dart:150`), `slateGlass` ×6 refs, `softGraphite` ×1 (`asset_image_safe.dart:73`), text ladder `textSecondary` ×7 / `textTertiary` ×1, `coolSilver` ×1, `snowWhite` ×~5 (search bar block).
Hardcoded gray/white/black surfaces (PROD samples, cap 8): `navigation_dock_content.dart:46` `0x1AFFFFFF` fill; `:48` `0x33FFFFFF` border; `glass_icon_button.dart:181` `0x40000000`; `:244` `0x77FFFFFF`; `pandly_feed_tabs.dart:39` `0x1FFFFFFF`; `attachment_control_center_overlay.dart:271,328,383` `0x1AFFFFFF` ×3; `home_screen.dart:330` `Colors.black.withValues(alpha:0.5)` scrim; `popular_posts_section.dart:240,245` white 0.06/0.12.
Raw `Colors.white` ×34, `Colors.black` ×6, `transparent` ×10 in live tree. **PROD ≈ 15 tokenized surface refs vs ~60 hardcoded neutral ops.**

## 3.3 Radii — 17/20/18 Conflict Resolution Table

| Context (all LIVE) | Value | Source of truth it follows | File:Line |
|---|---|---|---|
| `PremiumGlassSurface` default (any caller omitting borderRadius) | **17.0** | core-era `PandlyRadii.standard` (dead class kept alive by this default) | `premium_glass_surface.dart:17` |
| Search bar glass | 20.0 | DS `standard` | `home_screen.dart:345` |
| Circle card glass + clipper | 18.0 | nothing — invention | `popular_circles_section.dart:324,329` |
| Top-comments card | 18 | nothing | `top_comments_card.dart:37` |
| Post image tiles / room cards | 16.0 | DS `compact` (hardcoded) | `popular_posts_section.dart:203,242,406` |
| Post single images | 22 | nothing (between large 24 and standard 20) | `post_single_images.dart:32,119` |
| Dock shell | 27 / 31 multiline | Glass `dock`=27 ✓; 31 invented | `pandly_adaptive_dock.dart:125–129` |
| Attachment overlay lens | 38 | nothing | `attachment_control_center_overlay.dart:343,463` |
| Underline/pill micro | 2 / 8 / 10 / 13 | nothing | `pandly_feed_tabs.dart:150`, `emoji_picker_sheet.dart:38`, `popular_circles_section.dart:175`, `post_footer.dart:270` |
| Orphans (invisible) | 30 / 33 / 16 / 18 | — | `pandly_bottom_navigation.dart:51,157`, `quick_action_card.dart:89`, `home_top_toolbar.dart:20` |

**Resolution:** 17 survives ONLY as the PGS default parameter; 20 is the documented standard honored by 2 live call-sites; 18 is a live renegade with 3 sites. `core/PandlyRadii` has 0 importers (dead). Distinct live corner values: **{2, 8, 10, 13, 16, 17, 18, 20, 22, 27, 31, 38}** = 12.

## 3.4 Spacing — tokenized 8-ish vs reality

Tokens defined: 11 (`pandly_spacing.dart`). Referenced live: **6 uses / 3 distinct tokens / 1 file** (§1). Live distinct numeric spacing values: **21** (histogram §1). Token-matching-but-hardcoded tops: `8`×24 (=`sm`/headerToHeroGap), `4`×16 (=`xs`), `12`×7 (=`md`/pageHorizontalPadding), `10`×21 (=`heroToQuickActionsGap`), `14`×8 (=`sectionGap`), `16`×2, `20`×2, `24`×1. Off-scale in heavy use: 3, 5, 6, 7, 22, 28. Samples: `popular_posts_section.dart:264` h10 vs token 10; `home_screen.dart:237` raw 14 beside `sectionGap` uses at :225,229,233; `home_screen.dart:252` raw 28 post-gap; `post_card.dart:40,42` raw 12/14.

## 3.5 Font Sizes — 26 distinct live values; scale violations

Live distribution (57 overrides): 8×1, **8.5×1, 9.5×2**, 10×6, 10.5×3, 11×1(+11.5×2), 12×9(+12.0 dup), 12.5×4, 13×3, 13.5×1, 14×4, 14.5×1, 15×3, 15.5×1, 16×2, 17×1, 18×1, 20×1, 21×1, 22×1, 28×3, 30×1, 44(dead ctx)+… ⇒ **26 distinct values.**
Scale violations (functional text <10px): fontSize **8** — overlay counter labels (`attachment_control_center_overlay.dart:897,905`); **8.5** — circle member chip (`popular_circles_section.dart:203`); **9.5** — circle meta (`:415`), overlay label (`:1267`). Arbitrary sub-pixel ladder (12.5, 13.5, 14.5, 15.5, 17.5-in-core, 10.5, 11.5) defeats any 4pt-style ramp. DS's clean 15-step ramp (48→11) is dead code. Core named styles cover 11 sizes; widgets ignore them 57 times.

## 3.6 Shadows — 27 live definitions → 7 distinct visual outcomes

| Outcome | Instances (file:line) |
|---|---|
| ① Canonical glass elevation: black, blur 18, offset(0,8), strength 25/40/65% | `premium_glass_surface.dart:155–160` (every Home glass card) |
| ② Tight black ambient | `glass_icon_button.dart:181` (blur 8), `popular_circles_section.dart:585` (blur 4), `pandly_surprise_cards_deck.dart:279` (blur 6), `active_destination_lens.dart:368–370` (animated blur 12·f) |
| ③ Red glow — static | `popular_circles_section.dart:191–193` (blur 4) |
| ④ Red glow — animated pulse/bloom | `popular_posts_section.dart:639,761`, `profile_status_header.dart:305`, `home_screen.dart:291`, `glass_icon_button.dart:130–137` (dual-layer FF5B37/FF8843), `voice_recording_content.dart:57`, `pandly_surprise_cards_deck.dart:272–275` |
| ⑤ LIVE-badge pink-red glow | `popular_posts_section.dart:662–664` (#FF2D55) |
| ⑥ White specular/lift | `active_destination_lens.dart:373–375` (white@35 blur 14·f), `glass_icon_button.dart:243–245` (white@77 blur 1) |
| ⑦ Status/accent-tinted | `profile_status_header.dart:148–150` (#00E676 green dot glow), `popular_circles_section.dart:405,504` (per-circle accent), `attachment_control_center_overlay.dart:790,941` (accent blur 8) |
| (orphan copies) | `pandly_bottom_navigation.dart:81,141,146` — invisible |

**PROD shadows: 27 definitions, 0 tokenized, dedupe ⇒ 7 outcomes** (Pixel Craft's "27→5" claim refines to 7 when animated/orphan splits are separated).

## 3.7 Glass Opacities — 3 competing systems (+1 de facto)

| System | Fill | Border | Highlight | Live consumers |
|---|---|---|---|---|
| A. `PandlyColors.glass*` (core) | 5.5% | 18% / 7% | 17% | **0 anywhere** (grep: 0 external refs) |
| B. `RoluGlassAppearanceTokens` | neutral 10.2% / elevated 14.1% | (same consts) | — | Only `rolu_glass_styles.dart`; only live chain = 1×1 offscreen warmup lens (`shader_warmup_service.dart:37–41`) — renders nothing users see |
| C. `PremiumGlassSurface` levels | 3.5 / 5.5 / 8.5% | 14 / 20 / 26% | 12 / 18 / 24% | **All HomeScreen glass** (5 live call-site files: home_screen, posts, circles, voice_send, adaptive dock) |
| D. Inline literals | `0x1AFFFFFF` nav fill, 0.06/0.12 whites in posts, `withAlpha(30)` search close | `0x33FFFFFF` nav border, `0x1FFFFFFF` tabs | — | Scattered ×~20 |

Systems A and C nearly coincide numerically (5.5% fill; 17↔18% highlight; 18↔20% border) — independent derivations that will silently drift. System B's `adaptiveDock` style hardcodes `Color(0xCC252A32)` inside its own preset (`rolu_glass_styles.dart:60`), bypassing its own tint tokens.

## 3.8 Stroke Widths

Live attested: **0.8** (`premium_glass_surface.dart:109`), **0.9** ×3, **1.0** ×8 (`navigation_dock_content.dart:48`, `pandly_feed_tabs.dart:96–97`, overlay ×3, …), **1.2** ×2, **1.5** (`glass_icon_button.dart:126` bloom halo). Dead tree: 1 (bento), 2 (`profile_screen.dart:29`). ⇒ **5 live weights, 6–7 codebase-wide, zero tokenization.** The claimed "7 weights" resolves to 5 live + 2 dead-context.

## 3.9 Icon Sets

Single source: **Material Symbols**, 47 distinct `Icons.*` glyphs codebase-wide. No Fluent/Tabler/custom vector set anywhere (pubspec has no icon-font dep besides launcher_icons). Style mixing INSIDE components: dock destinations pair `_rounded` actives with `_outlined` inactives (home, circles, person) but chats uses `chat_bubble_outline_rounded` for BOTH states (`home_screen.dart:65–66`, V27 ✅) and create uses `add_rounded` for both. Icon size overrides: 11 distinct {13,14,16,18,19,20,22,24,28,32,34}; default 24 dominates. Sticker/decorative art lives outside the icon system (Lottie/Rive/assets).

---

# SECTION 4 — TYPOGRAPHY & FONT LOADING

## 4.1 Six families × roles × load strategy

| Family (declared) | Role (share intent) | Declared in | Bundled in pubspec? | Actual rendering path |
|---|---|---|---|---|
| ABCDiatype (core) / Diatype (DS) | Primary UI, 85% | `core/.../pandly_typography.dart:16` / DS `:17` | **NO** (pubspec fonts: only 3 sticker faces, lines 65–76) | `GoogleFonts.inter()` substitute whenever `allowRuntimeFetching` (default true) → **users see Inter** |
| ABCArizona (core) / Arizona (DS) | Editorial/lore, 12% | core `:25` / DS `:139` | NO | `GoogleFonts.newsreader()` → **Newsreader** |
| AzeretMono | Badges/counters/instrument, 3% | core `:38` / DS `:193` | NO | `GoogleFonts.azeretMono()` runtime |
| CherryBombOne | Stickers + hero wordmark | `space_rive_hero.dart:63`, sticker presets :11,41,66,91 | YES (`pubspec.yaml:66–68`, TTF) | Instant, offline-safe |
| DynaPuff | Stickers (cyberBlue, mint) | presets :115,158 | YES (`:70–72`) | Instant |
| LilitaOne | Stickers (lilac) | presets :137 | YES (`:74–76`) | Instant |

So: the **entire UI text stack is network-fetched**; only the decorative faces are local.

## 4.2 Runtime cost on cold start

- First frame of HomeScreen builds `PandlyTypography.diatypeBase` (via theme `bodyMedium` + direct calls) → `GoogleFonts.inter(...)` issues an async HTTP fetch to fonts.gstatic.com on every cold start until the local cache populates → measurable FOUT on first launch; on the offline/first-run case (Go-class devices, adversarial §5.2), text falls back to the platform default face indefinitely.
- No `FontLoader`/precache strategy exists (grep: 0 hits); the only font-adjacent warmup is GPU shader warmup (`shader_warmup_service.dart`).
- The `allowRuntimeFetching` guards (9 sites) are **inert**: nothing in the app ever sets it false, so the "defensive" branch never runs.
- Mitigation already specified elsewhere: bundle Inter/Newsreader/AzeretMono (~+1–2MB against Wave H's −40MB emoji slimming — net favorable).

## 4.3 Mismatch risks

- **ABCDiatype vs Diatype (W10/V10 ✅):** today harmless-by-accident — neither name resolves (nothing bundled), so both branches collapse into the Google substitution. Risk materializes the moment fonts are bundled: if assets ship as family `'Diatype'` while core (the LIVE typography, 9 reachable importer files) still requests `'ABCDiatype'`, every core-styled text silently loses its family and falls back — a whole-app regression triggered by an apparently-correct bundling task. Unification must precede bundling.
- Dual text-color models ride the same split (opacity-white core vs snowWhite DS) — §1 TYPOGRAPHY rows.
- Emoji/unicode fallback chain exists only in core `userName` (:50–56); other styles inherit platform defaults — inconsistent glyph rendering between alias row and body text.

---

# SECTION 5 — RESPONSIVE BEHAVIOR

## 5.1 MediaQuery / breakpoint inventory (live)

17 MediaQuery touchpoints, all narrow-slice (good practice): `pandly_adaptive_dock.dart:137–139` (padding/viewInsets/size slices), `home_screen.dart:88` (DPR warmup), `:147` (top padding), `attachment_control_center_overlay.dart:88`, `active_destination_lens.dart:303` (disableAnimations ✓), `asset_image_safe.dart:54`, `emoji_picker_sheet.dart:17` (half-height sheet), sticker text scaler (`pandly_sticker_text.dart:41` — the ONLY textScaler read in the app), sticker DPR (:484).
Breakpoints that exist: content `maxWidth 460` (`home_screen.dart:202`), dock `minWidth 320 / maxWidth 420` (`pandly_adaptive_dock.dart:155–156`), overlay lens caps, dead-tree 440/410/300. There is **no breakpoint system** — three magic numbers.

## 5.2 Fixed-width assumption — dock overflow

`Positioned(left:16, right:16)` + inner `ConstrainedBox(minWidth: 320)` (`pandly_adaptive_dock.dart:148–157`): available width = screen − 32 ⇒ **RenderFlex overflow on any viewport < 352 logical px** (V19 ✅). Affected classes: small Android (320dp legacy widths), split-screen halves, landscape phone-pair windows. Failure mode: striped overflow bar on the app's most persistent component.

## 5.3 Large-text-scale behavior

- Zero `textScaler`/`TextScaler` handling in live tree outside the sticker system (grep: only `pandly_sticker_text.dart:41`). All dock/post text ignores OS font scaling EXCEPT stickers — inconsistent scaling is itself a visible defect.
- Fixed heights that clip at ≥~1.5× scale: dock shell 64/68/100 (`pandly_adaptive_dock.dart:115–123`); attachment tiles `height:145` with inner `58`/`36`/`32` boxes (`attachment_control_center_overlay.dart:347,355,783,933,1054`); circle cards fixed `SizedBox(width:220, height:115)` (`popular_circles_section.dart:319–320`); reaction pills fixed h (clipping `mode_comment` labels).
- Composer multiline grows (100) but its TextField maxLines constraints still bound growth — long text + huge font = internal scroll at tiny viewport.

## 5.4 Orientation handling

**None.** Greps for `OrientationBuilder|orientation|SystemChrome` return **0 hits in lib/**. Consequences: emoji sheet half-screen math (`emoji_picker_sheet.dart:17`) and 145px overlay tiles assume portrait proportions; landscape is unexamined territory (matches adversarial §4 gap). No orientation lock is declared either — the app will simply render untested layouts.

---

# SECTION 6 — SEMANTICS / ICON LABELS

## 6.1 Semantics() inventory — verified

**Exactly 19 `Semantics(` calls across 8 files** (adversarial W4 ✅, recounted):

| File | Count | Covers |
|---|---|---|
| `attachment_control_center_overlay.dart` | 6 | Utility deck items |
| `pandly_sticker_text.dart` | 3 | Sticker text |
| `pandly_feed_sticker.dart` | 3 | Sticker frames |
| `navigation_dock_content.dart` | 2 | Nav icons + '+' (label+button flags, :33,:62) |
| `voice_send_button.dart` | 2 | Send/hold-talk |
| `adaptive_superellipse_dock.dart` | 1 | DEAD widget |
| `attachment_button.dart` | 1 | Attach |
| `popular_posts_section.dart` | 1 | Live-room card (:408, Spanish label) |

Supporting: `semanticsLabel:` param ×3; `Tooltip(` constructor ×1 (but `tooltip:` params on GlassIconButton :258–260 and nav IconButtons provide short labels); `ExcludeSemantics`/`MergeSemantics`: 0.

## 6.2 % of interactive elements labeled on HomeScreen

Default-composition interactive controls (idle Home): 4 nav icons + active lens + '+' + composer entry + avatar tap + 3 glass header buttons + GIF badge + 3 surprise cards + 4 feed tabs + 5 category chips + ~5 circle cards + join pills + per-post footer (react/comment/share cluster) + search-overlay close ≈ **28–30 controls**. Carrying labels/tooltips: 4 nav + '+' + attach + send + 3 header buttons ≈ **11 → ~37%**; strictly on FIRST PAINT (pre-composer): **8 of ~28 ≈ 29%**. Feed-body interactions (reaction pill `reaction_pill.dart:78`, comment `post_footer.dart:374,387`, add-reaction :353, post header/menu dead taps `post_card.dart:37–46`, chips `feed_category_chips.dart:75`, tabs `pandly_feed_tabs.dart:167`, circle join `:479`, GIF badge `profile_status_header.dart:269`, search close `home_screen.dart:372`, recording cancel `voice_recording_content.dart`) are **0% labeled**.

## 6.3 Gap list (Tooltip/Semantics additions needed)

1. ActiveDestinationLens selected-tab (no semantics at all — `active_destination_lens.dart`)
2. ReactionPill (emoji-only content — invisible to TalkBack)
3. Post footer comment/share buttons (`post_footer.dart:353,374,387`)
4. Post header author/menu taps (also functionally dead, `post_card.dart:37–38`)
5. Feed tabs + category chips (state not exposed: no `selected:` flag)
6. Circle card + join button (`popular_circles_section.dart:309,479`)
7. Surprise-card trio (labels exist visually only; callbacks null — `pandly_surprise_cards_deck.dart:39–112`)
8. GIF badge button (`_GifPhotonicBadgeButton`)
9. Avatar tap target (`profile_status_header.dart:50`)
10. Search overlay close (`home_screen.dart:372`)
11. Voice-recording drag-cancel (`voice_recording_content.dart`)
12. Banner carousel cards (no semantics; auto-advance already sentenced by Wave H)
Pattern to copy already exists in-repo: dock `Semantics(button:, label:)` + tooltip (`navigation_dock_content.dart:33–57`) — mirrors UX-012 template guidance.

---

# SECTION 7 — FINDINGS REGISTER

Severity vocabulary: **P0-SHIP_BLOCKER / P1-MAJOR / P2-SYSTEMIC / P3-POLISH**. Cross-refs use the adversarial canonical registry (UX-###).

| ID | Finding | Severity | Evidence anchors |
|----|---------|----------|------------------|
| **DS-001** | **UX-SYS-001 final ruling: multiple visual sources of truth — STAYS P2-SYSTEMIC.** 10 token categories: 1 single-sourced (springs), 4 contested multi-source, 5 nonexistent-as-tokens. Palette war is latent (DS = 0 live consumers); geometry/spacing/type fragmentation IS visible on Home. Escalation-watch conditions §2. | **P2-SYSTEMIC** | §1 table; §2.1–2.6; W1/W10 |
| DS-002 | Design_system token suite (colors/typography/theme/bento/dock) is a complete, unreferenced parallel universe — 10 importer files all dead. Any resurrection without migration instantly escalates DS-001. | P2-SYSTEMIC (drift risk) | §1 reachability map; `app_shell.dart` 0 importers |
| DS-003 | `PremiumGlassSurface.borderRadius` defaults to **17.0** — the dead core standard — producing 17px corners beside explicit 20/18/16 on the same screen. Highest-leverage single-line fix in the token space (still audit-only here). | P2-SYSTEMIC | `premium_glass_surface.dart:17`; §3.3 table |
| DS-004 | Two ThemeData classes; the mounted one (`main.dart:43` → core) declares ONE style (bodyMedium). Full DS TextTheme dead. `Theme.of(context).textTheme` consumers receive stock Flutter. | P2-SYSTEMIC | `core/theme/pandly_theme.dart:19–21`; `design_system/theme/pandly_theme.dart:26` |
| DS-005 | Brand-red proliferation on ONE screen: 11 hardcoded red-family hexes + 2 token aliases (themselves duplicated by literals). De-facto brand red #FF453A (9 sites) exists in no token system. | P2-SYSTEMIC | §3.1 table |
| DS-006 | Glass opacity: 3 competing systems + inline fourth. System A has 0 consumers; System B renders only an invisible warmup lens; System C is the de facto canon with near-miss values vs A (guaranteed drift). | P2-SYSTEMIC | §3.7 |
| DS-007 | Shadow system: 27 live inline BoxShadows, 0 tokens; dedupes to 7 visual outcomes (glass-canonical, tight-ambient, static red, pulsing red/bloom, LIVE pink, white specular, status/accent tint). Elevation language undefined. | P3-POLISH | §3.6 |
| DS-008 | Spacing: 11 tokens defined, 6 references (1 file), 21-value ad-hoc ladder in production; token-valued numbers rewritten raw 60+ times. Rhythm inconsistency is user-visible in scroll cadence. | P2-SYSTEMIC | §3.4; V12 |
| DS-009 | Type scale: 26 distinct live sizes; arbitrary half-step ladder; functional text at 8/8.5/9.5px on active surface (overlay counters, circle chips). Accessibility-adjacent readability floor violated. | P1-MAJOR | §3.5 citations; escalate if counters are task-critical |
| DS-010 | Stroke widths {0.8, 0.9, 1.0, 1.2, 1.5} live with no canon or token class. | P3-POLISH | §3.8 |
| DS-011 | Opacity ladder untokenized: ~29 distinct levels (21 int alphas + 8 fractionals) beyond the 4 core text tokens. | P3-POLISH | §1 OPACITY; §3.7-D |
| DS-012 | Icon-set mixing: rounded/outlined suffixes interleaved per destination; chats tab uses one outline glyph for both states (V27). Cosmetic but on the primary nav. | P3-POLISH | `home_screen.dart:47–73` |
| DS-013 | Motion tokens healthy (single spring source, 6 live adopters) but live dock re-derives `dockMorph`/`expressive` as inline literals (340ms ×2, Cubic 0.22/1/0.36/1 ×2). Cheap alignment, low risk. | P3-POLISH | `pandly_adaptive_dock.dart:159–169`; `pandly_motion.dart:10,48` |
| DS-014 | Font loading: entire UI text stack is network-fetched (Inter/Newsreader/AzeretMono) with inert runtime-fetch guards and no preload → cold-start FOUT; offline first-run = platform fallback. Latent ABCDiatype/Diatype naming trap fires at bundling time. Bundle-the-three + unify family names. | P1-MAJOR | §4; pubspec.yaml:65–76 |
| DS-015 | Dock `minWidth:320` inside 16px insets ⇒ guaranteed RenderFlex overflow <352px viewports on the app's permanent component. | P1-MAJOR | `pandly_adaptive_dock.dart:148–157` |
| DS-016 | Large-text support absent outside stickers: zero textScaler reads on live surfaces; fixed-height shells (dock 64/68/100, overlay tiles 145/58/36/32, circles 220×115) clip at ≥1.5× scale. | P1-MAJOR | §5.3 citations |
| DS-017 | Screen-reader coverage: 19 Semantics calls / 8 files (W4 ✅); ~29% of first-paint Home controls labeled; feed-body interactions 0%. Template exists in-repo (dock pattern). Tracked macro: UX-012. | P1-MAJOR | §6 |
| DS-018 | Responsive posture: no breakpoint system (3 magic widths), no orientation handling anywhere (0 grep hits), landscape unexamined. Compounds DS-015/016. | P2-SYSTEMIC | §5 |

**Sequencing note (informational, no action taken):** DS-003, DS-008, DS-013 are the cheap structural corrections; DS-014/015/016/017 are the active-surface user-impact items; DS-002/004/006 are the migration-blocker set that must resolve before UX-002 makes the dead tree reachable — otherwise DS-001 auto-escalates per §2 watch condition 1.

---

*End of Design System Audit — evidence over assertion; every claim above carries a file:line path re-derived on 2026-08-25.*
