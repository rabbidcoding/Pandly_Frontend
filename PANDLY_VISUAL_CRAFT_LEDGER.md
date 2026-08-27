# PANDLY — VISUAL CRAFT LEDGER · ACTIVE SURFACE (HomeScreen tree)

**Scope:** component-by-component pixel ledger of the LIVE `HomeScreen` tree only (`main.dart:52-54` → `features/home/presentation/screens/home_screen.dart`). Measurements from real code; every value carries `file:line`.
**Method:** W-corrections from `PANDLY_ADVERSARIAL_REVIEW.md` applied BEFORE ledgering. No production changes.

---

## 0. LIVE-TREE RESOLUTION (W-corrections applied — read first)

| Question | Resolution (verified by grep over all 87 files) |
|---|---|
| Which dock renders? | **`PandlyAdaptiveDock`** (`pandly_adaptive_dock.dart:405` mount ← `home_screen.dart:405`) → shell `PremiumGlassSurface` (:171) → content `NavigationDockContent` / `ComposerDockContent` → lens **`ActiveDestinationLens`** (:219-227). |
| Is `pandly_bottom_navigation.dart` live? | **NO — orphaned.** Zero importers (W8 confirmed). Its S1 opaque-black shadow (:141-144) and its X-formula-vs-410 bug (:191-196) are **unshippable edits to a ghost**. Findings transferred to the live widget below and CLOSED there (live values already comply). |
| Other dead files excluded from this ledger | `app_shell.dart`, `design_system/dock/adaptive_superellipse_dock.dart`, `home_top_toolbar.dart`, `quick_action_card.dart`, `panda_hero.dart`, `explore_screen.dart`, `chat_screen.dart`, `profile_screen.dart` (0 importers or unreachable per UX-002). |
| Live theme world | HomeScreen imports **core** theme (`home_screen.dart:6-8`) + DS geometry (:9). All DS-color importers are dead code (W1). Ledger cites core tokens. |

---

## 1. DOCK — PandlyAdaptiveDock + NavigationDockContent + ActiveDestinationLens

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| Dock | Lens drop shadow (LIVE) | black α(100·expand) b12 y4 + white α(35·expand) b14, both alpha-scaled by expandFactor (`active_destination_lens.dart:368-377`) | PremiumGlassSurface shadow black ≤65% b18 y8 (`premium_glass_surface.dart:154-159`) | ✅ YES — max 39% black, no opaque disc | KEEP. Orphan S1 (`pandly_bottom_navigation.dart:141` Colors.black opaque) retired with dead widget (W8/X-11) | CERTIFIED |
| Dock | Lens position formula vs dock width cap (LIVE) | `(screenWidth − 32).clamp(320, 420)` == dock `Positioned(l:16,r:16)` + `maxWidth:420`; step=(dockW−12)/5 matches shell h-padding 6+6 (`active_destination_lens.dart:170-175` ↔ `pandly_adaptive_dock.dart:148-157,174`) | Dead sibling used clamp(360,430)−48 vs cap 410 → drift (W8) | ✅ YES — derives from layout truth incl. the 420 cap | KEEP; never reintroduce hardcoded-cap mismatch | CERTIFIED |
| Dock | Row slot model vs actual layout | Content Row uses `MainAxisAlignment.spaceAround` with 48dp IconButtons + 52dp selected placeholder (`navigation_dock_content.dart:21,27-29`); lens assumes uniform 5×step slots → transient center drift ≈3–6px @390–420px while gliding over inactive icons | FeedTabs uses real GlobalKey measurement (`pandly_feed_tabs.dart:68-90`) | ⚠️ PARTIAL — rest state exact (selected icon not rendered; lens IS the icon), drag crossing approximate | Equal-width Expanded slots (or GlobalKey measure like FeedTabs) so spaceAround ≠ model | S3 |
| Dock | Chats icon filled/outlined pairing (LIVE bug) | `activeIcon: Icons.chat_bubble_outline_rounded` == `inactiveIcon` outline (`home_screen.dart:65-66`) — selected Chats shows outline glyph inside filled lens | Home/Circles/Profile swap rounded↔outlined correctly (:47-48,53-54,71-72); Create intentionally static (:59-60) | ❌ NO | Active → `Icons.chat_bubble_rounded` | **S2** |
| Dock | Lens icon source duplicated & wrong for Profile | `_getIconForIndex` hardcodes its own 5-icon map; `widget.icon` (passed at `pandly_adaptive_dock.dart:223`) is NEVER read; map returns `person_outline_rounded` for selected index 4 and outline chats index 3 (`active_destination_lens.dart:225-239,305-306`) | Destinations list is the single source of truth (`home_screen.dart:43-74`) | ❌ NO — two sources of truth, one already wrong | Render `widget.destinations[currentIndex].activeIcon`; delete hardcode + dead `icon` param | **S2** |
| Dock | Height/radius morph ladder | 64/68/100 dp ↔ r27/31 (`pandly_adaptive_dock.dart:115-130`) | — | ✅ YES — paired states, single morph curve 340ms Cubic(.22,1,.36,1) (:158-160) | KEEP | CERTIFIED |
| Dock | Shell padding & border response | h6/v4 padding; borderOpacity .22 nav → .30 composer, highlight .18→.24 (`pandly_adaptive_dock.dart:174-176`) | — | ✅ YES | KEEP | CERTIFIED |
| Dock | Create tile circle | fill white α10% `0x1A`, border white α20% `0x33` w1, pad 5, icon 20 (`navigation_dock_content.dart:43-55`) | Pills border α10% `0x1A` (`reaction_pill.dart:96`) | ⚠️ border α20% = strongest quiet line in feed family (see §12 hairline row) | border → hairline token white@12% | S3 |
| Dock | Badge offsets in dock family | Nav row has NO badges; GlassIconButton dot 9×9 @(−1,−1) exists but `hasNotificationDot` is never true anywhere (grep: definition only, `glass_icon_button.dart:14,226`) | quick_action_card dot dialects — DEAD file | ✅ N/A on live surface | If dots ship: offset −dot/2 rule | — |
| Dock | Composer reds | cursor `PandlyColors.redPandaEmber E6533C` w1.8 (`dock_text_field.dart:31-32`); lens prism line carries raw `FF2D20` (`active_destination_lens.dart:404`) | Chips/GIF/dot use FF453A; bloom duo FF5B37/FF8843 (`glass_icon_button.dart:131,136`) | ❌ NO — 4th red family in one component tree | Collapse per red-canon row (§12) | S2 |

