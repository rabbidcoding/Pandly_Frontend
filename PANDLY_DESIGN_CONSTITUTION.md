# PANDLY DESIGN CONSTITUTION v1

**Effective Date:** August 25, 2026
**Scope:** All Pandly UI/UX work — code, design, motion, content
**Authority:** Overrides individual judgment on any design conflict. When in doubt, consult this document.

---

## PREAMBLE

Pandly exists to make digital social spaces feel alive — warm, expressive, and unmistakably human in a world of sterile feeds. We build for Gen Z users who demand authenticity over polish, delight over utility, and connection over consumption. Every pixel, every spring, every color value carries this responsibility.

Our design language draws from three wells: Apple's obsessive attention to the invisible details that make interfaces feel inevitable; Google's research on the cognitive mechanics of human-computer interaction; and the social platforms that proved meaningful connections require more features — they require care.

This Constitution is not aspirational. It is operational. Every principle below has been extracted from production failures, conflicting token systems, and the accumulated wisdom of the teams that built the products we admire. When a principle conflicts with a deadline, the principle wins.

---

## TIER 1: FOUNDATIONAL PRINCIPLES

> These override everything else. Non-negotiable. Violating any Tier 1 principle requires explicit approval from the design lead and a documented exception.

---

### Principle 1: Visual Unity

**Statement:** There shall be exactly one source of truth for every design token — colors, radii, spacing, typography — and all code must import from that single source.

**Rationale:** The current codebase defines `PandlyColors` in both `core/theme/` and `design_system/colors/` with directly conflicting values (e.g., `graphiteMist` = `#2E2E30` in core vs `#17191D` in design_system). This is not a minor inconsistency — it means two screens can render the "same" background as visually different surfaces. Apple's design system succeeds because every team member, from icon designer to framework engineer, references a single Figma library. Julie Zhuo's insight applies directly: "The best products are created when someone deeply understands and cares about the people they're building for" — and confusion about which blue is the brand blue means you don't care enough about the people building the product.

**Success Metric:** Zero duplicate token definitions across the codebase. `grep` for any color hex value returns exactly one source file. All imports resolve to `design_system/` path.

**Anti-Pattern:** Defining a `Color(0xFF2E2E30)` inline in a widget file because "it looks right here." This creates a ghost token that diverges from the system over time.

**Code Reference:** `lib/design_system/colors/pandly_colors.dart` is the ONLY color authority. `lib/design_system/geometry/pandly_geometry.dart` is the ONLY radius authority. `lib/design_system/typography/pandly_typography.dart` is the ONLY typography authority.

---

### Principle 2: Performance as Feature

**Statement:** Every animation must justify its frame budget in milliseconds; a beautiful animation that janks is a broken animation.

**Rationale:** Romain Guy's insight — "Performance is not just about smooth animations, it's about making the user feel that the app is responsive" — defines the user's emotional relationship with Pandly. The codebase currently has 4 named spring definitions (`pillTravelSpring`, `dockMorphSpring`, `pressFeedbackSpring`, `jellySpring`) with distinct parameters, but no documentation of which contexts they serve. Bill Buxton's principle — "The goal of design is to minimize the time between intent and action" — means every millisecond of spring duration is a tax on user agency. A 340ms dock morph is acceptable only if no faster alternative exists that preserves the same perceived weight.

**Success Metric:** 95th percentile frame time under 16ms during any user-triggered animation. No spring animation exceeds 400ms total duration. Profiler shows zero dropped frames during dock mode transitions.

**Anti-Pattern:** Adding `Curves.elasticOut` to a button press because "it feels bouncy." Elastic curves on frequent interactions create cumulative fatigue. Reserve expressiveness for infrequent, meaningful moments.

**Code Reference:** `lib/core/motion/pandly_motion.dart` — all springs and curves live here. Never define a spring inline. Never create a `Duration` for animation outside this file without documenting why the existing ones are insufficient.

---

### Principle 3: Delightful on Entry

**Statement:** The first 30 seconds of any user's interaction with Pandly must create an emotional response — surprise, warmth, or recognition.

