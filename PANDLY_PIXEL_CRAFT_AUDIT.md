# PANDLY — Pixel Craft Audit (WAVE F · ΩUX)

**Inspector:** Pixel Craft Inspector — channel Jony Ive / Bill Atkinson
**Scope:** `lib/` — 87 Dart files, ~15.3K LOC. Every claim carries `file:line`, current value, recommended value, severity.

**Severity scale**
- **S1** — pixel-bug visible to users (wrong pixels ship)
- **S2** — noticeable on inspection / repeated exposure
- **S3** — polish (a craftsman would fix it)

---

## 0. Executive Summary

The app has **excellent bones and no discipline**. There is a genuinely beautiful superellipse geometry engine (`pandly_geometry.dart`), a proportional sticker-stroke system, coherent glass stacking, and thoughtful optical-hang on section titles. But beside every disciplined system lives an undisciplined twin: **two conflicting `PandlyColors` classes, two conflicting `PandlyTypography` classes, two conflicting radius token sets**, 27 distinct ad-hoc shadow definitions, 7 hairline border weights, 9 different "brand" reds, and three competing number formatters. The product reads as two design teams shipping into one codebase without a shared ruler.

**Counts that matter:** 27 shadow definitions · 7 border weights (0.6→2.0) · 9 reds · 3 radius token systems (one value conflicts) · 19 font sizes incl. half-points · 3 counter formatters · 4 avatar-ring treatments.

---

## 1. OPTICAL ALIGNMENT

### 1.1 · Gender symbol in mixed-size rows — two different specs for one element · **S2**

| Site | Alias size | Symbol size | Alignment |
|---|---|---|---|
| `lib/features/home/presentation/widgets/post/post_header.dart:81-96` | 15.5 w600 | **12.5** w700, `height: 1.0` | Row center |
| `lib/features/home/presentation/widgets/profile_status_header.dart:107-130` | 17.5 w600 | **12.0** bold, `height: 1.0` | Row center |

- Current: symbol is *mathematically* centered in the line box (`crossAxisAlignment: center` default). Because ♂/♀ carry most of their ink in the upper hemisphere, a center-boxed glyph reads as riding **low** against the alias cap line. `height: 1.0` on the symbol vs the alias's inherited default strut (~1.4) guarantees the two baselines never agree.
- Recommended: align baselines, not boxes — wrap the pair in `Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic)` and drop `height: 1.0`; nudge symbol up with a single shared `Transform.translate(offset: Offset(0, -0.5))` token if optical lift is wanted. Pick **one** symbol size (12.5) for both surfaces.

### 1.2 · Avatar rings — four treatments, zero consistency · **S2**

| Surface | Size | Ring | Source |
|---|---|---|---|
| Post header | 42dp | **none** (`ClipOval`) | `post/post_header.dart:41` |
| Home header | 42dp | white α23%, **w 1.2**, squircle r21 | `profile_status_header.dart:60-68` |
| Stacked members | 20dp | white α40%, **w 0.9**, squircle r6 | `popular_circles_section.dart:575-583` |
| Profile screen | 90dp | ember, **w 2.0**, circle | `profile_screen.dart:29` |

- Current: same semantic object ("user avatar") wears 0, 0.9, 1.2, and 2.0px rings; two geometries (circle + squircle) at identical 42dp.
- Recommended: one rule — `ringWidth = clamp(size * 0.03, 1.0, 2.0)` → 42dp→1.25, 90dp→2.0; stacked avatars get the mandatory 1.0 hairline (at 0.9 they shimmer on 3× displays). One geometry: squircle everywhere (the circle `ClipOval` in the post header is the odd one out — see 2.6).

### 1.3 · Notification/status dot offsets — three dialects in two files · **S2**

- `shared/widgets/glass_icon_button.dart:227-231` — 9×9 dot at `top:-1, right:-1`
- `quick_action_card.dart:106-118` — 6×6 dot at `right:-2, bottom:-1`
- `quick_action_card.dart:119-131` — 5×5 dot at `right:-3, top:-2`