## 2. POST CARDS — PostCard spine + bodies + deck nested radii

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| Post cards | Card surface | NONE — chrome-free Column (`post_card.dart:26-49`); radius rule N/A at card level | Room/bento cards r16/20 (`popular_posts_section.dart`) | ✅ deliberate | KEEP (documented intent :8-9) | CERTIFIED |
| Post cards | Spine rhythm header→body→footer→next post | gaps 12 / 14 / 28 (`post_card.dart:40,42` + `home_screen.dart:252`) | sectionGap token=14 used elsewhere; 28 untokenized | ⚠️ 12 ✓ grid; 14 = token; 28 promote to `feedItemGap` | Tokenize 28 | S3 |
| Post cards | Image grid geometry | gap 6, cell radius 18 squircle exp4.0, square cells (`post_image_grid.dart:24-25,84-88`) | Cover/vertical images r22 exp4.0 (`post_single_images.dart:30-34,117-121`); banner r22 | ✅ YES — uniform within grid; 18/22 both in card family | KEEP | CERTIFIED |
| Post cards | Nested-corner rule — Surprise deck (LIVE on HomeScreen `home_screen.dart:224`) | outer r20 + Euler pill 64×18, side 1.2 (`pandly_surprise_cards_deck.dart:220-233`) + `Padding.all(5)` (:290) → inner must be r15/pill 54×8-derived; actual inner canvas r16, pill 52×14 (`:347-351`) | Room hero badge inset 8 under r20 → should be r12 (audit §2.3) | ❌ NO — seam visibly thickens at Euler joint | innerR = 15 (=outer−inset); pill dims derived from the same 5dp inset; add debug assert in `PandlySquircleClipper` | **S2** |
| Post cards | Divider opacity (sole divider) | white α14% `0x24` 1px (`top_comments_card.dart:50`) | borders run α10–12% (`reaction_pill.dart:96`, chips `feed_category_chips.dart:97`, card border `top_comments_card.dart:39`) | ❌ NO — divider stronger than every border it separates | divider = white@8%, below border token | S2 (§12 batch) |

## 3. POST HEADER — avatar, rings, baseline craft

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| PostHeader | Avatar size/geometry/ring | 42dp, `ClipOval` circle, ring NONE, decode bound 84 (`post_header.dart:41-49`) | Home header 42dp squircle r21 ring whiteα23% w1.2 (`profile_status_header.dart:57-68`); overlay avatar 82dp squircle r41 ring w1.2 (`attachment_control_center_overlay.dart:1062-1077`); stacked 20dp r6 ring w0.9 α40% (`popular_circles_section.dart:562,575-583`) | ❌ NO — 4 treatments, 2 geometries, same screen | One geometry: squircle everywhere; ringWidth = clamp(size·0.03, 1.0, 2.0); stacked min 1.0 hairline | **S2** |
| PostHeader | Alias↔symbol baseline | alias 15.5 w600 + symbol 12.5 w700 `height:1.0`, default Row box-centering, gap 4 (`post_header.dart:81-95`) | ProfileStatusHeader: name 17.5 (`core/theme/pandly_typography.dart:46-47`) + symbol **12.0** bold h1.0 + dual glow shadows, gap **3** (`profile_status_header.dart:107-128,111`) | ❌ NO — glyph ink rides low vs cap line; two sizes/gaps for one element | Baseline-aligned Row (`CrossAxisAlignment.baseline`), symbol 12.5 both surfaces, gap 4, drop `height:1.0` | **S2** |
| PostHeader | Username meta | 12px textSecondary (`post_header.dart:100-108`) | 'En línea' 12 textSecondary (`profile_status_header.dart:156-165`) | ✅ YES | KEEP | CERTIFIED |
| PostHeader | More button | 20px `more_horiz_rounded` textSecondary, hit ≈32×40 (`post_header.dart:115-126`) | iOS-equivalent optical ≈17 (audit §8.3) | ⚠️ heavy + small target | 18px textTertiary + slop-expand ≥44 | S3 |