**Rationale:** Alan Dye's focus on "the first 30 seconds of experience" is backed by decades of HCI research on the affect heuristic: users who feel positive about an interface in the first moments of use will forgive more friction later. The current `SpaceRiveHero`, `PandaHero`, and `InteractiveCanvasBackground` widgets are attempts at this, but they lack a unified onboarding choreography. Ken Kocienda's lesson about iPhone keyboard serendipity — shipping with known imperfections — reminds us that delight doesn't require perfection; it requires intentionality.

**Success Metric:** 70%+ onboarding completion rate. First-session retention above 40% at 24 hours. Qualitative user testing confirms "fun" or "interesting" within 30 seconds.

**Anti-Pattern:** A splash screen that shows the logo for 2 seconds then dumps users into an empty state. Empty states are anti-delightful. Pre-populate with sample content, stickers, or ambient animation.

**Code Reference:** `lib/features/home/presentation/widgets/space_rive_hero.dart`, `lib/features/home/presentation/widgets/panda_hero.dart` — these are the entry-point delight surfaces. Their choreography must be defined in one place and never overridden by individual screens.

---

### Principle 4: Accessible by Default

**Statement:** Every interaction, every color, every text size must meet WCAG 2.1 AA minimum contrast and usability standards without requiring special configuration.

**Rationale:** Kim Sealls' principle — "Accessibility is not a feature, it's a social trend" — reflects reality: accessibility is not a checkbox at the end of development; it is a constraint that improves design for everyone. Virginia Howlett's insistence that "accessibility must be built in from the start, not bolted on after" is why the Constitution mandates it as a foundational principle. The codebase uses `Semantics` in the dock (`adaptive_superellipse_dock.dart:150`) but inconsistently elsewhere. Harold Gomez's "Design for the hands, eyes, and mind" means every touch target must be 44pt minimum, every color contrast must pass AA, and every screen must work with TalkBack/VoiceOver.

**Success Metric:** 100% of interactive elements have minimum 44x44pt touch targets. All text-to-background contrast ratios ≥ 4.5:1 (normal text) or ≥ 3:1 (large text). Automated accessibility audit scores ≥ 95 on every screen.

