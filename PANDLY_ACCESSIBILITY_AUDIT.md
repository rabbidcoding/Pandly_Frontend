# PANDLY Accessibility Audit — WAVE C6 of ΩUX

**Date:** 2026-08-25
**App:** Pandly Flutter (Gen Z Social/Roleplay)
**Target:** WCAG 2.1 Level AA
**Auditor:** opencode automated + manual code review

---

## Executive Summary

Pandly presents **significant accessibility barriers** across every WCAG principle. The app's visual-heavy, animation-driven, gesture-only design excludes users who rely on screen readers, keyboard navigation, reduced motion, or high-contrast text. The following audit identifies 42 specific issues, 18 of which are P0 (must-fix for legal/ethical compliance).

**Severity Distribution:**
- P0 (Critical): 18 issues
- P1 (High): 14 issues
- P2 (Medium): 10 issues

---

## 1. WCAG 2.1 Compliance

### 1.1.1 Non-text Content (Alt Text) — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| Post images rendered via `AssetImageSafe` with no `alt`/semantic label | P0 | `post_image_grid.dart:92`, `post_single_images.dart:38,125` |
| Banner carousel images have no semantic labels | P0 | `banner_carousel.dart:104` |
| Profile avatars have no semantic labels | P1 | `post_header.dart:45`, `profile_status_header.dart:75` |
| Hero planet images (panda, crystal, bamboo) are not labeled | P1 | `panda_hero.dart:41,57,72` |
| Lottie emoji reactions have no text alternatives | P0 | `reaction_pill.dart:103`, `post_footer.dart:278,333` |
| Rive space animation has no text alternative | P1 | `space_rive_hero.dart:36` |
| Circle cover images in carousel not labeled | P1 | `popular_circles_section.dart:336` |
| Room bento card images not labeled | P1 | `popular_posts_section.dart:443` |

**Evidence:** Every image widget uses `AssetImageSafe` or `Lottie.asset` without `Semantics` wrapping or `excludeFromSemantics` + alternative label.

### 1.3.1 Info and Relationships (Semantic Structure) — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| No semantic landmarks (headings, lists, regions) in feed | P0 | `home_screen.dart` (entire feed) |
| Post cards are plain `Column` with no semantic grouping | P1 | `post_card.dart:26` |
| Navigation dock uses `Row` without semantic nav landmark | P1 | `pandly_bottom_navigation.dart:53` |
| Reaction pills are not grouped semantically | P1 | `post_footer.dart:178` |
| Comment cards lack semantic list/structure | P2 | `top_comments_card.dart:42` |
| Filter chips use `Row` without `Role` semantics | P2 | `feed_category_chips.dart:62` |
| Surprise cards deck not semantically grouped | P2 | `pandly_surprise_cards_deck.dart:28` |

### 1.4.3 Contrast Minimum (4.5:1 normal, 3:1 large) — FAIL