## 4. REACTION PILL — geometry, formatter, personal pills

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| ReactionPill | Pill geometry | h26 (compact 24), h-padding 6, border 1px, radius h/2 pill, emoji 14 (13), gap 3, font 10.5 (10) h1.0 (`reaction_pill.dart:65-66,85,91,112,116`) | _OverflowPill h26 r13 pad6 identical recipe (`post_footer.dart:265-271`) | ✅ YES — Row centers Lottie in the 24dp content box | KEEP | CERTIFIED |
| ReactionPill | Counter formatter | **HAS M branch**, 1 decimal <10, uppercase K/M (`reaction_pill.dart:131-141`) | — | ✅ YES best-in-class | KEEP — do not regress when unifying formatters | CERTIFIED |
| ReactionPill | Overflow pill formatter | `_fmt`: K only, **no M branch** (`post_footer.dart:301-307`) → "+1500K" class string once overflow aggregate ≥1M (today's demo sum = 165 → masked) | explore k-lowercase formatter is DEAD code | ❌ NO | Add M branch / share one `formatCompactCount` with pill | **S1** (at scale) |
| ReactionPill | Personal-pill separation | Own Wrap row after main pills, compact h24, `SizedBox(5)` separation, always-selected (`post_footer.dart:220-239`) | Main Wrap gap 4 (:179-180) | ✅ YES — cannot push circular actions off-screen | KEEP | CERTIFIED |
| ReactionPill | _CircularAddPill mini-badge | badge 11px @ `right:1, bottom:1` inside 26dp circle with 1px border (`post_footer.dart:340-345`) | GlassIconButton dot @(−1,−1) but dormant | ⚠️ badge kisses stroke (~0.5px overlap) | `right:2, bottom:2` | S3 |
| ReactionPill | Touch targets | pill h26 opaque gesture, no slop expansion; add/comments circles 26dp (`reaction_pill.dart:78-80`, `post_footer.dart:319,374`) | GlassIconButton slop-expands to 44 (`glass_icon_button.dart:213-218`) | ❌ NO <24dp AA for some clusters | Slop expansion (existing pattern), not resize | S2 (cross-ref UX-016) |

## 5. FEED TABS + CATEGORY CHIPS

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| FeedTabs | Indicator geometry | 18×2.6px white, r2, bottom 1, x from real GlobalKey tab centers (`pandly_feed_tabs.dart:38-39,143-152,68-90`) | — | ✅ YES — measurement-driven, no drift | KEEP pattern (it is the fix template for dock §1) | CERTIFIED |
| FeedTabs | Tab type & spacing | font 14 w600 ls0.1 white, gap 22, height 34, scroll pad 16, scale 1.0↔0.84, opacity 1.0↔0.55 (`pandly_feed_tabs.dart:171,182-187,119,122,165-166`) | Chip labels 10px ls0.2 (`feed_category_chips.dart:103-106`) | ⚠️ gap 22 off-grid; ls literals unscaled | gap 20/24; label tracking law (+4% of size) | S3 |
| CategoryChips | Declared vs rendered radius | declared `cornerRadius:11` on 20dp-tall chip (pad v5 ×2 + font 10) → clamped to 10 by `min(w/2,h/2)` (`feed_category_chips.dart:89,93` + `pandly_geometry.dart:61`) | — | ⚠️ renders fine; declaration lies | Declare 10, delete the lie | S3 |
| CategoryChips | Selected-state tint | accent `FF453A`: fill α26 (`0x26`), border α55, text salmon `FF8A80`, scale spring 1.08 (`feed_category_chips.dart:25-26,91,96,108`) | Unselected fill `0x14FFFFFF` border `0x1EFFFFFF` (:91,97); room filter selected = LiquidGlassLens r16 b1.2 (`popular_posts_section.dart:200-222`) | ⚠️ internally consistent trio; FF453A feeds red-scatter problem; two different "selected filter" languages coexist (chip tint vs glass lens) | Keep tint math; fold FF453A into red canon; pick ONE selected-filter language | S2 (batch) |
| CategoryChips | Gutters | chip gap 8, pad h11 (`feed_category_chips.dart:66,89`) | Filter-pill gap 8 pad h14 (`popular_posts_section.dart:193,224`) | ✅ YES | KEEP | CERTIFIED |

## 6. BANNER CAROUSEL

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| BannerCarousel | Viewport fraction | 0.88, infinite loop via initialPage 1000 + `%4` (`banner_carousel.dart:32-37,71,77`) | — | ✅ YES | KEEP | CERTIFIED |
| BannerCarousel | Depth scale | base 0.94 → 1.0 via smoothstep `easeOutCubic(1−δ)` on continuous page offset (`banner_carousel.dart:84-91`) | — | ✅ YES — no discrete steps | KEEP | CERTIFIED |
| BannerCarousel | Corner treatment | r22 `PandlySquircleClipper` exp4.0, item h-pad 3, height 122, decode bound 420 (`banner_carousel.dart:98-109,64`) | Post cover/vertical r22 (`post_single_images.dart:31,118`) | ✅ YES — 22-family continuity | KEEP | CERTIFIED |
| BannerCarousel | Page indicator | ABSENT — no indicator widget anywhere in file | Emoji sheet grabber is app's only pager affordance language | ⚠️ decision needed | Either minimal 4-dot indicator or document deliberate absence (peek layout may be self-signifying) | S3 |
| BannerCarousel | Auto-advance | Timer.periodic 4s → nextPage 900ms easeOutCubic, reset on pointer-down (`banner_carousel.dart:45-51,65-66`) | Wave H KILL list (X-05) | ❌ motion scope, noted here because visible on active surface | Defer to Wave H disposition (not a pixel-craft fix) | cross-ref |

## 7. EMOJI PICKER SHEET

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| EmojiPickerSheet | Top corners | `Radius.circular(30)` PLAIN CIRCULAR (`emoji_picker_sheet.dart:21`) while doc comment claims "Top corners are superellipse" (:7-8) — the ONLY major modal not speaking squircle | Dock r27/31, search surface r20, cards r16–22 | ❌ NO + doc/code mismatch | `PandlySquircleBorder.vertical(top:30)`, exponent modal; fix comment | **S2** |
| EmojiPickerSheet | Grid gutters | pad LTRB(16,4,16,24), cross/main spacing 10, cell 44, 5 columns (`emoji_picker_sheet.dart:57-62,70-77`) | — | ✅ YES even rhythm | KEEP | CERTIFIED |
| EmojiPickerSheet | Chrome | bg `0xF50E0E10`, grabber 36×4 r2 white α25%, title 14 w600, barrier black54, 300ms easeOutCubic slide (`emoji_picker_sheet.dart:20,33-49,96-99`) | — | ✅ YES | KEEP | CERTIFIED |

## 8. STICKER TEXT PRESETS — proportional stroke audit (POSITIVE FIND, verified per preset)

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| StickerPresets | pandlyRed stroke stack | whiteBorder ×0.18, keyline ×0.025, inner ×0.012, shadow off/blur ×0.065 (`pandly_sticker_presets.dart:21-25`) | — | ✅ EXACT | CERTIFIED — do not touch | CERTIFIED |
| StickerPresets | coralLuminous | ×0.18 / 0.025 / 0.012 / 0.065 (`:51-55`) | — | ✅ EXACT | CERTIFIED | CERTIFIED |
| StickerPresets | warmIvory | ×0.18 / 0.025 / 0.012 / 0.065 (`:76-80`) | — | ✅ EXACT | CERTIFIED | CERTIFIED |
| StickerPresets | carbonBlack | ×0.18 / 0.025 / 0.012 / 0.065 (`:101-105`) | — | ✅ EXACT | CERTIFIED | CERTIFIED |
| StickerPresets | lilac | ×0.18 / keyline **×0.026** / 0.012 / blur ×0.06 (`:144-148`) | — | ⚠️ 2 micro-deviations | Normalize 0.026→0.025, blur 0.06→0.065 | S3 |
| StickerPresets | cyberBlue + mint | ×**0.17** / 0.025 / ×**0.011** / 0.06 (`:123-127,165-169`) | The five certified presets above | ❌ the ONLY rogues — rule does NOT hold on these two | Normalize to ×0.18 / 0.025 / 0.012 / 0.065 | S3 |
| StickerPresets | Space-hero rogue sticker (LIVE `home_screen.dart:221`) | hand-built stroke 12 @ fontSize 30 = 0.20/side vs system 0.09; no keyline/inner/gloss (`space_rive_hero.dart:62,76`) | Entire presets system | ❌ NO — foreign-brand sticker above Rive hero | Rebuild on `PandlyStickerPresets.pandlyRed(fontSize:30)` | **S2** |

## 9. SUPERELLIPSE EXPONENT LADDER (POSITIVE FIND — certify)

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| Geometry | Exponent ladder by role | organic 3.5 → squircle 4.0 → button 4.2 → card 4.5 → dock 4.6 → modal 4.8 (`pandly_geometry.dart:30-35`); cp-length derived from exponent k=(e−2)/4 → cp=r·(0.55+0.15k) (`:67-68`) | — | ✅ YES — geometric continuity, not decoration | PROTECT; enforce adoption (no new raw `BorderRadius.circular` in squircle contexts) | CERTIFIED |
| Geometry | Radius token canon (DS) | 6·8·12·16(compact)·20(standard)·24·28·32·40·48 (`pandly_geometry.dart:10-23`) | core/theme set conflicts compact=15/standard=17 (`core/theme/pandly_radii.dart`); `PremiumGlassSurface` DEFAULT borderRadius 17.0 embeds the losing value into the LIVE dock/search shell (`premium_glass_surface.dart:17`) | ❌ conflict reaches live tree via defaults | Pass explicit radius at every live call site until UX-001 deletes core radii; change default to 20 | **S2** |
| Geometry | Clamp safety valve | r=min(r, w/2, h/2) (`pandly_geometry.dart:61`) — e.g. ControlCenter avatar declares r41 on 74dp padded box → effective exactly 37 = 41−4 inset, accidentally concentric | — | ✅ YES | KEEP — clamp is doing silent concentric work; never remove | CERTIFIED |

## 10. TOP COMMENTS CARD

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| TopCommentsCard | Construction / stacking order | Single ShapeDecoration: translucent fill `0x14FFFFFF` + squircle r18 exp button + border `0x1F` w1; NO BackdropFilter, no sheen stack, zero-blur by design (`top_comments_card.dart:31-41` + doc :9-10) | PremiumGlassSurface full stack (shadow→border→sheen→specular) reserved for dock/search | ✅ YES — cheap quiet glass under loud glass; hierarchy intentional | KEEP | CERTIFIED |
| TopCommentsCard | Inner radii | No nested children carry radii (divider is a flush 1px Container inside padding; comments are bare Text) — nested rule trivially satisfied | Deck violates it (§2) | ✅ N/A-clean | KEEP | CERTIFIED |
| TopCommentsCard | Padding asymmetry | `fromLTRB(12,10,12,8)` undocumented optical trim (`top_comments_card.dart:32`) | Card border r18 | ⚠️ defensible but undocumented | Document or normalize 12/10 | S3 |
| TopCommentsCard | Comment body / link | 12.5 h1.35 white α90% maxLines 3 fade-ellipsis; "Ver N comentarios" pluralizes correctly, font 12 textTertiary, hit ≈ text+4dp (`top_comments_card.dart:60-70,86-94`) | "Ver 0 comentarios" guard missing (V18 — UX-008 scope, copy bug not pixel) | ⚠️ pixel OK; touch target <24 | Slop-expand link | S2 (with §4 targets) |

## 11. PROFILE STATUS HEADER

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| ProfileStatusHeader | 3-button alignment | 3 × GlassIconButton size 34, gaps 3, Row centered; tiltAngles (−.08/−.03/+.03) apply only × bloom ⇒ symmetric at rest (`profile_status_header.dart:179-206` + `glass_icon_button.dart:190`) | GIF badge 145×34 aligned right below (`profile_status_header.dart:213-218,292-293`) | ✅ YES | KEEP alignment | CERTIFIED |
| ProfileStatusHeader | Hit targets | GlassIconButton pads outward to exactly 44dp slop (`glass_icon_button.dart:213-218`) | Ver-comentarios / more_horiz lack the pattern | ✅ YES for these three buttons | Reuse slop pattern on the failing widgets | CERTIFIED (pattern) |
| ProfileStatusHeader | Toolbar icon state pairing | `search_rounded` (FILLED) beside `chat_bubble_outline_rounded` + `people_outline_rounded` (outline) in one rest-state row (`profile_status_header.dart:183-205`) | Dock pairing rule (rounded-active) | ❌ NO — mixed weights at rest | Outline all three at rest; bloom signals activation | S3 |
| ProfileStatusHeader | Presence dot | 7×7 squircle r3.5 exp squircle + glow green α53% b4 (`profile_status_header.dart:138-153`) | — | ✅ YES — squircle discipline down to 7dp | KEEP | CERTIFIED |
| ProfileStatusHeader | GIF badge details | r17, border 0.8 animated α30→55, glow FF453A, gif_box 16px + gap 5 + 10.5 w800 ls0.5 FittedBox (`profile_status_header.dart:294-349`) | Border-weight canon says rest=1.0 | ⚠️ 0.8 rogue; rest of recipe coherent | Border → 1.0 (compensate alpha) | S3 |

## 12. CONTROL CENTER — AttachmentControlCenterOverlay (opens above live tree)

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| ControlCenter | Nested LiquidGlassView refracting flat color | Overlay mounts a SECOND `LiquidGlassView` INSIDE HomeScreen's root view (`attachment_control_center_overlay.dart:101` ⊂ `home_screen.dart:151`); its backdrop = flat black scrim α(140·progress) (`:103-108`) → 8 bento lenses (distortion 0.14–0.16, magnification 1.0) refract a featureless field = invisible effect, pure GPU (`_bentoGlassStyle` :251-278 + tiles :341,:461,:581,:760,:1213) | Root view DOES have rich content behind dock lenses | ❌ NO — physically meaningless refraction | Drop inner view OR give lenses real sampled content (let root view's backdrop pass through); keep scrim OUTSIDE glass sampling | **S2** |
| ControlCenter | Refraction-surface census ("~18 BackdropFilters?") | Measured LIVE: literal `BackdropFilter` count = **0** repo-wide. Equivalent cost = LiquidGlass surfaces: idle HomeScreen = **4–5** (root view + dock shell lens + active lens + selected room-filter lens ±search) ; overlay open = **13** (2 views + 11 lenses: 8 bento/avatar/settings/leaf + dock pair) | — | ⚠️ answered | Budget against 13-open worst case, not "~18" | — |
| ControlCenter | Avatar concentric nesting (accidental ✓) | Lens style r41 continuousRounded + border r41 + `Padding.all(4)` + ClipPath r41 on 82dp box → clamp yields effective 37 = 41−4 (`:1062-1083` + `pandly_geometry.dart:61`) | Header twin 42dp r21 ring w1.2 | ✅ YES via clamp (fragile-but-correct) | KEEP; add comment crediting the clamp before anyone "simplifies" it | CERTIFIED |
| ControlCenter | Bento tile system | Tiles r38 h145 pad 12/10 (diamond/coins/upgrades/media :341-348,:461,:581,:760-768); storage r32 h140 pad 16/14 (:1213-1221); settings button r24 h48 (:1044-1048,1112); leaf 48×32 r16 protruding top:-10 left:14 (:1333-1339) | — | ⚠️ near-system; 140 outlier | Snap storage tile to 145 or tokenize tier heights | S3 |
| ControlCenter | Inner artwork radius | Media artwork 36dp r12 card-exp inside r38 tile, floating in 10dp padding (`:781-808`) | r12 = `PandlyRadius.small` token | ✅ YES (not flush-mounted; nested rule N/A) | KEEP | CERTIFIED |
| ControlCenter | FREE TIER badge | r8, border **0.9**, font 9.5 w800 ls 0.8, pad 8/3 (`:1249-1270`) | Stacked-avatar ring also 0.9 (`popular_circles_section.dart:581`) | ❌ 0.9 rogue weight | → 1.0 (border-weight canon batch) | S3 |
| ControlCenter | Storage progress channel | Plain `Radius.circular(13)` RRect painter inside squircle system (`:1393-1396`) | Everything else speaks PandlySquircle | ❌ NO — orphaned circular radius | Squircle path or declared exception | S3 |
| ControlCenter | Hero tag collision hazard | `'pandly-profile-avatar-hero'` on BOTH simultaneously-mounted trees (header `profile_status_header.dart:56` + overlay `:1061`) | — | ❌ NO (latent crash, V23) | Owned by UX-007; pixel-ledger records the two mount points only | cross-ref |