**Anti-Pattern:** Using `PandlyColors.mutedGray` (#7D8592) on `PandlyColors.graphiteMist` (#17191D) for body text. The contrast ratio is approximately 3.2:1 — below AA minimum for normal text. Use `coolSilver` (#A9B0BC) instead.

**Code Reference:** All color pairings must be validated against `PandlyColors` values. The design_system color file is the reference. Touch targets reference `PandlySpacing` values (minimum `lg` = 16pt padding around any tappable element).

---

### Principle 5: Authentic Voice

**Statement:** Pandly's tone is warm, direct, and slightly irreverent — never corporate, never sterile, never pretending to be something it isn't.

**Rationale:** Margaret Gould Stewart's insight — "We built for the people we served, not the people we were" — is the anti-corporate principle. Gen Z users detect inauthenticity instantly and abandon products that feel manufactured. The current typography system uses three font voices (Diatype for UI, Arizona for editorial, Azeret for cyber accent) — this multi-voice system is correct because real humans have multiple registers. The mistake would be flattening them into one. Wendy Owen's reminder that "design systems must evolve with the product, not against it" means this voice definition will change — but it must change deliberately, not drift.

**Success Metric:** User research confirms Pandly "feels different" from Instagram/TikTok in blind taste tests. Copy review passes the "would a 19-year-old text this to a friend?" test 100% of the time.

**Anti-Pattern:** Using phrases like "Get Started," "Explore Features," or "Learn More" — these are LinkedIn language. Pandly says "What's up," "Dive in," or just shows the thing without announcing it.

**Code Reference:** `lib/design_system/typography/pandly_typography.dart` — the three-voice system (Diatype/Arizona/Azeret) IS the authentic voice made typographic. Never add a fourth voice family without Constitutional amendment.

---

## TIER 2: DESIGN PILLARS

> These guide day-to-day decisions. Deviation requires documented reasoning.

---

### Principle 6: Glass as Context, Not Decoration

**Statement:** Liquid glass surfaces communicate semantic meaning — elevation, focus, interaction state — not visual style.

**Rationale:** The liquid glass system (`rolu_glass_tokens.dart`, `rolu_glass_styles.dart`, `rolu_glass_lens.dart`) defines tint colors that correspond to states: `neutralTint` for resting, `elevatedTint` for promoted content, `identityTint` for brand moments, `activeTint` for user interaction. When every surface is glass, no surface is glass — the effect becomes wallpaper. Jensen Harris' lesson from the Ribbon applies: users ignored it until told about it because it looked like decoration, not functionality. Glass must signal hierarchy.

**Success Metric:** Users can identify the "focused" element on any screen by glass tint alone, without color or text cues. Glass usage is limited to ≤ 3 layers deep on any given screen.

**Anti-Pattern:** Wrapping every `Container` in `RoluGlassLens` because "it looks premium." Glass on a static text label wastes GPU cycles and dilutes the signal.

**Code Reference:** `lib/design_system/liquid_glass/rolu_glass_styles.dart` — use pre-defined styles (`standardCard`, `adaptiveDock`). Never create a new glass style without documenting which semantic state it represents.

---

### Principle 7: Motion with Purpose

**Statement:** Every spring, every transition, every curve must answer the question "why does this need to move?" before it is implemented.

**Rationale:** The codebase has 4 spring definitions with carefully documented parameters — `pillTravelSpring` (elastic, contained), `dockMorphSpring` (near-critical), `pressFeedbackSpring` (immediate, no overshoot), `jellySpring` (subtle energy). These are not arbitrary; they encode the physics of interaction. Bill Buxton's principle — "Any product that needs a manual to work is broken" — extends to motion: if a user can't intuit what a transition means, the transition is wrong. Loren Brichter's "weeks of agonizing over tiny details" for pull-to-refresh means motion design is not decoration — it's communication.

**Success Metric:** Every animation in the codebase has a comment explaining its purpose. User testing confirms users understand spatial relationships after transitions (e.g., "the dock expanded because I tapped compose").

**Anti-Pattern:** Using `AnimatedContainer` with a generic `Duration(milliseconds: 300)` and `Curves.easeInOut` because "it animates smoothly." This is the default, not a decision. The motion system exists to be used intentionally.

**Code Reference:** `lib/core/motion/pandly_motion.dart` — all four springs and four curves. If you need a fifth spring, you must document why the existing four are insufficient and add it to this file with a comment explaining its purpose.

---

### Principle 8: Progressive Disclosure

**Statement:** Show what matters now, hide what matters later. Complexity is revealed through interaction, not presented on arrival.

**Rationale:** The AppShell architecture (`app_shell.dart`) already demonstrates progressive disclosure: the dock starts in navigation mode, reveals composer mode on tap, and expands a utility deck only on explicit request. This is correct. The anti-pattern is a screen that loads with every possible action visible — this overwhelms cognitive load. Bill Gates' principle — "The advance of technology is based on making it fit in so that you don't really even notice it" — means the best interfaces feel inevitable because they never show more than the user needs at that moment.

**Success Metric:** Every screen has no more than 5 primary actions visible on initial load. Secondary actions are accessible within 1 additional interaction. No screen requires scrolling to find the primary action.

**Anti-Pattern:** The utility deck overlay showing all four tools (dice, voice, music, sticker) with labels simultaneously. Consider showing icons first, labels on hover/long-press, to reduce visual noise.

**Code Reference:** `lib/app_shell.dart:58-83` — `_toggleUtilityDeck()` demonstrates the progressive disclosure pattern. Follow this pattern: start collapsed, reveal on demand.

---

### Principle 9: Consistent Personality

**Statement:** Every screen in Pandly must feel like it belongs to the same product — sharing color language, typography voice, motion behavior, and spatial rhythm.

**Rationale:** The four screens (Home, Explore, Chat, Profile) currently import from different token sources, creating visual inconsistency. When `ChatScreen` uses `core/theme/pandly_colors.dart` and `HomeScreen` uses `design_system/colors/pandly_colors.dart`, they are literally different products. Jonas Sterling's insight about Figma — "success comes from removing friction between designers" — applies to users too: friction between screens destroys the sense of a unified product. Brandon Walkin's warning — "The biggest risk in product design is assuming you know what users want" — reminds us that consistency is what users actually want; they want to learn once and apply everywhere.

**Success Metric:** In a blind test, users can identify any screen as "from Pandly" without seeing the app icon. Color and typography usage across all screens uses only tokens from `design_system/`.

**Anti-Pattern:** ChatScreen using `PandlyColors.oledBase` (#000000) as background while HomeScreen uses `graphiteMist` (#17191D). These are visually distinct blacks that break the unified dark surface language.

**Code Reference:** All screen files must import from `lib/design_system/` — never from `lib/core/theme/`. The `core/theme/` directory is deprecated and will be removed.

---

### Principle 10: Social by Design

**Statement:** Every component should enable or facilitate human connection — not just display information, but create opportunities for interaction.

**Rationale:** Cory Ondrejka's vision — "The future of social is not about more features, it's about more meaningful connections" — is the north star. The current post system (`post_card.dart`, `reaction_pill.dart`, `top_comments_card.dart`) is social by design: it shows reactions, surfaces comments, and invites participation. The explore screen and circles system extend this. Robbie Manson's principle — "Connectivity is a human right, not a luxury" — means Pandly's social features must work on low-end devices, slow networks, and for users with varying digital literacy. Every social component must degrade gracefully.

**Success Metric:** ≥ 30% of screen real estate on any content screen is dedicated to social interaction elements (reactions, comments, sharing, presence indicators). Average session includes ≥ 2 social interactions.

**Anti-Pattern:** A profile screen that is purely informational — showing user data without any way to message, react, or connect. Every screen should have at least one social affordance.

**Code Reference:** `lib/features/home/presentation/widgets/post/reaction_pill.dart`, `lib/features/home/presentation/widgets/post/top_comments_card.dart` — these are the social primitives. Build on them, don't reinvent them.

---

## TIER 3: EXECUTION RULES

> These prevent implementation drift. Violation is a build-breaking offense.

---

### Principle 11: One Token System

**Statement:** All design tokens live in `lib/design_system/`, are imported everywhere, and are never redefined, duplicated, or overridden.

**Rationale:** The current codebase has THREE competing radius systems: `PandlyRadii` (core, standard=17), `PandlyRadius` (design_system, standard=20), and `RoluGlassRadii` (glass, standard=20). This means "standard radius" means three different things depending on which file you imported. This is not a minor issue — it means cards, buttons, and glass surfaces have subtly different corner treatments that users perceive as "something feels off" without being able to identify why. Wendy Owen's principle — "Design systems must evolve with the product, not against it" — means the token system must be singular and authoritative, even as values change.

**Success Metric:** `lib/core/theme/` directory is deleted or contains only re-exports from `design_system/`. Every `.dart` file that uses a color, radius, spacing, or typography value imports from `design_system/`. No inline `Color(0x...)` or `BorderRadius.circular(...)` exists outside the design_system directory.

**Anti-Pattern:** `BorderRadius.circular(16)` in a widget file. This bypasses the token system and creates a value that cannot be updated globally.

**Code Reference:** `lib/design_system/colors/pandly_colors.dart`, `lib/design_system/geometry/pandly_geometry.dart`, `lib/design_system/typography/pandly_typography.dart`, `lib/core/motion/pandly_motion.dart` — these four files are the complete token system.

---

### Principle 12: Spring Budget

**Statement:** Maximum 3 concurrent spring animations at any given time across the entire viewport.

**Rationale:** The human visual system can track approximately 3 independent motion streams before cognitive overload (Pylyshyn's object tracking limits). The codebase currently defines 4 springs, but in practice, a dock morph, a card press, and a glass tint transition could fire simultaneously. Bill Buxton's principle — "The goal of design is to minimize the time between intent and action" — means motion should clarify, not confuse. When too many things move at once, the user's attention fragments and the interface feels chaotic rather than responsive.

**Success Metric:** At no point during any user interaction do more than 3 spring-driven animations run simultaneously. Profiler confirms ≤ 3 active `AnimationController` instances during any frame.

**Anti-Pattern:** Animating the dock, a card, a sticker, and a glass tint simultaneously because "they're all small." Three is the maximum. Choose which two matter most and defer the third.

**Code Reference:** `lib/core/motion/pandly_motion.dart` — four springs defined. At most three can be active simultaneously. The fourth (`jellySpring`) is reserved for standalone, isolated delight moments (e.g., sticker press) that never coincide with structural animations.

---

### Principle 13: Color Authority

**Statement:** `PandlyColors` from `design_system/colors/pandly_colors.dart` is the only allowed source of color values. No hardcoded hex values exist in widget files.

**Rationale:** The core theme file defines `intenseRed` (#FF2D20), `luminousRed` (#FF3B30), and `activeOrangeRed` (#FF4B0A) — three reds that don't exist in the design_system file. Meanwhile, the design_system file defines the authoritative `redPandaEmber` (#E6533C), `emberGlow` (#FF6A4D), and `burntRed` (#C63D2F). When a developer uses `Color(0xFFFF2D20)` thinking it's "the brand red," they're using a ghost value from the wrong system. Elizabeth Churchill's insight — "Design is about making things work for people, not just making things look good" — means color consistency is a usability issue, not just an aesthetic one.

**Success Metric:** Zero `Color(0x...)` literals in any file outside `design_system/colors/`. `grep -r "Color(0x" lib/features/` returns zero results.

**Anti-Pattern:** `Container(color: Color(0x2CE6533C))` in `app_shell.dart:111` — this is a hardcoded brand red that bypasses the token system. Use `PandlyColors.redPandaEmber.withOpacity(0.17)` instead.

**Code Reference:** `lib/design_system/colors/pandly_colors.dart` — 12 named colors. Use them by name. If a color doesn't exist in this file, it doesn't exist in Pandly.

---

### Principle 14: Radius Hierarchy

**Statement:** Interactive elements use squircle geometry (PandlyExponent.squircle or higher), containers use glass radii, and cards use standard radii — never the reverse.

**Rationale:** The superellipse geometry system (`pandly_geometry.dart`) defines exponents that control the "sharpness" of corners: organic (3.5) for soft shapes, squircle (4.0) for standard interaction, button (4.2) for pressable elements, card (4.5) for containers, dock (4.6) for the dock, and modal (4.8) for overlays. This isn't arbitrary — higher exponents create sharper corners that communicate "this is actionable" to the user's visual system. Apple's HIG uses the same principle: more interactive elements have sharper corners. The current codebase uses `PandlyRadius.compact` (16) in some places and `PandlyRadius.standard` (20) in others without consistent logic about which elements get which radius.

**Success Metric:** Every interactive element uses exponent ≥ 4.0. Every container uses exponent ≤ 4.0. No card uses the same exponent as a button.

**Anti-Pattern:** A card using `PandlyExponent.button` (4.2) — cards are containers, not interactive targets. Use `PandlyExponent.card` (4.5) for cards, but note that card has a higher exponent than button, which is correct for Pandly's visual language where cards feel more "structured" than buttons.

**Code Reference:** `lib/design_system/geometry/pandly_geometry.dart` — `PandlyExponent` values. `PandlySquircleBorder` for interactive elements. `RoluGlassRadii` for glass containers.

---

### Principle 15: Typography Ladder

**Statement:** Every screen uses exactly 3 typography levels maximum — a headline, a body, and a label — chosen from the established type scale.

**Rationale:** The typography system defines 15 text styles across three voices (Diatype, Arizona, Azeret). Using all 15 on a single screen creates visual noise. Bill Buxton's principle — "Any product that needs a manual to work is broken" — extends to reading: if a user can't instantly identify what's a heading, what's body text, and what's a label, the typographic hierarchy has failed. The 3-level maximum forces designers to make clear hierarchical decisions. Susan Kare's lesson — icons (and by extension text) should have a "delightful, approachable quality" at small sizes — means even labels must be legible and intentional.

**Success Metric:** Any screen, analyzed in grayscale, shows exactly 3 distinct text weights/sizes that form a clear visual hierarchy. No screen uses more than 3 of the 15 available text styles.

**Anti-Pattern:** Using `displayLarge`, `headlineMedium`, `titleLarge`, `bodyMedium`, and `labelSmall` on the same screen. That's 5 levels — collapse to 3. The headline and display can merge; the title and body can merge.

**Code Reference:** `lib/design_system/typography/pandly_typography.dart` — 15 styles available. Choose 3 per screen. Document which 3 in the screen's file header comment.

---

## APPENDIX A: TOKEN REFERENCE TABLE

### Colors — Authoritative Values

| Token Name | Authoritative Value | Source File | Deprecated Values |
|---|---|---|---|
| `graphiteMist` | `#17191D` | `design_system/colors` | `#2E2E30` (core/theme) |
| `softGraphite` | `#1E2127` | `design_system/colors` | `#363638` (core/theme) |
| `slateGlass` | `#252A32` | Both (matches) | — |
| `mistLine` | `#313743` | Both (matches) | — |
| `redPandaEmber` | `#E6533C` | Both (matches) | — |
| `emberGlow` | `#FF6A4D` | Both (matches) | — |
| `burntRed` | `#C63D2F` | Both (matches) | — |
| `softFurOrange` | `#F08A5B` | Both (matches) | — |
| `snowWhite` | `#F5F7FA` | Both (matches) | — |
| `coolSilver` | `#A9B0BC` | Both (matches) | — |
| `mutedGray` | `#7D8592` | Both (matches) | — |
| `frostGray` | `#C8CED8` | Both (matches) | — |

**Deprecated colors (core/theme only — remove from codebase):**
| Token Name | Value | Status |
|---|---|---|
| `oledBase` | `#000000` | REPLACE with `graphiteMist` |
| `oledSurfacePrimary` | `#222224` | REPLACE with `softGraphite` |
| `oledSurfaceSecondary` | `#28282A` | REPLACE with `slateGlass` |
| `intenseRed` | `#FF2D20` | REPLACE with `redPandaEmber` |
| `luminousRed` | `#FF3B30` | REPLACE with `emberGlow` |
| `activeOrangeRed` | `#FF4B0A` | REPLACE with `softFurOrange` |

### Radii — Authoritative Values

| Token Name | Value | Context | Competing Values |
|---|---|---|---|
| `PandlyRadius.micro` | `6` | Tiny interactive | — |
| `PandlyRadius.tiny` | `8` | Small interactive | — |
| `PandlyRadius.small` | `12` | Buttons, chips | `PandlyRadii.small` = 12 (matches) |
| `PandlyRadius.compact` | `16` | Compact containers | `PandlyRadii.compact` = 15 (CONFLICT) |
| `PandlyRadius.standard` | `20` | Default radius | `PandlyRadii.standard` = 17 (CONFLICT), `RoluGlassRadii.standard` = 20 (matches) |
| `PandlyRadius.large` | `24` | Cards, panels | `PandlyRadii.large` = 20 (CONFLICT) |
| `PandlyRadius.xlarge` | `28` | Elevated panels | `PandlyRadii.elevated` = 24 (CONFLICT) |
| `PandlyRadius.xxlarge` | `32` | Hero containers | `PandlyRadii.hero` = 32 (matches) |
| `PandlyRadius.hero` | `40` | Immersive overlays | — |
| `PandlyRadius.immersive` | `48` | Full-bleed | — |

**Resolution:** `PandlyRadii` (core) is DEPRECATED. Use `PandlyRadius` (design_system) exclusively. The `compact` value resolves to 16 (not 15). The `standard` value resolves to 20 (not 17). The `large` value resolves to 24 (not 20).

### Spacing — Authoritative Values

| Token Name | Value | Use Case |
|---|---|---|
| `PandlySpacing.xs` | `4` | Tight inner padding |
| `PandlySpacing.sm` | `8` | Standard inner padding |
| `PandlySpacing.md` | `12` | Section internal spacing |
| `PandlySpacing.lg` | `16` | Standard outer padding |
| `PandlySpacing.xl` | `20` | Generous spacing |
| `PandlySpacing.xxl` | `24` | Section separation |
| `PandlySpacing.pageHorizontalPadding` | `12` | Screen edge padding |
| `PandlySpacing.topToolbarToHeaderGap` | `12` | Toolbar → header |
| `PandlySpacing.headerToHeroGap` | `8` | Header → hero element |
| `PandlySpacing.heroToQuickActionsGap` | `10` | Hero → action row |
| `PandlySpacing.sectionGap` | `14` | Between major sections |

### Springs — Authoritative Parameters

| Spring Name | Mass | Stiffness | Damping Ratio | Character | Use Context |
|---|---|---|---|---|---|
| `pillTravelSpring` | 1.0 | 320.0 | 0.81 | Elastic, contained | Pill travel, active lens |
| `dockMorphSpring` | 1.25 | 260.0 | 0.92 | Heavy, near-critical | Dock mode transitions |
| `pressFeedbackSpring` | 1.0 | 500.0 | 1.00 | Immediate, no overshoot | Button press feedback |
| `jellySpring` | 1.0 | 260.0 | 0.76 | Subtle energy | Sticker deformation, delight |

---

## APPENDIX B: COMPETITIVE POSITIONING

### vs. Discord
**Differentiation:** Discord is a utility for organized communication — servers, roles, channels. Pandly is an emotional space — circles, presence, ambient connection. Discord's UI is functional and information-dense; Pandly's UI is atmospheric and emotionally resonant. Where Discord shows you a list of channels, Pandly shows you a living surface that breathes with activity.

**UX Principle:** Progressive Disclosure (P8) — Pandly hides complexity that Discord exposes. Discord's server discovery is a list; Pandly's explore is a curated visual journey.

### vs. Instagram
**Differentiation:** Instagram is a broadcast platform — one-to-many content consumption. Pandly is a connection platform — many-to-many interaction. Instagram's Explore page is algorithmic content discovery; Pandly's explore is social discovery. Where Instagram optimizes for time-on-feed, Pandly optimizes for meaningful interactions per session.

**UX Principle:** Social by Design (P10) — Every Pandly screen has social affordances. Instagram screens are primarily content consumption surfaces.

### vs. TikTok
**Differentiation:** TikTok is a content machine — the For You page is an infinite content stream optimized for watch time. Pandly is a people platform — the feed shows who is active, what circles are alive, and where connections are forming. TikTok's creation tools are for content; Pandly's creation tools are for connection.

**UX Principle:** Delightful on Entry (P3) — TikTok hooks with content; Pandly hooks with atmosphere. The first 30 seconds of Pandly should feel like walking into a room full of friends, not watching a screen.

### vs. Character.AI
**Differentiation:** Character.AI simulates human connection through AI. Pandly facilitates real human connection through design. Where Character.AI's "conversation memory" creates an illusion of relationship, Pandly's "presence indicators" and "activity status" show real human availability.

**UX Principle:** Authentic Voice (P5) — Pandly's voice is real, not simulated. The design system must feel human, not AI-generated.

### vs. Roblox
**Differentiation:** Roblox is a platform for user-generated experiences. Pandly is a platform for user-generated social spaces. Roblox's economy is virtual goods; Pandly's economy is social capital. Where Roblox customizes avatars, Pandly customizes shared spaces.

**UX Principle:** Glass as Context (P6) — Roblox's visual language is game-like and playful. Pandly's liquid glass language communicates social hierarchy and interaction state with maturity.

### vs. Pinterest
**Differentiation:** Pinterest is a visual bookmarking tool — save ideas for later. Pandly is a social discovery tool — find people and spaces now. Pinterest's mood boards are private collections; Pandly's circles are shared experiences. Where Pinterest shows you pins, Pandly shows you people.

**UX Principle:** Consistent Personality (P9) — Pinterest's visual grid is organized and systematic. Pandly's bento grid is organic and alive. The personality difference must be immediately apparent.

### vs. BeReal
**Differentiation:** BeReal enforces authenticity through constraint (one photo, dual cameras, time limit). Pandly enforces authenticity through design (glass transparency, presence indicators, social affordances). BeReal's constraint is the product; Pandly's design is the product.

**UX Principle:** Authentic Voice (P5) — BeReal's authenticity is enforced by limitation. Pandly's authenticity is enabled by design. The constitution's authentic voice principle ensures Pandly never feels manufactured.

### vs. Threads
**Differentiation:** Threads is text-first simplicity built on Instagram's social graph. Pandly is atmosphere-first richness built on its own social graph. Threads inherits Instagram's audience; Pandly builds its own. Where Threads is a minimalist text feed, Pandly is an immersive social environment.

**UX Principle:** Progressive Disclosure (P8) — Threads achieves simplicity through feature limitation. Pandly achieves simplicity through progressive disclosure — showing more as the user engages, not less.

---

*This Constitution is a living document. Amendments require: (1) a documented user research finding that contradicts the principle, (2) approval from the design lead, and (3) a version bump in the document header. Principles may be added via the same process. Principles may never be silently removed.*