- Current: dot diameters {9, 6, 5}, offsets {-1,-1 / -2,-1 / -3,-2}. Within one component family (icon + status dot) the badge wanders.
- Recommended: dot = 20–25% of icon size (here: 6px on 24px icons, 8px on 34px buttons); offset = `-dot/2` on the trailing axes, always. Standardize to `Positioned(right: -dot/2, top: -dot/2)` for corner badges.

### 1.4 · Icon-in-pill centering — sound, with one dead value · **S3**

- `reaction_pill.dart:84-99` — 26dp pill, 1px border, H-padding 6 → 24dp content box; Row stretch-centers the 14px Lottie correctly. ✔
- `_CircularAddPill` (`post_footer.dart:330-358`) — 14px emoji + 11px badge at `right:1, bottom:1` inside 26dp circle: badge kisses the border stroke; at 1px border the badge overlaps the stroke by ~0.5px. Nudge to `right:2, bottom:2`.
- `feed_category_chips.dart:89-97` — declared `cornerRadius: 11` but chip height = 5+5+10 = **20dp** → `PandlySquircleBorder` clamps r to `min(w/2,h/2)` = 10 (`pandly_geometry.dart:61`). The declared 11 **never renders**. Set r=10 and delete the lie.

### 1.5 · Active-nav-button position formula diverges from real layout on wide screens · **S2**

- `pandly_bottom_navigation.dart:191-196`: `navWidth = screenWidth.clamp(360, 430) - 48`, but the bar itself is `ConstrainedBox(maxWidth: 410)` between `left:24/right:24` (`:34-39`).
- Current: on any screen wider than 458 logical px, bar width = 410 while formula assumes up to 382→ item centers drift progressively (index 4 off by ~15–20px). The protruding 66dp lens visibly detaches from its nav slot.
- Recommended: derive from layout truth — measure the bar with a `GlobalKey` (the pattern already proven in `pandly_feed_tabs.dart:68-90`) or compute `navWidth = min(screenWidth, 458) - 48`.

*(Counter-example done right: `active_destination_lens.dart:170-189` derives step from the actual 16dp dock insets + 6dp padding — internally exact. Keep that one.)*

---

## 2. CORNER GEOMETRY

### 2.1 · Three radius token systems, one direct contradiction · **S1**

| Token | `core/theme/pandly_radii.dart:6-14` | `design_system/geometry/pandly_geometry.dart:10-24` | `liquid_glass/rolu_glass_tokens.dart:33-43` |
|---|---|---|---|
| micro/tiny/small | 6/8/12 | 6/8/12 ✔ | — |
| **compact** | **15** | **16** ← conflict | 16 |
| **standard** | **17** | **20** ← conflict | 20 |
| large/elevated | 20/24 | 24/28 | 24/28 |
| hero | 32 | 40 | 40 |

- Current: `compact` is 15px in one system and 16px in another; `standard` is 17 vs 20. `home_screen.dart` imports **both** worlds (`core/theme/*` at :6-8, `design_system/geometry` at :9) — which radius wins depends on import choice, not intent.
- Recommended: delete `core/theme/pandly_radii.dart` entirely, re-export `PandlyRadius`. One canon: 6·8·12·16·20·24·28·32·40·48.

### 2.2 · Squircle exponent ladder is coherent — protect it · *(positive finding)*

- `pandly_geometry.dart:27-36`: exponents 3.5→4.8 mapped to role (organic→modal), cp-length derived from exponent (`:67-68`). This is real geometric continuity, not decoration. The only gap: **nothing enforces it** — 12 call sites still use raw `BorderRadius.circular` (see 2.5).

### 2.3 · Nested-corner rule (inner = outer − padding) — violated in the flagship cards · **S2**

- Surprise deck: outer `cornerRadius: 20` + `Padding(all: 5)` (`pandly_surprise_cards_deck.dart:221-233, 290`) → inner must be **15**; actual inner canvas uses **16** (`:347-350`). Pill: outer pill 64×18 (`:224-225`) vs inner 52×14 (`:350-351`) — height Δ4 ≠ padding 5. The Euler pill seam visibly thickens at the joint.
- Room bento badges: hero card r20 with badge inset 8 (`popular_posts_section.dart:492-501`) → concentric badge should be r12; actual r8 (`:631`). Row cards (r16, inset 8) accidentally satisfy the rule.
- Recommended: enforce `innerR = outerR - inset` as a debug assert in `PandlySquircleClipper`; fix deck to 15/63×13, hero badges to r12.