## 13. CROSS-COMPONENT BATCHES (live-surface rollups)

| COMPONENT | PROPERTY | MEASURED VALUE (file:line) | SIBLING VALUES | COHERENT? | TARGET VALUE | SEVERITY |
|---|---|---|---|---|---|---|
| Batch | Hairline/border opacity scatter (live) | α10% pills (`reaction_pill.dart:96`, `post_footer.dart:271,328,383`) · α12% chips/card-border (`feed_category_chips.dart:97`, `top_comments_card.dart:39`) · α14% divider (`top_comments_card.dart:50`) · α20% create tile (`navigation_dock_content.dart:48`) | Five whites for one job | ❌ NO | `hairline`=white12% (borders), `divider`=white8%; dividers recede | **S2** |
| Batch | Red families on live tree | `FF2D20` lens prism (`active_destination_lens.dart:404`) + intenseRed token (`core/theme/pandly_colors.dart:21`) · `E6533C` cursor/token (:24) · `FF453A` chips/GIF/dot/pull-pill (`feed_category_chips.dart:26`, `profile_status_header.dart:306`, `glass_icon_button.dart:235`, `home_screen.dart:286-302`) · `FF5B37`/`FF8843` bloom duo (`glass_icon_button.dart:131,136`) · `FF2D55` gender default/media accent (`profile_status_header.dart:17`, overlay `:750`) | Token triad already exists: E6533C/FF6A4D/C63D2F (:24-26) | ❌ NO — 5 families where 4 tokens suffice | identity=E6533C, active=FF6A4D, pressed=C63D2F, alert=FF453A; delete FF2D20/FF5B37/FF8843/FF2D55 usages | **S2** |
| Batch | Gutter vs dock inset | Content column 12 (`home_screen.dart:195-197` ← `core/theme/pandly_spacing.dart:12`) vs dock l/r 16 (`pandly_adaptive_dock.dart:149-150`) | Chat/explore/profile screens already 16 (audit §6.2) | ❌ NO — dock hangs 4px proud on every frame | pageHorizontalPadding 12→16 | **S2** |
| Batch | Border-weight canon violations (live) | 0.8: PremiumGlassSurface border (`premium_glass_surface.dart:109`), GlassIconButton rest (`glass_icon_button.dart:176`), GIF badge, filter-unselected (`popular_posts_section.dart:246`) · 0.9: stacked ring, FREE TIER, room type badge (`popular_posts_section.dart:635-region`) · animated WIDTH 0.8+0.6·bloom causes sub-pixel crawl (`glass_icon_button.dart:176`) | Canon {1.0 rest, 1.2 emphasized, 2.0 identity}; 1.2 correctly used on selected filter/deck/rings | ❌ NO | Kill 0.8/0.9→1.0; animate color, never width | **S2** |