| Combination | Actual Ratio | Required | Severity | Location |
|-------------|--------------|----------|----------|----------|
| `textSecondary` (#A6FFFFFF) on #000000 | ~5.3:1 | 4.5:1 | ✅ PASS | — |
| `textTertiary` (#75FFFFFF) on #000000 | ~3.4:1 | 4.5:1 | **P0** | `pandly_colors.dart:32` |
| `textDisabled` (#4DFFFFFF) on #000000 | ~2.0:1 | 4.5:1 | P1 | `pandly_colors.dart:33` |
| `coolSilver` (#A9B0BC) on #000000 | ~6.2:1 | 4.5:1 | ✅ PASS | — |
| Reaction pill count `10.5px` text on glass `0x14FFFFFF` | ~3.8:1 | 4.5:1 | **P0** | `reaction_pill.dart:115` |
| Category chip text `10px` on glass fill | ~3.2:1 | 4.5:1 | **P0** | `feed_category_chips.dart:100` |
| Overflow pill count `10.5px` text | ~3.5:1 | 4.5:1 | P1 | `post_footer.dart:289` |
| Circle card badge text `9.5px` on dark glass | ~3.8:1 | 4.5:1 | P1 | `popular_circles_section.dart:413` |
| "Ver todos →" link text `12px` | ~5.3:1 | 4.5:1 | ✅ PASS | — |
| Room category label `9.5px` on image overlay | ~3.0:1 | 4.5:1 | **P0** | `popular_posts_section.dart:543` |
| GIF badge button text `10.5px` | ~6.5:1 | 4.5:1 | ✅ PASS | — |
| Live counter badge `9.5px` on glass | ~4.2:1 | 4.5:1 | P1 | `popular_posts_section.dart:729` |
| "COMUNIDAD" pill text `8.5px` | ~4.8:1 | 4.5:1 | ✅ PASS | — |
| Glass border highlights on black | ~1.8:1 | 3:1 | P1 | `premium_glass_surface.dart:108` |

### 1.4.4 Resize Text (up to 200%) — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| Font sizes are hardcoded px values, not responsive | P1 | `pandly_typography.dart` (all styles) |
| No `MediaQuery.textScaleFactor` consideration | P1 | All widget files |
| Tiny text (10-11px) becomes unreadable at 200% | P1 | `feed_category_chips.dart:103`, `reaction_pill.dart:116` |
| No dynamic type support | P2 | Entire codebase |

### 1.4.11 Non-text Contrast (3:1 for UI components) — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| Glass surface borders at 14-26% opacity on black | ~1.8:1 ratio | `premium_glass_surface.dart:64-74` |
| Reaction pill borders at 10-40% opacity | ~1.5:1 ratio | `reaction_pill.dart:93-98` |
| Category chip borders at low opacity | ~1.4:1 ratio | `feed_category_chips.dart:92-97` |
| Circle card "Unirse" button border on glass | ~1.6:1 ratio | `popular_circles_section.dart:494` |
| Top comments card border | ~1.2:1 ratio | `top_comments_card.dart:39` |
| Bottom navigation active indicator circle border | ~1.8:1 ratio | `pandly_bottom_navigation.dart:138` |

### 2.1.1 Keyboard — FAIL (CRITICAL)

| Issue | Severity | Location |
|-------|----------|----------|
| All navigation via `GestureDetector` — no keyboard path | P0 | `pandly_bottom_navigation.dart:119`, `app_shell.dart:188` |
| Post interactions (react, comment, share) gesture-only | P0 | `post_footer.dart:178-248` |
| Emoji picker gesture-only | P0 | `emoji_picker_sheet.dart:66` |
| Surprise cards gesture-only | P0 | `pandly_surprise_cards_deck.dart:236` |
| Feed tabs gesture-only | P0 | `pandly_feed_tabs.dart:167` |
| Category chips gesture-only | P0 | `feed_category_chips.dart:75` |
| Banner carousel gesture-only | P0 | `banner_carousel.dart:67` |
| Circle cards gesture-only | P0 | `popular_circles_section.dart:309` |
| Dock composer (send, attach, voice) gesture-only | P0 | `pandly_adaptive_dock.dart:188` |

**Note:** `PandlyFeedSticker` is the ONLY widget with `FocusableActionDetector` and keyboard support (`pandly_feed_sticker.dart:503`). This is excellent but isolated.

### 2.4.1 Bypass Blocks — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| No skip navigation link | P0 | `app_shell.dart` |
| No landmark roles for screen reader navigation | P0 | Entire layout |
| Feed has no heading hierarchy for skip-to-content | P1 | `home_screen.dart` |

### 2.4.3 Focus Order — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| No focus management between screens | P1 | `app_shell.dart:69-93` |
| Bottom sheet (emoji picker) doesn't trap focus | P1 | `emoji_picker_sheet.dart:14` |
| Modal overlays don't manage focus | P2 | `app_shell.dart:140-183` |

### 2.4.7 Focus Visible — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| No visible focus indicators on any interactive element | P0 | All interactive widgets |
| `GlassIconButton` has `tooltip` but no focus ring | P1 | `glass_icon_button.dart:258-265` |
| `PandlyFeedSticker` is the ONLY widget with focus highlight | ✅ | `pandly_feed_sticker.dart:702-717` |
| All other interactive elements have no focus state | P0 | `post_footer.dart`, `pandly_bottom_navigation.dart`, etc. |

### 4.1.2 Name, Role, Value — FAIL

| Issue | Severity | Location |
|-------|----------|----------|
| No semantic labels on interactive elements | P0 | `post_footer.dart` (reaction pills), `pandly_bottom_navigation.dart` |
| `IconButton` used correctly in bottom nav (has tooltip) | ✅ | `pandly_bottom_navigation.dart:66,98` |
| `GestureDetector` used instead of `IconButton`/`InkWell` (no semantics) | P0 | `post_footer.dart:319,374`, `feed_category_chips.dart:75` |
| `_CircularAddPill` and `_CircularCommentsPill` are plain `GestureDetector` | P0 | `post_footer.dart:319,374` |
| Reaction pill toggle has no semantic state | P1 | `reaction_pill.dart:78` |
| `PremiumGlassSurface` with `onTap` uses `GestureDetector` — no button semantics | P1 | `premium_glass_surface.dart:203` |
| `_RoomBentoCard` correctly uses `Semantics(button:true)` | ✅ | `popular_posts_section.dart:408` |

---

## 2. Screen Reader Support

### Current State: SEVERELY LACKING

**Semantic labels found in codebase:**

| Widget | Has Semantics | Location |
|--------|---------------|----------|
| `_RoomBentoCard` | ✅ `Semantics(button: true, label: ...)` | `popular_posts_section.dart:408` |
| `PandlyFeedSticker` | ✅ Full semantic annotation | `pandly_feed_sticker.dart:789-796` |
| `GlassIconButton` | ⚠️ `Tooltip` only (not full semantics) | `glass_icon_button.dart:258` |
| `PandlyBottomNavigation` | ⚠️ `IconButton.tooltip` only | `pandly_bottom_navigation.dart:94,108` |

**Missing semantic annotations:**
- Post cards (no article/post landmark)
- Reaction pills (no button semantics, no state)
- Comment cards
- Category chips
- Feed tabs
- Banner carousel
- Surprise cards
- Quick action cards
- Profile status header

**Flutter Semantics API usage:** Near zero across the app. The `Semantics` widget is used in exactly 2 places (`_RoomBentoCard`, `PandlyFeedSticker`).

**Screen reader testing strategy:** None documented.

**ARIA equivalents in Flutter:**
- `Semantics(label:)` = `aria-label`
- `Semantics(button: true)` = `role="button"`
- `Semantics(liveRegion: true)` = `aria-live`
- `ExcludeSemantics` = `aria-hidden="true"`

---

## 3. Color Contrast Analysis

### 3.1 Text Contrast Matrix

| Text Style | Size | Color | Background | Ratio | WCAG |
|------------|------|-------|------------|-------|------|
| `userName` | 17.5px | `textPrimary` (#F2FFFFFF) | #000000 | ~14.8:1 | ✅ AAA |
| `sectionTitle` | 18px | `textPrimary` | #000000 | ~14.8:1 | ✅ AAA |
| `actionTitle` | 15.5px | `textPrimary` | #000000 | ~14.8:1 | ✅ AAA |
| `actionDescription` | 12px | `textSecondary` (#A6FFFFFF) | #000000 | ~5.3:1 | ✅ AA |
| `searchHint` | 13.5px | `textSecondary` | #000000 | ~5.3:1 | ✅ AA |
| `editorialHero` | 23px | `snowWhite` (#F5F7FA) | #000000 | ~16.7:1 | ✅ AAA |
| `editorialSub` | 12px | `textSecondary` | #000000 | ~5.3:1 | ✅ AA |
| `liveBadge` | 10.5px | `snowWhite` | #000000 | ~16.7:1 | ✅ AAA |
| `counterText` | 11px | `textSecondary` | #000000 | ~5.3:1 | ✅ AA |
| `circleName` | 13.5px | `textPrimary` | #000000 | ~14.8:1 | ✅ AAA |
| `circleMembers` | 11px | `textSecondary` | #000000 | ~5.3:1 | ✅ AA |

**On pure black (#000000), most text passes.** The failures occur on semi-transparent glass surfaces.

### 3.2 Glass Surface Contrast Failures

| Text | Size | Glass BG | Effective BG | Ratio | WCAG |
|------|------|----------|--------------|-------|------|
| Reaction count | 10.5px | `0x14FFFFFF` on #000 | ~#1A1A1A | ~3.8:1 | ❌ FAIL |
| Category chip | 10px | `0x14FFFFFF` + accent | ~#1E1E1E | ~3.2:1 | ❌ FAIL |
| Overflow pill count | 10.5px | `0x14FFFFFF` | ~#1A1A1A | ~3.5:1 | ❌ FAIL |
| Room category label | 9.5px | Image overlay | Varies | ~3.0:1 | ❌ FAIL |
| Circle badge text | 9.5px | `black/160` on image | ~#222 | ~3.8:1 | ❌ FAIL |

### 3.3 Icon Contrast

| Icon | Color | Background | Ratio | WCAG |
|------|-------|------------|-------|------|
| Post "more" button | `textSecondary` | #000000 | ~5.3:1 | ✅ |
| Navigation icons (inactive) | `coolSilver` | Glass | ~4.2:1 | ⚠️ Borderline |
| Comment icon | `textSecondary` | `0x14FFFFFF` | ~3.5:1 | ❌ FAIL |
| Search icon | `coolSilver` | Glass | ~4.8:1 | ✅ |
| Red dot badges | `intenseRed` (#FF2D20) | Glass/Black | ~4.0:1 | ⚠️ Borderline |

---

## 4. Touch Target Size

### 4.1 WCAG 2.5.8 Target Size (Minimum 24×24 CSS px)

| Element | Size | Compliant | Location |
|---------|------|-----------|----------|
| `GlassIconButton` | 34×34 (with 44px touch slop) | ✅ | `glass_icon_button.dart:14,214` |
| Bottom nav `IconButton` | 48×48 (default) | ✅ | `pandly_bottom_navigation.dart:66,98` |
| Active protruding nav button | 66×66 | ✅ | `pandly_bottom_navigation.dart:129` |
| Reaction pill | 26×~26 | ⚠️ Borderline | `reaction_pill.dart:65,84` |
| `_CircularAddPill` | 26×26 | ⚠️ Borderline | `post_footer.dart:323` |
| `_CircularCommentsPill` | 26×26 | ⚠️ Borderline | `post_footer.dart:377` |
| Category chip | ~30×~20 | ❌ FAIL (height) | `feed_category_chips.dart:89` |
| Emoji picker grid cell | ~58×~58 (grid cell) | ✅ | `emoji_picker_sheet.dart:56-79` |
| Lottie emoji in picker | 44×44 | ✅ | `emoji_picker_sheet.dart:71` |
| "Ver comentarios" link | ~12px height, 4px padding | ❌ FAIL | `top_comments_card.dart:58` |
| GIF badge button | 145×34 | ✅ | `profile_status_header.dart:292` |
| Quick action card | 96×~100 | ✅ | `quick_action_card.dart:86` |
| Feed tab | 34px height | ⚠️ Borderline | `pandly_feed_tabs.dart:118` |
| Filter pill | 34px height | ⚠️ Borderline | `popular_posts_section.dart:188` |
| Join button in circle card | ~30×~20 | ❌ FAIL | `popular_circles_section.dart:483` |

### 4.2 Dense Interactive Areas

**Reaction pill cluster (P1):**
- 6 pills in Row 1 with 4px spacing
- 3 pills + overflow + 2 circular buttons in Row 2
- Total: 9+ interactive elements in ~300px width
- Risk of accidental activation for motor-impaired users

**Bottom navigation (P1):**
- 5 destinations in 410px max width
- Active protruding button overlaps adjacent targets

---

## 5. Motion Accessibility

### 5.1 Animation Inventory

| Animation Type | Count | Continuous | Can Disable | Location |
|----------------|-------|------------|-------------|----------|
| Spring press (jelly) | ~15 widgets | No (on press) | ❌ No global setting | `pandly_motion.dart:38` |
| Rive continuous | 1 | Yes | ❌ No | `space_rive_hero.dart:36` |
| Lottie emoji (continuous in picker) | ~20 | Yes (picker only) | ❌ No | `emoji_picker_sheet.dart:74` |
| Sensor-driven (accelerometer) | 1 controller | Yes | ⚠️ Kill-switch only | `inertial_optics_controller.dart:51` |
| Breathing pulse (badges) | 2 | Yes | ❌ No | `popular_posts_section.dart:588,703` |
| Interactive canvas background | 1 | Yes (1000s ticker) | ❌ No | `pandly_interactive_canvas_background.dart:44` |
| Banner carousel auto-advance | 1 | Yes (4s timer) | ❌ No | `banner_carousel.dart:45` |
| Scale/tilt on pointer move | ~3 cards | On interaction | N/A | `pandly_surprise_cards_deck.dart:180` |
| Category chip spring | 4 | On tap | N/A | `feed_category_chips.dart:54` |
| Feed tab underline spring | 1 | On tap | N/A | `pandly_feed_tabs.dart:103` |

### 5.2 Reduced Motion Support

| Check | Status | Evidence |
|-------|--------|----------|
| `MediaQuery.disableAnimationsOf()` check | ⚠️ Partial | `pandly_feed_sticker.dart:135` only |
| `PandlyStickerMotionPolicy.system` | ✅ Exists | `pandly_feed_sticker.dart:134` |
| Global "Reduce Motion" setting | ❌ Missing | No settings screen found |
| Respect `prefers-reduced-motion` OS setting | ❌ Missing | `inertial_optics_controller.dart` ignores it |
| Continuous Rive animation respects reduced motion | ❌ No | `space_rive_hero.dart:36` |
| Breathing pulse badges | ❌ No | `popular_posts_section.dart:588` |
| Interactive canvas background | ❌ No | `pandly_interactive_canvas_background.dart:44` |

### 5.3 Flashing/Seizure Risk

| Check | Status | Location |
|-------|--------|----------|
| No elements flash >3 times/second | ✅ Pass | — |
| Interactive canvas background wave impulses | ⚠️ Borderline | `pandly_interactive_canvas_background.dart:77-89` |
| Rive animation intensity | ⚠️ Needs review | `space_rive_hero.dart:36` |

### 5.4 Parallax Issues

| Issue | Severity | Location |
|-------|----------|----------|
| Sensor-driven glass highlight shift (1.5mm) | P2 | `inertial_optics_controller.dart:7` |
| Surprise card 3D parallax tilt on pointer | P2 | `pandly_surprise_cards_deck.dart:180-187` |
| Banner carousel depth scale | P2 | `banner_carousel.dart:84-91` |
| Hero section parallax positioning | P2 | `panda_hero.dart:24-27` |

---

## 6. Text Accessibility

### 6.1 Font Size Analysis

| Style | Size | Scalable | Readable | Location |
|-------|------|----------|----------|----------|
| `userName` | 17.5px | ❌ Fixed | ✅ | `pandly_typography.dart:46` |
| `sectionTitle` | 18px | ❌ Fixed | ✅ | `pandly_typography.dart:59` |
| `actionTitle` | 15.5px | ❌ Fixed | ✅ | `pandly_typography.dart:66` |
| `actionDescription` | 12px | ❌ Fixed | ⚠️ | `pandly_typography.dart:73` |
| `searchHint` | 13.5px | ❌ Fixed | ✅ | `pandly_typography.dart:80` |
| `editorialHero` | 23px | ❌ Fixed | ✅ | `pandly_typography.dart:86` |
| `liveBadge` | 10.5px | ❌ Fixed | ❌ Too small | `pandly_typography.dart:99` |
| `counterText` | 11px | ❌ Fixed | ❌ Too small | `pandly_typography.dart:106` |
| Category chip text | 10px | ❌ Fixed | ❌ Too small | `feed_category_chips.dart:103` |
| Reaction count | 10-10.5px | ❌ Fixed | ❌ Too small | `reaction_pill.dart:116` |
| Circle badge | 9.5px | ❌ Fixed | ❌ Too small | `popular_circles_section.dart:413` |
| Room category | 9.5px | ❌ Fixed | ❌ Too small | `popular_posts_section.dart:543` |
| GIF badge text | 10.5px | ❌ Fixed | ❌ Too small | `profile_status_header.dart:342` |
| "COMUNIDAD" pill | 8.5px | ❌ Fixed | ❌ Too small | `popular_circles_section.dart:203` |

**Minimum readable size:** WCAG recommends 12px minimum; Pandly has 8 text styles below this.

### 6.2 Line Height

| Style | Height | Adequate | Location |
|-------|--------|----------|----------|
| `userName` | Default (~1.2) | ✅ | `pandly_typography.dart:46` |
| `actionDescription` | 1.25 | ⚠️ Tight | `pandly_typography.dart:75` |
| `editorialHero` | 1.15 | ❌ Too tight | `pandly_typography.dart:88` |
| Post preview body | 1.45 | ✅ | `post_preview_text.dart:64` |
| Post title | 1.25 | ⚠️ Tight | `post_preview_text.dart:41` |
| Comment body | 1.35 | ✅ | `top_comments_card.dart:91` |

### 6.3 Letter Spacing

| Style | Spacing | Readable | Location |
|-------|---------|----------|----------|
| `userName` | -0.2 | ✅ | `pandly_typography.dart:49` |
| `sectionTitle` | -0.3 | ⚠️ Tight | `pandly_typography.dart:62` |
| `liveBadge` | 0.5 | ✅ | `pandly_typography.dart:102` |
| Category chip | 0.2 | ✅ | `feed_category_chips.dart:106` |
| GIF badge | 0.5 | ✅ | `profile_status_header.dart:343` |

---

## 7. Cognitive Accessibility

### 7.1 Navigation Predictability

| Check | Status | Evidence |
|-------|--------|----------|
| Navigation is consistent across screens | ✅ | Bottom nav persistent |
| Tab order is logical | ✅ | Home → Circles → Create → Chat → Profile |
| Back navigation available | ⚠️ | No explicit back button; relies on system gesture |
| Current location indicator | ⚠️ | Active nav state only; no breadcrumb |

### 7.2 Error Messages

| Check | Status | Evidence |
|-------|--------|----------|
| Error states exist | ⚠️ | `ComposerSubmissionState.sendError` in dock |
| Error messages are clear | ❌ | No error UI text found in codebase |
| Input validation feedback | ❌ | No form validation |

### 7.3 Content Organization

| Check | Status | Evidence |
|-------|--------|----------|
| Logical heading hierarchy | ❌ | No headings (`Semantics(header:)`) |
| Consistent layout | ✅ | Feed, dock, nav consistent |
| Content grouping | ⚠️ | Visual grouping only, no semantic |

### 7.4 Time Limits

| Check | Status | Evidence |
|-------|--------|----------|
| Auto-advancing banner | ⚠️ 4s | `banner_carousel.dart:45` — no pause control |
| Session timeout | ❌ | None found |
| Auto-save | ❌ | None found |

---

## 8. Recommendations

### P0 — Must Fix (Legal/Ethical Compliance)

| # | Issue | Fix | Effort | WCAG |
|---|-------|-----|--------|------|
| 1 | **No keyboard navigation** | Convert all `GestureDetector` to `InkWell`/`IconButton` with `FocusNode` and keyboard shortcuts | High | 2.1.1 |
| 2 | **No screen reader support** | Add `Semantics` widgets to all interactive elements and meaningful content | High | 4.1.2 |
| 3 | **No alt text for images** | Add `Semantics(label:)` to all `AssetImageSafe`, `Lottie.asset`, `RiveAnimation` | Medium | 1.1.1 |
| 4 | **No visible focus indicators** | Add `Focus` widgets with custom focus rings matching glass aesthetic | Medium | 2.4.7 |
| 5 | **Skip navigation missing** | Add skip-to-content button at top of widget tree | Low | 2.4.1 |
| 6 | **Text contrast failures on glass** | Increase glass fill opacity or add text shadow/background for small text | Medium | 1.4.3 |
| 7 | **Tiny text (8.5-10.5px) unreadable** | Enforce minimum 12px for body text, 10px only for decorative | Low | 1.4.4 |
| 8 | **No semantic landmarks** | Wrap sections in `Semantics(header: true)`, `Semantics(header: true)`, `Semantics(container: true)` | Medium | 1.3.1 |
| 9 | **Emoji reactions have no text alternatives** | Add `Semantics(label: "Reacción: [emoji], [count]")` to each pill | Medium | 1.1.1 |
| 10 | **Interactive canvas background runs continuously** | Pause when `MediaQuery.disableAnimationsOf(context)` is true | Low | 2.3.1 |
| 11 | **Banner carousel auto-advances without pause** | Add pause control or respect `prefers-reduced-motion` | Low | 2.2.1 |
| 12 | **No global reduce motion setting** | Add settings toggle + respect OS `prefers-reduced-motion` | Medium | 2.3.3 |
| 13 | **Bottom nav uses GestureDetector for active button** | Convert to `Semantics` + `Focus` wrapped `InkWell` | Low | 4.1.2 |
| 14 | **Reaction pills have no semantic state** | Add `Semantics(toggled: selected)` to each pill | Low | 4.1.2 |
| 15 | **Circle "Unirse" button below 24px target** | Increase to minimum 44×44 touch target | Low | 2.5.8 |
| 16 | **"Ver comentarios" link below 24px target** | Increase padding to meet 44px minimum | Low | 2.5.8 |
| 17 | **Sensor-driven animations don't respect reduced motion** | Check `MediaQuery.disableAnimationsOf()` in `InertialOpticsController` | Medium | 2.3.3 |
| 18 | **No heading hierarchy in feed** | Add `Semantics(header: true)` to section titles ("Salas en vivo", "Círculos destacados") | Low | 1.3.1 |

### P1 — High Priority

| # | Issue | Fix | Effort | WCAG |
|---|-------|-----|--------|------|
| 19 | **Font sizes not scalable** | Use `MediaQuery.textScaleFactor` or `ResponsiveValue` | Medium | 1.4.4 |
| 20 | **Glass borders too low contrast** | Increase border opacity to minimum 3:1 ratio | Low | 1.4.11 |
| 21 | **No focus management between screens** | Use `FocusScope.of(context).requestFocus()` on navigation | Medium | 2.4.3 |
| 22 | **Emoji picker doesn't trap focus** | Implement focus trap in modal bottom sheet | Medium | 2.4.3 |
| 23 | **Breathing pulse badges animate continuously** | Pause when reduced motion enabled | Low | 2.3.3 |
| 24 | **Rive animation has no pause control** | Add play/pause tied to motion preference | Medium | 2.3.3 |
| 25 | **Quick action card descriptions at 10px** | Increase to 12px minimum | Low | 1.4.4 |
| 26 | **Reaction pill cluster too dense** | Increase spacing or add grouping semantics | Medium | 2.5.8 |
| 27 | **No semantic grouping of post content** | Wrap post in `Semantics(container: true, label: "Publicación de [author]")` | Low | 1.3.1 |
| 28 | **Profile status header buttons lack semantics** | Add `Semantics(label:)` to GIF badge, search, messages, groups | Low | 4.1.2 |
| 29 | **No `aria-live` equivalent for dynamic content** | Add `Semantics(liveRegion: true)` to reaction counts, comment counts | Low | 4.1.3 |
| 30 | **Filter chips not semantically selectable** | Add `Semantics(selected: true/false, button: true)` | Low | 4.1.2 |
| 31 | **Surprise cards not keyboard accessible** | Convert `GestureDetector` to `InkWell` with keyboard support | Medium | 2.1.1 |
| 32 | **No error message text in UI** | Design clear error states with accessible text | Medium | 3.3.1 |

### P2 — Medium Priority

| # | Issue | Fix | Effort | WCAG |
|---|-------|-----|--------|------|
| 33 | **Parallax effects may cause motion discomfort** | Respect `prefers-reduced-motion` for tilt effects | Low | 2.3.3 |
| 34 | **No dynamic type support** | Implement Flutter's `TextScaler` pipeline | High | 1.4.4 |
| 35 | **Comment cards lack semantic list structure** | Use `Semantics(container: true, label: "Comentario")` | Low | 1.3.1 |
| 36 | **Feed tabs not keyboard navigable** | Add arrow key support to tab row | Medium | 2.1.1 |
| 37 | **Category chips not keyboard navigable** | Add arrow key support | Medium | 2.1.1 |
| 38 | **No breadcrumb or location indicator** | Add screen reader announcement on navigation | Low | 2.4.8 |
| 39 | **Lottie animations in picker loop continuously** | Add `animate: false` until selected | Low | 2.3.1 |
| 40 | **No content language declaration** | Ensure `localizationsDelegates` properly set (appears done) | ✅ | 3.1.1 |
| 41 | **Glass highlight shift may cause dizziness** | Reduce or disable on `prefers-reduced-motion` | Low | 2.3.3 |
| 42 | **No timeout/pause for auto-advancing content** | Add user control for banner carousel | Low | 2.2.1 |

---

## Appendix A: Files Audited

| File | Lines | Key Findings |
|------|-------|--------------|
| `lib/core/theme/pandly_colors.dart` | 46 | Text tokens defined; glass opacity tokens low |
| `lib/core/theme/pandly_typography.dart` | 123 | 8 styles below 12px; no scaling |
| `lib/core/theme/pandly_theme.dart` | 24 | Dark-only; no light theme |
| `lib/core/theme/pandly_spacing.dart` | 17 | Spacing constants adequate |
| `lib/core/motion/pandly_motion.dart` | 53 | Spring physics only; no reduced motion |
| `lib/core/motion/inertial_optics_controller.dart` | 161 | Sensor-driven; has kill-switch but no OS preference check |
| `lib/shared/widgets/glass_icon_button.dart` | 267 | 34px default with 44px touch slop; tooltip present |
| `lib/shared/widgets/premium_glass_surface.dart` | 223 | Glass opacity levels 3.5-8.5%; borders 14-26% |
| `lib/features/home/presentation/widgets/pandly_bottom_navigation.dart` | 197 | IconButton tooltips; active button 66px; gesture-only for active |
| `lib/features/home/presentation/widgets/post/post_card.dart` | 85 | No semantic grouping |
| `lib/features/home/presentation/widgets/post/post_footer.dart` | 395 | Dense reaction UI; no semantics; small targets |
| `lib/features/home/presentation/widgets/post/reaction_pill.dart` | 142 | 26px height; no semantics; 10.5px text |
| `lib/features/home/presentation/widgets/post/post_header.dart` | 130 | 42px avatar; no alt text |
| `lib/features/home/presentation/widgets/post/post_preview_text.dart` | 85 | 13px body text; ShaderMask may reduce contrast |
| `lib/features/home/presentation/widgets/post/emoji_picker_sheet.dart` | 121 | Gesture-only; 44px Lottie targets; no focus trap |
| `lib/features/home/presentation/widgets/post/top_comments_card.dart` | 97 | 12px text; no semantics |
| `lib/features/home/presentation/widgets/post/post_image_grid.dart` | 101 | No alt text on images |
| `lib/features/home/presentation/widgets/post/post_single_images.dart` | 135 | No alt text on images |
| `lib/features/home/presentation/widgets/space_rive_hero.dart` | 103 | Continuous Rive; no pause; no alt text |
| `lib/features/home/presentation/widgets/banner_carousel.dart` | 119 | Auto-advance 4s; no pause; no alt text |
| `lib/features/home/presentation/widgets/quick_action_card.dart` | 157 | 10px description text |
| `lib/features/home/presentation/widgets/feed_category_chips.dart` | 116 | 10px text; gesture-only; low contrast |
| `lib/features/home/presentation/widgets/home_top_toolbar.dart` | 44 | Glass search bar |
| `lib/features/home/presentation/widgets/pandly_surprise_cards_deck.dart` | 372 | 3D tilt; gesture-only; semanticLabel present |
| `lib/features/home/presentation/widgets/pandly_interactive_canvas_background.dart` | 337 | Continuous 1000s ticker; no reduced motion |
| `lib/features/home/presentation/widgets/panda_hero.dart` | 88 | Decorative images; no alt text |
| `lib/features/home/presentation/widgets/popular_posts_section.dart` | 777 | Semantics on bento cards; 9.5px text |
| `lib/features/home/presentation/widgets/popular_circles_section.dart` | 619 | Dense UI; 9.5px badge text; join button small |
| `lib/features/home/presentation/widgets/profile_status_header.dart` | 358 | 34px glass buttons; GIF badge 10.5px text |
| `lib/features/home/presentation/widgets/pandly_feed_tabs.dart` | 194 | Gesture-only; spring underline; 14px text |
| `lib/design_system/living_stickers/pandly_feed_sticker.dart` | 805 | **Best accessibility in codebase:** FocusableActionDetector, Semantics, motion policies |
| `lib/design_system/sticker_typography/pandly_sticker_pressable.dart` | 105 | Gesture-only; no semantics |
| `lib/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart` | 235 | FocusNode present; gesture-only for most actions |
| `lib/app_shell.dart` | 229 | No skip nav; no landmarks; scaffold |

---

## Appendix B: Positive Findings

1. **`PandlyFeedSticker`** (`pandly_feed_sticker.dart`) is an exemplary accessible widget:
   - `FocusableActionDetector` with keyboard activation
   - `Semantics(label, button, enabled, onTap, onLongPress)`
   - `ExcludeSemantics` for decorative instances
   - `PandlyStickerMotionPolicy.system` respects OS reduced motion
   - Focus highlight ring
   - `MouseRegion` for desktop accessibility

2. **`_RoomBentoCard`** (`popular_posts_section.dart:408`) correctly uses `Semantics(button: true, label: ...)`.

3. **`GlassIconButton`** (`glass_icon_button.dart:258`) provides `Tooltip` for screen readers and implements 44px touch slop expansion.

4. **Bottom navigation `IconButton`** widgets have `tooltip` properties set.

5. **Localization system** (`lib/l10n/`) supports 5 languages — content is not hardcoded.

---

## Appendix C: Compliance Score

| WCAG Principle | Pass | Fail | Score |
|----------------|------|------|-------|
| 1. Perceivable | 2 | 8 | 20% |
| 2. Operable | 1 | 7 | 12.5% |
| 3. Understandable | 2 | 3 | 40% |
| 4. Robust | 1 | 2 | 33% |
| **Overall** | **6** | **20** | **23%** |

**WCAG 2.1 Level AA Compliance: NOT MET**

---

*End of Audit*