### 2.4 · Radius-vs-size proportionality (the "26px pill r13 vs 300px card r20" test) — fails at the extremes · **S2**

Current ratios (r ÷ min-dimension): stacked avatar 20dp→r6 (**0.30**), badges 24-30dp→r8 (**~0.30**), chips 20dp→r10 (0.50, clamped pill), room card 72dp→r16 (0.22), circles card 115dp→r18 (0.16), hero room 120dp→r20 (0.17), banners 122dp→r22 (0.18), dock 64dp→r27 (0.42), nav capsule 60dp→r30 (**pill**).
- Current: small elements run ~0.3, medium cards ~0.17, docks ~0.4. There is no monotonic law; a 24dp badge and a 20dp avatar have the same absolute radius as a 30dp tag yet feel unrelated to their 115dp parents.
- Recommended: adopt a stated curve, e.g. `r = 6 + size * 0.12` capped at pill → 20dp→8.4, 42dp→11, 72dp→14.6, 120dp→20.4 (matches today's card values almost exactly — only the small end needs the bump 6→8).

### 2.5 · Orphaned `BorderRadius.circular` inside squircle components · **S2**

Ink-well ripples and sheets that don't speak squircle:
- `app_shell.dart:206` — `InkWell(borderRadius: BorderRadius.circular(16))` wrapping a `PandlySquircleBorder(compact=16)` tool tile → circular splash leaks past the superellipse shoulders on press.
- `adaptive_superellipse_dock.dart:267` — `BorderRadius.circular(14)` ripple under r14 squircle nav tiles — same leak.
- `emoji_picker_sheet.dart:21` — sheet top corners `Radius.circular(30)` plain-circular: the **only** major modal in the app that isn't squircle; visibly foreign next to the dock (r27/31) and cards.
- Acceptable as-is (true pills/stadiums): `reaction_pill.dart:91`, `post_footer.dart:270`, `pandly_feed_tabs.dart:150`, `emoji_picker_sheet.dart:38`.
- Recommended: `InkWell(customBorder: PandlySquircleBorder(...))` (API already used correctly at `bento_card.dart:86-89`) and a `PandlySquircleBorder.vertical(top: 30)` for the sheet.

### 2.6 · Two avatar geometries at the same size · **S2**

- `post/post_header.dart:41` `ClipOval` (circle) vs `profile_status_header.dart:70-74` squircle r21 — both 42dp, both visible on the Home screen at the same time.
- Recommended: squircle r21 everywhere (matches the dock/button language; the circle is Material residue).

---

## 3. STROKE & BORDER DISCIPLINE

### 3.1 · Hairline weight inventory — seven weights where three suffice · **S2**

Full inventory: **0.6** (`popular_posts_section.dart:755`) · **0.8** ×6 (`premium_glass_surface.dart:109`, `popular_circles_section.dart:178,401,498`, `popular_posts_section.dart:246,635`, `profile_status_header.dart:300`) · **0.9** ×3 (`popular_posts_section.dart:634`, `popular_circles_section.dart:581`, attachment overlay `:1259`) · **1.0** ×12 (pills, dividers, dock) · **1.2** ×3 (emphasis: selected filter `popular_posts_section.dart:204`, deck border `pandly_surprise_cards_deck.dart:233`, avatar ring) · **1.5** (`glass_icon_button.dart:126` bloom halo) · **2.0** (`profile_screen.dart:29`) · plus animated 0.8→1.4 (`glass_icon_button.dart:176`).

- Current: 0.6 vs 0.8 vs 0.9 is an imperceptible-but-unmaintainable trichotomy; the animated border *width* in GlassIconButton causes sub-pixel crawl on the bloom.
- Recommended canon: **1.0** rest · **1.2** emphasized · **2.0** identity (avatar only). Kill 0.6/0.8/0.9 (all → 1.0; compensate with alpha, not width). Animate border *color*, never width (`glass_icon_button.dart:176` → fixed 1.0, lerp alpha 35→255).

### 3.2 · White stroke on sticker text — proportional system ✔, one rogue · **S2**

- System: `whiteBorderWidth = fontSize × 0.18` across pandlyRed/coralLuminous/warmIvory/carbonBlack/lilac (`pandly_sticker_presets.dart:21,51,77,101,144`) with keyline ×0.025, inner line ×0.012 — **consistent, scalable, correct**. Minor deviation: cyberBlue/mint use ×0.17/0.011 (`:123-125,165-167`) — normalize to 0.18/0.025/0.012.
- Rogue: `space_rive_hero.dart:71-84` hand-builds "PANDLY SPACE" with `strokeWidth: 12` at fontSize 30 (centered stroke ⇒ 6px/side ⇒ **0.20 per side vs the system's 0.09**) and omits the keyline/inner-line/gloss stack entirely. It reads as a different brand of sticker sitting above the Rive hero.
- Recommended: rebuild `_PandlySpaceSticker` on `PandlyStickerText` + `PandlyStickerPresets.pandlyRed(fontSize: 30)`; delete the 4-way shadow hack.

### 3.3 · Divider & hairline opacity scatter · **S2**

Separators/borders over dark glass, all "quiet white": `0x1A` (10%) pills (`post_footer.dart:271,328,383`, `reaction_pill.dart:96`) · `0x1E` (12%) chips (`feed_category_chips.dart:97`) · `0x1F` (12%) comments card (`top_comments_card.dart:39`) · `0x24` (14%) the sole divider (`top_comments_card.dart:50`) · `0x33` (20%) dock create tile (`navigation_dock_content.dart:48`, `adaptive_superellipse_dock.dart:250`).
- Current: five whites (10/12/12/14/20%) for the same "hairline on graphite" job. The single divider in the app is the *strongest* quiet line after the dock.
- Recommended: two tokens — `hairline = white @ 12%` (borders), `divider = white @ 8%` (separators; dividers must recede below borders). Update the six sites above.

---

## 4. SHADOW & ELEVATION

### 4.1 · Inventory: 27 distinct shadow definitions, zero tokens · **S2**

Distinct `BoxShadow` recipes found (color / blur / offset / spread):
black family — `0x40000000 b8 y3` (`glass_icon_button.dart:180-184`) · `black α120 b4 y1.5` (`popular_circles_section.dart:585-589`) · `black α80 b6 y3` (`pandly_surprise_cards_deck.dart:278-282`) · **`Colors.black` fully opaque b18 y6** (`pandly_bottom_navigation.dart:141-144`) · `0x66000000 b16 y8` (`adaptive_superellipse_dock.dart:178-184`) · `black α(0.25–0.65) b18 y8` (`premium_glass_surface.dart:154-159`) · lens pair `black α100e b12 y4` + `white α35e b14` (`active_destination_lens.dart:367-377`).
colored glows — `0x88FF2D20 b8 s1` (`pandly_bottom_navigation.dart:81-85`) · `0x99FF2D20 b6` (`voice_recording_content.dart:56-61`) · `0x66E6533C b20 s2` (`profile_screen.dart:30-36`) · `FF2D55 α(40–90) b8` (`popular_posts_section.dart:758-764`) · `accent α(60–120) b(8–12) s-1` (`popular_posts_section.dart:638-643`) · `accent α60 b6` (`popular_circles_section.dart:404-408`) · `accent α100 b6` (`popular_circles_section.dart:501-507`) · bloom duo `FF5B37`/`FF8843` animated (`glass_icon_button.dart:129-139`) · green dot `0x8800E676 b4` (`profile_status_header.dart:147-152`) · `intenseRed b4` **at full opacity** (`popular_circles_section.dart:190-195`) · text-shadow pair on gender glyph (`profile_status_header.dart:119-128`).
plus the sticker painter's mask-filter projection (`pandly_sticker_painter.dart:70-79`) and the living-sticker ellipse painter (`pandly_feed_sticker_shadow.dart`) — both fine, both bespoke.

- Current: 27 recipes; blur set {1,4,5,6,8,10,12,14,16,18,20,22}; offsets {0,1.5,3,4,6,8,dynamic}.
- Recommended: 5 elevation tokens — `e0` none · `e1` black 25% b6 y2 · `e2` black 35% b12 y4 · `e3` black 45% b18 y8 (glass cards) · `glow(color)` = color 40% b10 s0. Map all 27 onto these; colored glows become `glow(accent)` with one blur.

### 4.2 · Alpha discipline — one true violation · **S1**

- `pandly_bottom_navigation.dart:141-144`: `const BoxShadow(color: Colors.black, ...)` — **fully opaque black**, blur 18, y6, behind the protruding nav button. Where content scrolls underneath, this renders as a hard charcoal disc with a visible density step against every other shadow in the app (all ≤65% alpha). This is the single worst shadow in the codebase.
- Recommended: `Colors.black.withAlpha(115)` (45%), keep b18 y6.
- Honorable mention: `popular_circles_section.dart:190-195` — dot glow `color: PandlyColors.intenseRed` with no alpha acts as a solid red halo; use `.withAlpha(102)` (40%).

### 4.3 · Glass stacking coherence — correct, with one redundancy · *(positive + S3)*

- `premium_glass_surface.dart` stacks: drop shadow (b18 y8) → squircle border 0.8 white α14–26% (`:107-110`) → diagonal sheen gradient with 3 stops (`:133-141`) → 1px top specular line (`:179-195`) → optional lens refraction. Layer order is physically plausible (shadow under, highlight on top); levels soft/medium/elevated move fill+border+highlight+shadow in lockstep (`:52-98`). This is the best-engineered surface in the app.
- Nit **S3**: the sheen gradient's third stop `black α50` (`:139`) doubles the drop shadow inside the card bottom edge — on `GlassLevel.soft` (fill 3.5%) the bottom-of-card darkening outweighs the border, making soft glass look dirty. Change stop 3 to `black α28`.

### 4.4 · Nine brand reds · **S2**

Active reds in shadows/glows/fills: `FF2D20, FF3B30, FF453A, FF5B37, FF8843, FF2D55, E6533C, D70015, C63D2F` (+`FF6A4D`,`F08A5B` oranges in tokens). E.g. three different reds in the dock alone (`0x88FF2D20` nav vs `FF453A` dots vs `E6533C` cursor `dock_text_field.dart:31`).
- Recommended: collapse to the token triad that already exists — `redPandaEmber E6533C` (identity), `emberGlow FF6A4D` (active), `burntRed C63D2F` (pressed) + **one** alert crimson (`FF453A`) for dots/LIVE. Delete `FF2D20/FF3B30/FF5B37/FF8843/FF2D55/D70015`.

---

## 5. GRADIENT CRAFT

### 5.1 · Direction matrix — two rogue diagonals · **S3**

| Direction | Usage | Verdict |
|---|---|---|
| topLeft→bottomRight | glass sheen (`premium_glass_surface.dart:134-135`), sticker face (`pandly_sticker_painter.dart:134-143`, rotated −0.16rad), deck surfaces (`pandly_surprise_cards_deck.dart:266-269, 361-365`), placeholder (`asset_image_safe.dart:68`) | ✔ canonical surface direction |
| topCenter→bottomCenter | legibility scrims (`popular_posts_section.dart:478-487`, `popular_circles_section.dart:367-377`), text fade (`post_preview_text.dart:48-57`) | ✔ canonical gravity direction |
| **topRight→bottomLeft** | image-fallback gradients (`popular_posts_section.dart:455-457`, `popular_circles_section.dart:344-346`) | ✖ only two instances in the app, both the same widget role, both against the grain |
- Recommended: flip both fallbacks to `topLeft→bottomRight`. Rule: surfaces TL→BR, scrims/fades TC→BC, radials only for orbs.

### 5.2 · Stop placement — near-canonical, one mismatched pair · **S3**

- Scrims share `[0, 0.45, 1.0]` in both files ✔ but open at different strengths: `0x22000000` (`popular_posts_section.dart:482`) vs `0x33000000` (`popular_circles_section.dart:371`) — same job, 50% stronger start in circles. Pick one (recommend `0x33`; the extra head-room protects the r8 badge row).
- Sticker falloff ladders are exemplary: face `[0, .48, 1]`, shade `[0, .58, 1]`, gloss `[0, .24, .62, 1]` with alpha decay 1/.45/.08/0 (`pandly_sticker_painter.dart:137,158,186`) — textbook multi-stop economy. Keep.

### 5.3 · Text-gradient fade edge quality · **S2**

- `post_preview_text.dart:47-58` — `dstIn` fade `white→white→transparent` stops `[0, .62, 1]`: the linear ramp across the final 38% is smooth, no banding at 8-bit ✔.
- Bug adjacent to the craft: the `⋯` teaser (`:70-81`) renders **below** the fully-faded paragraph at 100% opacity — a crisp glyph floating after a dissolve reads as a rendering artifact, not an invitation. And truncation is guessed by character count (`body.length > maxParagraphs * 140`, `:29`) — the code admits it (`TODO(UI)`), so the `⋯` appears on unclipped text and hides on clipped text.
- Recommended: detect with `TextPainter.didOverflowHeight` (one layout pass in `didChangeDependencies`); render `⋯` *inside* the masked subtree's last 12% band so it fades in sympathy, or pin it at `Opacity 0.55` matching the final visible line.

---

## 6. SPACING RHYTHM

### 6.1 · The grid exists (4pt) and is ignored at the margins · **S2**

Token ladder is clean 4/8/12/16/20/24 (`core/theme/pandly_spacing.dart:5-10`) — but actual gaps used: **3** ×6, **5** ×7, **6** ×14, **7** ×2, **10** ×9, **14** ×5, **22** ×1, **28** ×1 (gap histogram from `SizedBox` scan). Half of intra-component spacing is off-grid.
- Worst offenders: `post_footer.dart` mixes 4 (Wrap spacing `:179-180`) with 5 (row gap `:191`, action-gap `:211,221`); `profile_status_header.dart:111` uses 3 while the visually identical `post_header.dart:86` uses 4 for the same alias↔symbol gap; `pandly_feed_tabs.dart:171` tab padding 22.
- Recommended: snap to the ladder — 3→4, 5→4, 7→8, 22→20/24, 10 stays only if promoted to a token (`sm-lg`); one alias↔symbol gap (4) shared by both headers.

### 6.2 · Page gutter vs dock inset misalignment · **S2**

- Feed content column: `pageHorizontalPadding = 12` (`home_screen.dart:195-198`, token at `pandly_spacing.dart:12`).
- Dock: `left:16, right:16` (`pandly_adaptive_dock.dart:149-151`; `adaptive_superellipse_dock.dart:147-148`; overlay `app_shell.dart:124-125`).
- Current: the floating dock hangs 4px proud of the content column's left edge on every scroll frame — a permanent, subtle crookedness in the app's most-viewed composition.
- Recommended: unify at 16 (content gutter 16 = chat/explore/profile screens already use 16: `chat_screen.dart:17`, `explore_screen.dart:22`, `profile_screen.dart:18`). Home is the outlier.

### 6.3 · Proximity logic — related pairs get random micro-gaps · **S3**

Title→subtitle inside cards: 3 (`popular_posts_section.dart:537`), 2 (`popular_circles_section.dart:437`), 4+2 (`quick_action_card.dart:134,142`), 6 (`composer_dock_content.dart:50`), 2 (`bento_blocks.dart:129`). Related-item gaps should be one value (recommend **4**) with group separation carried by the parent's padding, not by jitter.
Section rhythm: `sectionGap=14` token used 3× (`home_screen.dart:225,229,233`) but the banner gap re-hardcodes 14 (`:237`) and posts use 28 (`:252`) — promote both (`sectionGap`, `feedItemGap=28`).

### 6.4 · Card padding symmetry · **S3**

- `top_comments_card.dart:32` `fromLTRB(12,10,12,8)` — defensible optical trim, but undocumented; add a comment or normalize to 12/10.
- `popular_circles_section.dart:155` header padding `left:2, right:4, bottom:10` vs `popular_posts_section.dart:179` `left:2, bottom:8` — the left:2 optical hang (aligning text cap with card shoulder) is **consistent and correct** ✔; bottoms differ 8 vs 10 for sibling sections. Pick 8.

---

## 7. TYPOGRAPHY MICRO-CRAFT

### 7.1 · Tracking — two philosophies, no scale · **S2**

- Core styles track negatively as size grows (`core/theme/pandly_typography.dart:49,62,69`: −0.2 @17.5, −0.3 @18) ✔ correct direction.
- Micro-labels track positively but arbitrarily: **0.5** ×2 (`profile_status_header.dart:345`, `popular_circles_section.dart:205`), **0.4** (`attachment_control_center_overlay.dart:1129`), **0.8** (`:1269`), **0.2** (`feed_category_chips.dart:106`), **0.1** (`pandly_feed_tabs.dart:186`). The design-system ramp defines label tracking 0.06–0.08 (`design_system/typography/pandly_typography.dart:112-127`) — **never used by any feature**.
- Recommended: one law — display/headline negative (−2%), UI 0, all-caps labels +4% of font size (10px→0.4, 8.5px→0.34… round to 0.4). Replace the six literals.

### 7.2 · Font-size ramp — 19 sizes including quarter-steps of meaning · **S2**

Live sizes: 8.5, 9, 9.5, 10, 10.5, 11, 11.5, 12, 12.5, 13, 13.5, 14, 14.5, 15, 15.5, 16, 17, 17.5, 18 (grep census). The 0.5-step belt (9.5–15.5) carries no semantic difference a user can perceive; it *is* perceivable as cross-surface drift (e.g. comment meta 12 vs pill count 10.5 vs member count 10 vs badge 9.5 — four "small gray" sizes in one feed).
- Recommended: 6-step ramp {9, 10, 11, 12, 13.5→14, 15→16} + display sizes from the DS theme. Collapse 9.5/10/10.5→10; 11/11.5→11; 13/13.5→13.

### 7.3 · Line height for multi-line — mostly deliberate ✔ · **S3**

`actionDescription` 1.25, preview 1.45, comment 1.35, dock field 1.25 — appropriate. One regression: hero room title reuses `editorialHero.copyWith(fontSize: 16)` (`popular_posts_section.dart:528-529`) inheriting `height: 1.15` tuned for 23pt — at 16pt/2-lines the leading visually welds the diacritics of the smallcaps title. Override `height: 1.25` at this call site.

### 7.4 · Ellipsis treatment — three dialects · **S2**

1. Flutter default `…` inline (`post_header.dart:80`, etc.) ✔
2. TextPainter `ellipsis: '…'` (stickers, `pandly_sticker_text.dart:56`) ✔
3. Stand-alone decorative `⋯` paragraph-teaser (`post_preview_text.dart:74`) — good idea, wrong execution (see 5.3).
Also `Ver N comentarios` (`top_comments_card.dart:60-63`) pluralizes correctly ✔. Recommended: keep 1+2; make 3 fade-aware; never mix `⋯` (mid-line) and `…` (baseline) in one visual cluster — currently both can appear in the same post card (preview teaser + truncated comment).

### 7.5 · Number formatting in counters — three formatters, one real bug · **S1→S2**

- `reaction_pill.dart:131-140` — K/M with 1 decimal under 10 ✔ best-in-class.
- `post_footer.dart:301-306` (`_OverflowPill._fmt`) — **K only, no M branch**: at ≥1M reactions the main pill reads "1.2M" and the overflow pill reads "+1500K". Absurd string guaranteed at scale.
- `explore_screen.dart:15-18` — lowercase `k` ("1.2k active") vs uppercase `K` everywhere else.
- `voice_recording_content.dart:15-19` — zero-padded mm:ss ✔.
- Recommended: extract one `formatCompactCount(int)` (used by pill, overflow, explore); uppercase `K/M`; overflow gains the M branch. Severity: the missing-M is S1-at-scale, today's data keeps it S2.

### 7.6 · Dual typography systems · **S1**

`core/theme/pandly_typography.dart` (features: userName 17.5, sectionTitle 18…) vs `design_system/typography/pandly_typography.dart` (shell/screens: full MaterialTextTheme, headlineSmall 24…) — same class name, different libraries, both alive (`home_screen.dart:8` imports core; `app_shell.dart:9` imports DS). The user's name is 17.5px Diatype on Home and 24px on Profile. Same-name-different-pixel = token bug, not a style choice. Consolidate on the DS ramp; port `userName/liveBadge/counterText` into it.

---

## 8. ICONOGRAPHY

### 8.1 · Filled vs outlined state pairing — one broken pair · **S2**

- `pandly_bottom_navigation.dart:24-28` and `home_screen.dart:44-73`: every destination swaps `*_rounded ↔ *_outlined` **except Chats** — `chat_bubble_outline_rounded` is listed as both active and inactive. When selected, the chat tab shows an outlined glyph inside the filled red lens while Home/Profile show filled glyphs. The lens magnifies the inconsistency (`active_destination_lens.dart:434-443` scales it 1.28×).
- Fix: active `Icons.chat_bubble_rounded`.
- Related: `profile_status_header.dart:183-205` toolbar mixes `search_rounded` (filled) with `chat_bubble_outline_rounded` + `people_outline_rounded` (outline) in one 34dp row — pick outline for all three (rest state) and rely on the bloom for activation.

### 8.2 · Optical size consistency — ratios hold, anchors wander · **S3**

Icon-to-container ratios: GlassIconButton 0.52 (`glass_icon_button.dart:200`), comments pill 13/26 = 0.50, dock create 24/40 = 0.60, attachment 20/32 = 0.625, nav inactive 24 bare. The 0.50–0.52 band is coherent; the 0.60–0.625 band is a second, unstated convention. Same-glyph size drift for "search": 20 (`home_top_toolbar.dart:28`) → 14 (`home_screen.dart:303`) → 22 (`:352`). Recommended: codify `iconScale = 0.52` for contained icons, and one Search size per context tier (bar 20, overlay 22, pill 14 is *almost* a system — document it or flatten to 20/20/16).

### 8.3 · `more_horiz` weight vs neighbors · **S3**

`post_header.dart:120-124` — 20px `more_horiz_rounded` beside a 42dp avatar and 15.5px alias reads ~1 optical step heavier than iOS's equivalent (which sits nearer 17). Drop to 18 and give it `PandlyColors.textTertiary` to match its quiet intent (currently `textSecondary`, heavier than the username's secondary meta below it).

---

## Priority Fix List (ship order)

| # | Finding | Sev | Effort |
|---|---|---|---|
| 1 | Opaque black shadow behind nav lens (`pandly_bottom_navigation.dart:141`) | **S1** | 1 line |
| 2 | Merge duplicate `PandlyColors` / `PandlyTypography` / radius tokens | **S1** | Medium |
| 3 | Overflow-pill counter gains M branch; one shared formatter | **S1*** | Small |
| 4 | Chat tab active icon filled variant | S2 | 1 line |
| 5 | Nav-lens X formula vs maxWidth 410 (`:191`) | S2 | Small |
| 6 | Emoji sheet top corners → squircle 30 | S2 | Small |
| 7 | Nested-radius rule in surprise deck (20−5=15) + Euler pill dims | S2 | Small |
| 8 | Border-weight canon 0.6/0.8/0.9 → 1.0 | S2 | Small |
| 9 | Shadow tokenization (27 → 5) + red collapse (9 → 4) | S2 | Medium |
| 10 | Baseline-align gender glyph; one size (12.5) both headers | S2 | Small |
| 11 | `⋯` teaser: didOverflowHeight + sympathetic fade | S2 | Small |
| 12 | Space-hero sticker rebuilt on PandlyStickerPresets | S2 | Small |
| 13 | Gutter 12 → 16 (Home content vs dock) | S2 | 1 token |
| 14 | Everything else tagged S3 | S3 | Batch |

*\*S1 at scale — current demo data masks it.*

---

*A closing note in the channel: the geometry engine proves this team can do continuous curvature; the token layer proves nobody wrote the constitution yet. Fix the constitution first — every S2 above is a symptom of two systems sleeping in one bed.*