---

# SUMMARY A — S1 FIXES (ship-blockers)

| # | Fix | Before → After | Site |
|---|---|---|---|
| A1 | Overflow-pill counter gains M branch (single shared `formatCompactCount`) | `_fmt`: `≥1000 → K only` rendering "+1500K"-class strings → `≥1M → x.xM / xM`, else K, matching `ReactionPill._formatCount` semantics | `post_footer.dart:301-307` |

*(No other S1 survives W-filtering on the live surface: Pixel Craft's #1 opaque-black shadow targeted the orphaned `pandly_bottom_navigation.dart` (W8) — the live lens shadow already complies (CERTIFIED, §1). Token-system merge (old #2) is epic UX-001, not a component pixel fix.)*

# SUMMARY B — S2 (noticeable)

| # | Fix | Before → After | Site |
|---|---|---|---|
| B1 | Chats tab filled-when-selected | `activeIcon: chat_bubble_outline_rounded` → `Icons.chat_bubble_rounded` | `home_screen.dart:65` |
| B2 | Single icon source for lens; fix Profile outline-in-lens | hardcoded `_getIconForIndex` (returns `person_outline_rounded` for selected index 4; ignores `widget.icon`) → render `destinations[currentIndex].activeIcon`; delete dead param | `active_destination_lens.dart:225-239,306` + `pandly_adaptive_dock.dart:223` |
| B3 | Surprise-deck nested radii | inner r16 / pill 52×14 under r20+pad5 → innerR 15 (=20−5), pill dims derived from inset (+ debug assert in clipper) | `pandly_surprise_cards_deck.dart:290,347-351` |
| B4 | Avatar ring/geometry canon | 42dp circle-no-ring vs 42dp squircle-w1.2 vs 20dp-w0.9 vs 82dp-w1.2 → squircle everywhere; ringWidth=clamp(size·0.03,1.0,2.0); stacked ≥1.0 | `post_header.dart:41`, `profile_status_header.dart:57-68`, `popular_circles_section.dart:575-583`, overlay `:1062-1077` |
| B5 | Gender-glyph baseline & size unity | 12.5/h1.0 box-centered gap4 vs 12.0 bold/h1.0+dual-shadow gap3 → baseline-aligned Row, 12.5 both, gap 4, no height:1.0 | `post_header.dart:85-96` + `profile_status_header.dart:110-131` |
| B6 | Emoji sheet joins squircle language | plain circular top r30 (+ lying doc comment) → `PandlySquircleBorder.vertical(top:30)` modal exponent | `emoji_picker_sheet.dart:7-8,21` |
| B7 | Hairline/divider token split | whites {10,12,12,14,20}% → borders 12%, divider 8% | sites in §13 row 1 |
| B8 | Red-family collapse | 5 live families → token triad + FF453A alert | sites in §13 row 2 |
| B9 | Home gutter aligns with dock | 12 → 16 | `core/theme/pandly_spacing.dart:12` |
| B10 | ControlCenter stops refracting nothing | inner LiquidGlassView over flat scrim (13 surfaces open) → sample meaningful backdrop or drop inner view | `attachment_control_center_overlay.dart:101-108` |
| B11 | `PremiumGlassSurface` default radius betrays canon | default 17.0 (core-token value) → 20.0 (`PandlyRadius.standard`) pending UX-001 | `premium_glass_surface.dart:17` |
| B12 | Sub-24dp touch targets get slop expansion | ver-comentarios ~16-20h, more_horiz ~32×40, reaction cluster → GlassIconButton 44dp-slop pattern (mechanism already in-repo) | `top_comments_card.dart:55-70`, `post_header.dart:115-126`, `post_footer.dart:319,374` |
| B13 | Space-hero sticker reborn on system | hand-built strokeWidth 12@fs30 (0.20/side, no keyline/gloss) → `PandlyStickerPresets.pandlyRed(fontSize:30)` | `space_rive_hero.dart:62-84` |

# SUMMARY C — CERTIFIED_CRAFT register (verified GOOD — must NOT change; feeds Master Audit Q20)

| # | Certified property | Evidence | Guard |
|---|---|---|---|
| C1 | Lens shadow alpha discipline (≤39% black scaled by expandFactor + ≤14% white bloom) | `active_destination_lens.dart:368-377` | Do NOT port the dead widget's opaque shadow here; finding retired (W8/X-11) |
| C2 | Lens X-formula derived from layout truth incl. live 420 cap | `active_destination_lens.dart:170-175` ↔ `pandly_adaptive_dock.dart:148-157,174` | Never hardcode a second width constant |
| C3 | Superellipse exponent ladder 3.5→4.8 + exponent-derived control points | `pandly_geometry.dart:30-35,67-68` | Protect; extend, never fork |
| C4 | Clamp `r=min(r,w/2,h/2)` silently produces concentric ControlCenter avatar (37=41−4) | `pandly_geometry.dart:61` + overlay `:1062-1083` | Keep clamp; annotate before refactors |
| C5 | Sticker stroke proportionality ×0.18/keyline .025/inner .012 — EXACT on pandlyRed, coralLuminous, warmIvory, carbonBlack (+lilac border) | `pandly_sticker_presets.dart:21-23,51-53,76-78,101-103,144-146` | Lock as reference implementation; normalize the two 0.17 rogues toward it (don't dilute it) |
| C6 | ReactionPill formatter with M branch + 1-decimal-below-10 | `reaction_pill.dart:131-141` | Make it THE shared formatter; don't regress during B-A1 unification |
| C7 | ReactionPill h26 geometry + Lottie optical centering | `reaction_pill.dart:63-99` | Freeze recipe |
| C8 | Personal-pill isolation row (can't evict circular actions) | `post_footer.dart:220-239` | Keep ownership boundary |
| C9 | PremiumGlassSurface physical stack order: shadow→squircle border→TL-BR sheen→top specular line last | `premium_glass_surface.dart:151-195` | Order sacred; sheen stop-3 α50 nit (→α28) tracked separately as S3 |
| C10 | TopCommentsCard quiet-glass construction (fill+border, zero blur, no nested radii) | `top_comments_card.dart:31-41` | Keep cheap-by-design |
| C11 | BannerCarousel: fraction 0.88 + continuous smoothstep scale 0.94→1.0 + r22 squircle family | `banner_carousel.dart:37,84-103` | Freeze motion-independent geometry |
| C12 | PostImageGrid internal consistency (gap 6 / r18 squares) + cover/vertical r22 continuity | `post_image_grid.dart:24-25,83-88`, `post_single_images.dart:30-34,117-121` | Freeze |
| C13 | Emoji sheet grid gutters (16/4/16/24, spacing 10², cells 44) | `emoji_picker_sheet.dart:57-77` | Freeze gutters even when corners change (B6) |
| C14 | FeedTabs measurement-driven underline (GlobalKey centers) | `pandly_feed_tabs.dart:68-90,141-153` | This is the canonical pattern — reuse for dock §1 row 3 |
| C15 | GlassIconButton 44dp slop expansion mechanism | `glass_icon_button.dart:213-218` | Template for UX-016; do not resize visuals instead |
| C16 | Dock morph ladder 64/68/100 ↔ r27/r31 single spring | `pandly_adaptive_dock.dart:115-130,158-176` | Freeze pairs |
| C17 | Presence dot squircle at 7dp + disciplined glow | `profile_status_header.dart:138-153` | Proof the geometry system scales down — keep |
| C18 | ProfileStatusHeader toolbar alignment & rest symmetry (tilt gated by bloom) | `profile_status_header.dart:179-206`, `glass_icon_button.dart:190` | Alignment frozen; icon-weight fix is B-batch only |

---

*Ledger closes: 60 measured rows · 18 certifications · 1 live S1 · 13 S2 · S3s queued inline. Dead-code findings (opaque shadow, X-vs-410 formula, quick_action dot dialects, explore lowercase-k formatter) formally quarantined — they edit ghosts and are excluded from ship-order.*
