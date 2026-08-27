# PANDLY VISUAL SYSTEM AUDIT — WAVE C4

> **Scope:** Complete visual system audit of the Pandly Flutter app — color, typography, spacing, radius, glass, icons, and visual hierarchy.
> **Date:** 2026-08-25
> **Status:** PRE-PRODUCTION — Critical conflicts require resolution before release.

---

## TABLE OF CONTENTS

1. [Color Authority](#1-color-authority)
2. [Typography System](#2-typography-system)
3. [Spacing Discipline](#3-spacing-discipline)
4. [Radius Consistency](#4-radius-consistency)
5. [Glass System](#5-glass-system)
6. [Icon System](#6-icon-system)
7. [Visual Hierarchy](#7-visual-hierarchy)
8. [Recommendations](#8-recommendations)

---

## 1. COLOR AUTHORITY

### 1.1 The Core Problem: Two Competing Color Systems

There are **two fully independent `PandlyColors` classes** with conflicting definitions:

| Token | `core/theme/pandly_colors.dart` | `design_system/colors/pandly_colors.dart` |
|-------|----------------------------------|-------------------------------------------|
| `graphiteMist` | `#2E2E30` (line 15) | `#17191D` (line 11) |
| `softGraphite` | `#363638` (line 16) | `#1E2127` (line 14) |

The **same semantic name** (`graphiteMist`) resolves to completely different colors depending on which file is imported. This is not a deprecation — it is a live runtime conflict.

**`slateGlass`**, **`mistLine`**, **`redPandaEmber`**, **`emberGlow`**, **`burntRed`**, **`softFurOrange`**, **`snowWhite`**, **`coolSilver`**, **`mutedGray`**, **`frostGray`** — all share the same names but may diverge if core drifts further.

### 1.2 Import Confusion — Which System Wins?

**Core color imports (20 files):**
- `shared/widgets/glass_icon_button.dart`
- `features/adaptive_dock/presentation/widgets/active_destination_lens.dart`
- `features/adaptive_dock/presentation/widgets/navigation_dock_content.dart`
- `features/adaptive_dock/presentation/widgets/dock_text_field.dart`
- `features/adaptive_dock/presentation/widgets/voice_recording_content.dart`
- `features/adaptive_dock/presentation/widgets/attachment_button.dart`
- `features/adaptive_dock/presentation/widgets/voice_send_button.dart`
- `features/home/presentation/screens/home_screen.dart`
- `features/home/presentation/widgets/quick_action_card.dart`
- `features/home/presentation/widgets/profile_status_header.dart`
- `features/home/presentation/widgets/popular_posts_section.dart`
- `features/home/presentation/widgets/popular_circles_section.dart`
- `features/home/presentation/widgets/post/post_header.dart`
- `features/home/presentation/widgets/post/top_comments_card.dart`
- `features/home/presentation/widgets/post/post_preview_text.dart`
- `features/home/presentation/widgets/post/post_footer.dart`
- `features/home/presentation/widgets/pandly_interactive_canvas_background.dart`
- `features/home/presentation/widgets/pandly_bottom_navigation.dart`
- `features/home/presentation/widgets/home_top_toolbar.dart`
- `shared/widgets/asset_image_safe.dart`

**Design System color imports (5 files):**
- `app_shell.dart` (the app root!)
- `design_system/dock/adaptive_superellipse_dock.dart`
- `design_system/bento/bento_card.dart`
- `design_system/bento/bento_blocks.dart`
- `design_system/theme/pandly_theme.dart`
- `features/profile/presentation/profile_screen.dart`
- `features/explore/presentation/explore_screen.dart`
- `features/chat/presentation/chat_screen.dart`
- `features/home/presentation/home_screen.dart`

**Critical finding:** `main.dart:43` uses `PandlyTheme.darkTheme` from `core/theme/pandly_theme.dart`, which imports `core/theme/pandly_colors.dart`. This means the **MaterialApp scaffold background is `#000000` (oledBase)**, not `#17191D` (graphiteMist from design_system). The design_system theme is **dead code** — it is never mounted.

### 1.3 Hardcoded Colors — Pervasive Pollution

| Metric | Count |
|--------|-------|
| Total `Color(0x...)` literals outside token files | **~193** |
| Total `PandlyColors.*` token references | **157** |
| Total `Colors.*` raw references | **255** |
| **Net: more hardcoded colors than tokens** | **YES** |

**Worst offenders (hardcoded Color() per file):**

| File | Count |
|------|-------|
| `design_system/sticker_typography/pandly_sticker_presets.dart` | 40 |
| `features/home/presentation/widgets/popular_posts_section.dart` | 15 |
| `shared/widgets/glass_icon_button.dart` | 11 |
| `features/home/presentation/widgets/popular_circles_section.dart` | 10 |
| `features/home/presentation/widgets/pandly_surprise_cards_deck.dart` | 9 |
| `features/home/presentation/widgets/profile_status_header.dart` | 8 |
| `features/home/presentation/widgets/post/post_footer.dart` | 8 |
| `features/home/presentation/widgets/pandly_interactive_canvas_background.dart` | 8 |
| `features/adaptive_dock/presentation/widgets/attachment_control_center_overlay.dart` | 8 |
| `features/adaptive_dock/presentation/widgets/active_destination_lens.dart` | 7 |

**Specific problematic hardcoded values:**

- `glass_icon_button.dart:235` — `Color(0xFFFF453A)` used instead of `PandlyColors.intenseRed` (which is `0xFFFF2D20`)
- `glass_icon_button.dart:122-136` — 4 hardcoded `0xFFFF5B37` / `0xFFFF8843` colors with no token equivalent
- `popular_posts_section.dart:240,245` — `Colors.white.withValues(alpha: 0.06)` and `0.12` hardcoded instead of using `PandlyColors.glassFillBase` (0x0EFFFFFF ≈ 5.5%)
- `post_footer.dart:348` — `Color(0xFF3A3A3C)` not in any token system
- `post_footer.dart:355` — `Color(0xFFC8CED8)` duplicates `PandlyColors.frostGray` but is hardcoded
- `top_comments_card.dart:35,39,50,93` — 4 different hardcoded white-opacity colors
- `bento_card.dart:39,41,53` — 3 hardcoded colors that could be tokens
- `adaptive_superellipse_dock.dart:169,180,245,250` — 4 hardcoded colors

### 1.4 Color Hierarchy Issues

**Text colors exist in TWO systems:**
- Core: `textPrimary` (#F2FFFFFF), `textSecondary` (#A6FFFFFF), `textTertiary` (#75FFFFFF), `textDisabled` (#4DFFFFFF)
- Design System: Uses `snowWhite` (#F5F7FA), `coolSilver` (#A9B0BC), `mutedGray` (#7D8592) as text colors

These are **different color values with different semantic models** — opacity-based vs. solid-color-based. The typography files in core bake `PandlyColors.textPrimary` directly into the base style (`pandly_typography.dart:17`), while design_system uses `PandlyColors.snowWhite` (`pandly_typography.dart:18`).

**Accent color proliferation:**
- `intenseRed` (#FF2D20), `luminousRed` (#FF3B30), `activeOrangeRed` (#FF4B0A), `redPandaEmber` (#E6533C), `emberGlow` (#FF6A4D), `burntRed` (#C63D2F), `softFurOrange` (#F08A5B) — **7 red/orange accent tokens**, many unused, creating confusion about which is "the brand red."

---

## 2. TYPOGRAPHY SYSTEM

### 2.1 Two Competing Typography Systems

| Property | `core/theme/pandly_typography.dart` | `design_system/typography/pandly_typography.dart` |
|----------|-------------------------------------|--------------------------------------------------|
| Base font | `ABCDiatype` → fallback `Inter` | `Diatype` → fallback `Inter` |
| Editorial font | `ABCArizona` → fallback `Newsreader` | `Arizona` → fallback `Newsreader` |
| Mono font | `AzeretMono` | `AzeretMono` |
| Text colors | `PandlyColors.textPrimary` (opacity) | `PandlyColors.snowWhite` (solid) |
| TextTheme | Minimal (only `bodyMedium`) | Complete Material3 TextTheme (15 styles) |

**Import split:**
- Core typography imported: **11 files**
- Design System typography imported: **5 files**
- `app_shell.dart` imports DS typography but uses core colors

**Critical:** `main.dart:43` mounts `PandlyTheme.darkTheme` from **core**, which only sets `bodyMedium`. The full Material3 text theme from design_system is **never applied** to the app. Widgets using `Theme.of(context).textTheme` get the default Flutter dark theme, not Pandly's typography.

### 2.2 Font Families — 6 Total, Inconsistent Use

| Font | Bundle | Google Fonts | Where Used |
|------|--------|-------------|------------|
| CherryBombOne | Yes (pubspec) | No | Stickers, `space_rive_hero.dart:63` |
| DynaPuff | Yes (pubspec) | No | Stickers (cyberBlue, mint) |
| LilitaOne | Yes (pubspec) | No | Stickers (lilac) |
| ABCDiatype/Diatype | No | Yes (Inter fallback) | UI text |
| ABCArizona/Arizona | No | Yes (Newsreader fallback) | Editorial/lore |
| AzeretMono | No | Yes | Counters, badges |

**Missing from pubspec:** SpaceMono, Pacifico, NanumPenScript are **not bundled** and **not in Google Fonts fallbacks**. If referenced anywhere, they will silently fail.

**Font name mismatch:** Core declares `fontFamily: 'ABCDiatype'` (line 16), design_system declares `fontFamily: 'Diatype'` (line 17). If both are loaded, these are different font lookups.

### 2.3 CherryBombOne for Body Text — Questionable

CherryBombOne is a **display/sticker font** — it is used in `space_rive_hero.dart:63` as a UI font. It is **not** used for body text in the typography token files, but its presence in the hero section means it appears in content-facing positions. This is acceptable for a Gen Z brand expression **only if** it remains limited to hero/display contexts.

### 115 fontSize Overrides Across Codebase

Widgets override `fontSize:` a total of **115 times**. Top locations:

| File | fontSize overrides |
|------|--------------------|
| `home/` feature total | 40 |
| `sticker_presets.dart` | 6 |
| `popular_posts_section.dart` | multiple |
| `post_footer.dart` | multiple |

This indicates the typography scale is **not being followed** — widgets bypass tokens to set their own sizes.

### 2.4 Font Loading Performance

- **3 fonts** loaded from `pubspec.yaml` (bundled): CherryBombOne, DynaPuff, LilitaOne — **fast, no network dependency**
- **3 fonts** loaded from Google Fonts at runtime: Inter, Newsreader, AzeretMono — **network-dependent, first-load latency**
- `GoogleFonts.config.allowRuntimeFetching` guard exists in both typography files — good defensive pattern
- **No preloading strategy** detected — fonts load on first use, causing potential FOUT (flash of unstyled text)

---

## 3. SPACING DISCIPLINE

### 3.1 Tokenized Spacing — Severely Underutilized

**`PandlySpacing` defines 11 tokens:**
- `xs=4, sm=8, md=12, lg=16, xl=20, xxl=24`
- `pageHorizontalPadding=12, topToolbarToHeaderGap=12, headerToHeroGap=8, heroToQuickActionsGap=10, sectionGap=14`

**Only 7 references** to `PandlySpacing.*` exist in the entire codebase — all in `home_screen.dart:195-233`.

### 3.2 Hardcoded Spacing — Pervasive

**SizedBox with hardcoded height/width:**

| Value | Occurrences |
|-------|-------------|
| 8 | 24 |
| 4 | 15 |
| 6 | 14 |
| 12 | 12 |
| 10 | 10 |
| 3 | 7 |
| 2 | 7 |
| 14 | 7 |
| 5 | 5 |
| 1 | 4 |
| 24 | 3 |
| 16 | 3 |

**39 files** contain potential hardcoded spacing via SizedBox, Padding, or margin patterns. Many of these values **match PandlySpacing tokens** (8, 12, 16, 20) but are written as raw numbers instead of token references.

**Specific violations:**
- `popular_posts_section.dart:264` — `SizedBox(height: 10)` instead of `PandlySpacing.heroToQuickActionsGap`
- `popular_posts_section.dart:537` — `SizedBox(height: 3)` — not in token system
- `popular_posts_section.dart:614` — `SizedBox(height: 2)` — not in token system
- `popular_posts_section.dart:726` — `SizedBox(width: 4)` — should be `PandlySpacing.xs`
- `popular_circles_section.dart:519` — `SizedBox(height: 3)` — not in token system

---

## 4. RADIUS CONSISTENCY

### 4.1 Three Competing Radius Systems

| System | File | standard | button | Notes |
|--------|------|----------|--------|-------|
| Core | `core/theme/pandly_radii.dart` | 17 | N/A | `compact=15, standard=17, large=20, hero=32` |
| Design System | `design_system/geometry/pandly_geometry.dart` | 20 | N/A | `compact=16, standard=20, large=24, hero=40` |
| Glass | `design_system/liquid_glass/rolu_glass_tokens.dart` | 20 | N/A | `compact=16, standard=20, card=24, dock=27, hero=40` |

**Key conflicts:**

| Token | Core | Design System | Glass |
|-------|------|---------------|-------|
| `compact` | 15 | 16 | 16 |
| `standard` | **17** | **20** | **20** |
| `large` | 20 | 24 | 24 |
| `hero` | 32 | 40 | 40 |

The `PandlyRadii` class in core is **imported nowhere** except its own file. All actual widget code uses `PandlyRadius` from design_system. This makes core's `PandlyRadii` dead code, but it still creates confusion.

### 4.2 Hardcoded Radius Values — Widespread

**`BorderRadius.circular()` and direct radius assignments:**

| Hardcoded Value | File | Line |
|-----------------|------|------|
| 16 | `app_shell.dart` | 206 |
| 20 | `voice_send_button.dart` | 53 |
| 20 | `home_screen.dart` | 345 |
| 30 | `pandly_bottom_navigation.dart` | 51 |
| 33 | `pandly_bottom_navigation.dart` | 157 |
| 10 | `popular_circles_section.dart` | 175 |
| 18 | `popular_circles_section.dart` | 329 |
| 16 | `quick_action_card.dart` | 89 |
| 30 | `emoji_picker_sheet.dart` | 21 |
| 2 | `emoji_picker_sheet.dart` | 38 |
| 13 | `post_footer.dart` | 270 |
| 14 | `adaptive_superellipse_dock.dart` | 267 |
| 20 | `rolu_glass_lens.dart` | 34 |

**12 `BorderRadius.circular()` usages** found — all using standard Flutter radius instead of `PandlySquircleBorder` or `PandlyRadius` tokens.

### 4.3 Squircle vs Rounded Corner Inconsistency

**Files using `PandlySquircleBorder` / `PandlySquircleClipper` (19 files):**
- `shared/widgets/glass_icon_button.dart`
- `shared/widgets/premium_glass_surface.dart`
- `app_shell.dart`
- `features/home/presentation/screens/home_screen.dart`
- `features/home/presentation/widgets/popular_posts_section.dart`
- `features/home/presentation/widgets/popular_circles_section.dart`
- `features/home/presentation/widgets/post/post_single_images.dart`
- `features/home/presentation/widgets/post/top_comments_card.dart`
- `features/home/presentation/widgets/post/post_image_grid.dart`
- `features/home/presentation/widgets/profile_status_header.dart`
- `features/home/presentation/widgets/pandly_surprise_cards_deck.dart`
- `features/home/presentation/widgets/banner_carousel.dart`
- `features/home/presentation/widgets/feed_category_chips.dart`
- `features/adaptive_dock/presentation/widgets/attachment_control_center_overlay.dart`
- `design_system/theme/pandly_theme.dart`
- `design_system/dock/adaptive_superellipse_dock.dart`
- `design_system/bento/bento_card.dart`
- `design_system/bento/bento_blocks.dart`

**Files still using `BorderRadius.circular()` (mixed with squircle):**
- `voice_send_button.dart:53` — `borderRadius: 20.0`
- `pandly_bottom_navigation.dart:51,157` — `borderRadius: 30.0`, `33.0`
- `popular_circles_section.dart:175,329` — `BorderRadius.circular(10)`, `18.0`
- `quick_action_card.dart:89` — `borderRadius: 16.0`
- `emoji_picker_sheet.dart:21,38` — `BorderRadius.vertical(top: Radius.circular(30))`, `BorderRadius.circular(2)`
- `post_footer.dart:270` — `BorderRadius.circular(13)`
- `home_top_toolbar.dart:20` — `borderRadius: 18.0`
- `rolu_glass_lens.dart:34` — `BorderRadius.circular(20)`
- `adaptive_superellipse_dock.dart:267` — `BorderRadius.circular(14)`

**~30% of radius usages** bypass the squircle system, creating visual inconsistency. The design intention is clearly squircle geometry ("We don't use rounded corners. We use geometric continuity." — `pandly_geometry.dart:5`), but legacy `BorderRadius` patterns persist.

---

## 5. GLASS SYSTEM

### 5.1 Three Glass Opacity Levels (Unclear Mapping)

| Source | Level 1 | Level 2 | Level 3 |
|--------|---------|---------|---------|
| `PremiumGlassSurface` (fill) | soft: 0.035 | medium: 0.055 | elevated: 0.085 |
| `PremiumGlassSurface` (border) | soft: 0.14 | medium: 0.20 | elevated: 0.26 |
| `PremiumGlassSurface` (highlight) | soft: 0.12 | medium: 0.18 | elevated: 0.24 |
| `PandlyColors` (fill base) | glassFillBase: 0.0E (5.5%) | — | — |
| `PandlyColors` (highlight) | glassHighlightTop: 0x2B (17%) | — | — |
| `PandlyColors` (border) | glassBorderMain: 0x2E (18%) | — | — |

**The `PremiumGlassSurface` fills (0.035–0.085) don't match `PandlyColors` tokens** (glassFillBase ≈ 0.055). The glass system has its own opacity model that's disconnected from the color tokens.

### 5.2 Glass Token Redundancy

Three separate sets of glass-related constants exist:

1. **`PandlyColors`** — `glassFillBase`, `glassHighlightTop`, `glassBorderMain`, `glassBorderBottom`
2. **`RoluGlassAppearanceTokens`** — `neutralTint`, `elevatedTint`, `identityTint`, `activeTint`
3. **`PremiumGlassSurface`** — inline opacity calculations per `GlassLevel`

These are **never unified**. The glass fill in `PremiumGlassSurface` uses `Colors.white.withAlpha()` directly rather than referencing any glass token.

### 5.3 Glass Overrides in Widgets

- `popular_posts_section.dart:240,245` — hardcodes `Colors.white.withValues(alpha: 0.06)` and `0.12` instead of using glass tokens
- `adaptive_superellipse_dock.dart:169,180,245,250` — hardcoded glass colors like `Color(0xCC252A32)`, `Color(0x66000000)`, `Color(0x33FFFFFF)`, `Color(0x1AFFFFFF)`
- `navigation_dock_content.dart:46,48` — hardcoded `Color(0x1AFFFFFF)` and `BorderSide(color: Color(0x33FFFFFF))`
- `bento_card.dart:53` — hardcoded `BorderSide(color: Color(0x33313743))`

### 5.4 Glass Accessibility (Contrast)

The glass system creates **low-contrast surfaces by design**. Key concern:

- `glass_fillBase` at 5.5% white on `#17191D` background yields an **effective contrast ratio below 1.1:1** — content placed directly on glass without additional text styling will fail WCAG AA.
- The system compensates through `PremiumGlassSurface`'s inner gradient + highlight line, but the underlying fill opacity is very low.
- **No automatic contrast checking** exists — each widget must manually ensure text-on-glass readability.

### 5.5 Glass Performance

- `PremiumGlassSurface` uses `LiquidGlassLens` from `liquid_glass_easy` — shader-based refraction
- Each glass surface creates a **separate lens instance** with its own shader
- `ShaderWarmupService` exists (`core/graphics/shader_warmup_service.dart`) — good
- **No reuse/sharing** of glass lens instances detected — each `PremiumGlassSurface` creates its own
- `backdropFilter` usage not found — the glass system uses custom rendering, not Flutter's built-in blur

---

## 6. ICON SYSTEM

### 6.1 Icon Families — 4 Sources, No Canonical Set

| Source | Usage |
|--------|-------|
| Material Icons | Primary — `Icons.home_rounded`, `Icons.bubble_chart_rounded`, etc. |
| Fluent UI Icons | Not detected in current codebase |
| Tabler Icons | Not detected in current codebase |
| Custom assets | Sticker/decorative contexts |

**Material Icons usage dominates** — all 48+ `Icon()` widgets use `Icons.*` from Material.

### 6.2 Icon Sizing — Minimal Issues

Only **2 explicit icon size overrides** found:
- `app_shell.dart:218` — `Icon(icon, color: PandlyColors.emberGlow, size: 24)`
- `design_system/bento/bento_blocks.dart:45` — `Icon(icon, color: color, size: 22)`

All other icons use the default `Icon` widget size (24px). This is relatively consistent.

### 6.3 Icon Accessibility — Critical Gap

**27 `Semantics` references** exist in the codebase, but **most are in the dock system** (8 in `attachment_control_center_overlay.dart`, 2 in `voice_send_button.dart`, 2 in `navigation_dock_content.dart`).

**Icons in the following files have NO semantic labels:**
- `app_shell.dart:163,173-176` — 5 icons with no `semanticsLabel`
- `home_screen.dart:47-53` — Navigation destination icons
- `popular_posts_section.dart` — Social interaction icons
- `post_footer.dart` — Reaction/action icons
- `home_top_toolbar.dart` — Toolbar icon
- `feed_category_chips.dart` — Category icons
- `profile_screen.dart:67` — Language icon

**~70% of icons lack semantic labels.** This is a WCAG 2.1 Level A violation (1.1.1 Non-text Content).

### 6.4 Custom Color On Icons

Several icons override the default color:
- `app_shell.dart:218` — `PandlyColors.emberGlow`
- `profile_screen.dart:67` — `PandlyColors.softFurOrange`
- `bento_blocks.dart:45` — Dynamic `color` parameter

Most icons inherit the default `IconThemeData` color from the theme, which is appropriate.

---

## 7. VISUAL HIERARCHY

### 7.1 Competing Focal Points

The home screen (`home_screen.dart`) presents multiple competing visual elements simultaneously:
- Rive hero animation with CherryBombOne text (`space_rive_hero.dart`)
- Popular posts section with glass cards
- Popular circles section with avatars
- Category chips with glass styling
- Bottom navigation dock with liquid glass
- Profile status header with glass

**There is no clear primary focal point** — the eye is pulled between the Rive hero, glass cards, and the dock. The Gen Z "maximalist" aesthetic partially justifies this, but the hierarchy is not explicit.

### 7.2 Whitespace Effectiveness

**Spacing is inconsistent** — the same visual gap between sections uses different values:
- `sectionGap = 14` (tokenized) vs `SizedBox(height: 10)` (hardcoded in popular_posts_section.dart:264)
- `heroToQuickActionsGap = 10` (tokenized) vs `SizedBox(height: 8)` (hardcoded in popular_posts_section.dart:287,320)
- Page padding: `pageHorizontalPadding = 12` (tokenized) vs hardcoded `EdgeInsets` in many widgets

**The gap between what is tokenized and what is used is vast** — 7 token references vs hundreds of hardcoded values.

### 7.3 Visual Clutter

- **221 hardcoded color references** — many are minor opacity variations creating visual noise
- **115 fontSize overrides** — text hierarchy is not consistent
- **255 raw `Colors.*` references** — many are `Colors.white` with varying opacities, creating an inconsistent white hierarchy
- The glass system itself adds visual complexity — each surface has highlight lines, borders, shadows, and gradients

### 7.4 Screen-Level Inconsistencies

| Screen | Color System | Typography | Radius | Spacing |
|--------|-------------|------------|--------|---------|
| Home (core) | Core colors | Core typography | Mixed | Mixed |
| Explore | DS colors | DS typography | Squircle | Hardcoded |
| Chat | DS colors | DS typography | Squircle | Hardcoded |
| Profile | DS colors | DS typography | Squircle | Hardcoded |
| Dock | DS colors | Core typography | Squircle | Mixed |

**The app has no unified visual foundation** — each screen imports from a different combination of systems.

---

## 8. RECOMMENDATIONS

### P0 — CRITICAL (Block Production)

| # | Issue | Action | Files |
|---|-------|--------|-------|
| **P0.1** | **Two `PandlyColors` classes** | Delete `core/theme/pandly_colors.dart`. Migrate all 20 core-importing files to `design_system/colors/pandly_colors.dart`. Add missing tokens (`oledBase`, `intenseRed`, `luminousRed`, `textPrimary/Secondary/Tertiary`) to design_system. | 20+ files |
| **P0.2** | **`textPrimary/Secondary/Tertiary` not in design_system** | Add opacity-based text tokens to DS colors, OR migrate all usages to `snowWhite`/`coolSilver`/`mutedGray`. Currently 15+ widgets use `PandlyColors.textPrimary` which resolves to core's `#F2FFFFFF` — wrong color. | `pandly_typography.dart` (core), `voice_recording_content.dart`, `dock_text_field.dart`, `post_header.dart`, `post_preview_text.dart`, `post_footer.dart`, `top_comments_card.dart`, `profile_status_header.dart` |
| **P0.3** | **MaterialApp theme is dead** | `main.dart:43` uses core theme which only sets `bodyMedium`. Mount `design_system/theme/pandly_theme.dart` instead, which has full TextTheme, ColorScheme, CardTheme, AppBarTheme. | `main.dart` |
| **P0.4** | **Two `PandlyRadii` classes** | Delete `core/theme/pandly_radii.dart`. It is imported nowhere except itself. All real usage is `PandlyRadius` from design_system. | `core/theme/pandly_radii.dart` |
| **P0.5** | **Font name mismatch** | Core: `ABCDiatype`, DS: `Diatype`. These must be the same string. Verify which is correct, unify. | `core/theme/pandly_typography.dart:16`, `design_system/typography/pandly_typography.dart:17` |

### P1 — HIGH (Fix Before Beta)

| # | Issue | Action | Files |
|---|-------|--------|-------|
| **P1.1** | **~193 hardcoded color values** | Create a migration script: replace `Color(0x...)` with token references where a semantic match exists. For unique colors, add new tokens to `design_system/colors/pandly_colors.dart`. Target: <20 remaining hardcoded colors (animation/gradient-only). | 30+ files |
| **P1.2** | **30% of radius usages bypass squircle** | Replace all `BorderRadius.circular()` with `PandlySquircleBorder` or `PandlyRadius` tokens. The design system's intent is explicit: "We don't use rounded corners." | 12+ files |
| **P1.3** | **70% of icons lack semantic labels** | Add `semanticsLabel` to all interactive/decorative icons. At minimum: navigation icons, action buttons, status indicators. | 20+ files |
| **P1.4** | **Spacing tokens unused** | Replace all hardcoded `SizedBox(height/width: N)` values with `PandlySpacing.*` tokens where they exist. Add missing tokens for values not yet covered (3, 5, 6, 10, 14). | 39 files |
| **P1.5** | **`PremiumGlassSurface.default borderRadius=17.0`** | Change default to `PandlyRadius.standard` (20) or `RoluGlassRadii.standard` (20). The hardcoded `17.0` is from the core system and contradicts the design system. | `premium_glass_surface.dart:17` |

### P2 — MEDIUM (Fix Before Release)

| # | Issue | Action | Files |
|---|-------|--------|-------|
| **P2.1** | **115 fontSize overrides** | Audit each override — if the size matches a typography token, use the token. If it doesn't, add a new token to `PandlyTypography`. Target: <30 overrides. | 40+ files |
| **P2.2** | **3 glass opacity systems** | Unify `PandlyColors.glass*`, `RoluGlassAppearanceTokens`, and `PremiumGlassSurface` levels into a single source of truth. | `pandly_colors.dart`, `rolu_glass_tokens.dart`, `premium_glass_surface.dart` |
| **P2.3** | **7 red/orange accent tokens** | Document which accent is used where. Consider consolidating `intenseRed`, `luminousRed`, and `activeOrangeRed` into 1-2 tokens. Currently `activeOrangeRed` appears unused in widget code. | `pandly_colors.dart` (core) |
| **P2.4** | **Google Fonts runtime loading** | Consider bundling Inter, Newsreader, AzeretMono locally (like CherryBombOne) to eliminate network dependency and FOUT. | `pubspec.yaml`, both `pandly_typography.dart` files |
| **P2.5** | **Glass system performance** | Audit whether multiple `LiquidGlassLens` instances on-screen simultaneously cause frame drops. Consider lens instance pooling or LOD (level of detail) for off-screen surfaces. | `premium_glass_surface.dart`, `rolu_glass_lens.dart` |
| **P2.6** | **Core theme package should be deleted** | The entire `core/theme/` directory should be removed or converted to a re-export barrel file pointing to `design_system/`. Currently it creates a parallel universe that 20 files depend on. | `lib/core/theme/` |

---

## APPENDIX A: FILE INVENTORY

### Core Theme Files (to be deprecated)
| File | Status |
|------|--------|
| `lib/core/theme/pandly_colors.dart` | **DELETE** — superseded by design_system |
| `lib/core/theme/pandly_radii.dart` | **DELETE** — superseded by design_system |
| `lib/core/theme/pandly_spacing.dart` | **KEEP** — no design_system equivalent yet |
| `lib/core/theme/pandly_typography.dart` | **DELETE** — superseded by design_system |
| `lib/core/theme/pandly_theme.dart` | **DELETE** — superseded by design_system |

### Design System Files (authoritative)
| File | Status |
|------|--------|
| `lib/design_system/colors/pandly_colors.dart` | **AUTHORITATIVE** — needs token additions |
| `lib/design_system/geometry/pandly_geometry.dart` | **AUTHORITATIVE** — PandlyRadius + Squircle |
| `lib/design_system/typography/pandly_typography.dart` | **AUTHORITATIVE** — complete TextTheme |
| `lib/design_system/theme/pandly_theme.dart` | **AUTHORITATIVE** — ThemeData |
| `lib/design_system/liquid_glass/rolu_glass_tokens.dart` | **AUTHORITATIVE** — glass tokens |
| `lib/design_system/liquid_glass/rolu_glass_styles.dart` | **AUTHORITATIVE** — glass presets |
| `lib/design_system/sticker_typography/` | **AUTHORITATIVE** — sticker system |

---

## APPENDIX B: QUANTITATIVE SUMMARY

| Metric | Value |
|--------|-------|
| Hardcoded `Color(0x...)` outside tokens | 193 |
| `PandlyColors.*` token references | 157 |
| Raw `Colors.*` references | 255 |
| `PandlySpacing.*` references | 7 |
| Hardcoded `SizedBox` values | 120+ |
| `fontSize:` overrides | 115 |
| `BorderRadius.circular()` usages | 12 |
| `PandlySquircleBorder` usages | 19 files |
| `Icon()` widgets | 48 |
| `Semantics` wrappers | 27 |
| Icons without semantic labels | ~34 (~70%) |
| Conflicting color systems | 2 |
| Conflicting typography systems | 2 |
| Conflicting radius systems | 3 |
| Glass opacity systems | 3 |
| Total font families | 6 |
| Fonts bundled in pubspec | 3 |
| Fonts loaded via Google Fonts | 3 |

---

*End of WAVE C4 Visual System Audit.*
