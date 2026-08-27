# Pandly Information Architecture Audit
## WAVE C1 — ΩUX Audit

**Date:** 2026-08-25  
**Scope:** Full IA mapping — navigation taxonomy, hierarchy, mental models, wayfinding, information scent, competitor comparison  
**App version:** Pandly Preview (dev/master build)

---

## 1. Navigation Taxonomy

### 1.1 Complete Screen Inventory

| Screen | File | Status | Wired? | Notes |
|---|---|---|---|---|
| **HomeScreen (Active)** | `lib/features/home/presentation/screens/home_screen.dart` | ✅ Implemented | ✅ Active | Self-contained monolith with embedded dock. Entry point from `main.dart` |
| **HomeScreen (Legacy)** | `lib/features/home/presentation/home_screen.dart` | ✅ Implemented | ❌ Orphaned | Imported only by `app_shell.dart` (never loaded) |
| **AppShell** | `lib/app_shell.dart` | ✅ Implemented | ❌ Orphaned | Imports legacy HomeScreen + Explore/Chat/Profile. Not imported by `main.dart` |
| **ExploreScreen** | `lib/features/explore/presentation/explore_screen.dart` | ✅ Implemented | ❌ Dead | Only reachable via AppShell (unused) |
| **ChatScreen** | `lib/features/chat/presentation/chat_screen.dart` | ✅ Implemented | ❌ Dead | Only reachable via AppShell (unused) |
| **ProfileScreen** | `lib/features/profile/presentation/profile_screen.dart` | ✅ Implemented | ❌ Dead | Only reachable via AppShell (unused) |
| **PandlyAdaptiveDock** | `lib/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart` | ✅ Implemented | ✅ Active | Embedded in active HomeScreen |
| **AdaptiveSuperellipseDock** | `lib/design_system/dock/adaptive_superellipse_dock.dart` | ✅ Implemented | ❌ Dead | Used only by AppShell (unused) |
| **AttachmentControlCenterOverlay** | `lib/features/adaptive_dock/presentation/widgets/attachment_control_center_overlay.dart` | ✅ Implemented | ✅ Active | Triggered by profile avatar tap or '+' attachment button |
| **UtilityDeck Overlay** | Inline in `app_shell.dart` lines 140-183 | ✅ Implemented | ❌ Dead | Bottom sheet in AppShell only |
| **EmojiPickerSheet** | `lib/features/home/presentation/widgets/post/emoji_picker_sheet.dart` | ✅ Implemented | ✅ Active | Modal bottom sheet from post reactions |
| **Search Overlay** | Inline in active HomeScreen lines 325-393 | ✅ Implemented | ✅ Active | Pull-to-search + search icon trigger |
| **javascript_lab** | `lib/features/javascript_lab/presentation/screens/` | 🔲 Placeholder | ❌ Empty | Directory exists, no screens |

### 1.2 Navigation Depth (Taps to Reach Each Screen)

```
App Launch
  └─ ShaderWarmupOverlay → HomeScreen                    [0 taps]
       ├─ Feed content (scroll)                           [0 taps]
       ├─ Search overlay                                  [1 tap or pull-down]
       ├─ AttachmentControlCenter overlay                  [1 tap: avatar or + button]
       │    ├─ Profile photo (Hero)                        [1 tap in overlay]
       │    └─ Settings button                             [1 tap in overlay → closes overlay]
       ├─ Emoji picker                                    [2 taps: react → emoji]
       ├─ Surprise cards (Meet/Voice/Drifting Bottle)     [1 tap, but no destination wired]
       ├─ Popular Posts (Live Rooms)                       [1 tap, but no destination wired]
       ├─ Popular Circles (Join button)                    [1 tap, toggle only]
       ├─ Banner carousel (auto-advance)                   [0 taps]
       ├─ Feed tabs (For You/Latest/...)                   [1 tap, filter only]
       └─ Category chips (All/Videos/Poll/Audios)          [1 tap, filter only]

Dock Navigation (5 items, all in PandlyAdaptiveDock):
  ├─ Home (index 0)       — already active
  ├─ Circles (index 1)    — switches to same HomeScreen (no-op routing)
  ├─ Create (index 2)     — morphs dock to composer mode
  ├─ Chats (index 3)      — switches to same HomeScreen (no-op routing)
  └─ Profile (index 4)    — switches to same HomeScreen (no-op routing)
```

**Critical Finding:** All 5 dock destinations route to the **same HomeScreen widget**. The dock morphs between navigation/composer modes but never navigates to a different screen. ExploreScreen, ChatScreen, and ProfileScreen exist but are completely unreachable.

### 1.3 Back Navigation Consistency

| Context | Back/Close Mechanism | Consistent? |
|---|---|---|
| Search overlay | Tap backdrop OR close button (×) | ✅ Yes |
| AttachmentControlCenter | Swipe-down OR backdrop tap OR rotating × button | ✅ Yes |
| Emoji picker | Tap backdrop OR swipe down (modal route) | ✅ Yes |
| Composer mode | Swipe-down gesture OR close button (×) | ✅ Yes |
| Screen-level back | N/A — single-screen app | N/A |

### 1.4 Deep Link Support

**None.** Zero deep link infrastructure:
- No `GoRouter`, `AutoRoute`, or `Navigator 2.0`
- No `onGenerateRoute` in `MaterialApp`
- No URI/scheme handling
- No named routes anywhere
- Only `Navigator.push` usage is the emoji picker sheet (`emoji_picker_sheet.dart:15`)

---

## 2. Information Hierarchy

### 2.1 Active HomeScreen — Content Hierarchy

```
PRIMARY (Above fold, first paint):
├─ ProfileStatusHeader (avatar + username + online status + 3 action buttons)
├─ SpaceRiveHero (Rive animation)
└─ PandlySurpriseCardsDeck (Meet / Voice / Drifting Bottle)

SECONDARY (Below fold, first scroll):
├─ PopularPostsSection (Live Rooms — 5-room bento layout)
└─ PopularCirclesSection (Community circles — horizontal carousel)

TERTIARY (Deep scroll):
├─ BannerCarousel (auto-advancing promos)
├─ PandlyFeedTabs (For You / Latest / From My Circle / People I Follow)
├─ FeedCategoryChips (All / Videos / Poll / Audios)
└─ PostCard feed (mock posts)
```

**Visual hierarchy assessment:**
- ✅ Profile header is correctly dominant (top-left, highest visual weight)
- ✅ Surprise cards are eye-catching (color contrast, sticker positioning)
- ⚠️ Live Rooms section is heavy — 5 bento cards stacked vertically with no horizontal break
- ⚠️ Feed tabs + category chips are redundant filtering layers stacked on top of each other
- ❌ No clear "what should I do next" signal — the screen tries to be everything

### 2.2 Content Density Analysis

| Section | Density | Verdict |
|---|---|---|
| ProfileStatusHeader | Balanced | ✅ 42dp avatar + 3 action buttons is ergonomic |
| SpaceRiveHero | Sparse | ⚠️ Full-width Rive animation with no interaction — decorative overhead |
| SurpriseCardsDeck | Balanced | ✅ 3 compact cards, good information-per-pixel |
| PopularPostsSection | Dense | ⚠️ 5 room cards + filter pills + section header = heavy cognitive load |
| PopularCirclesSection | Balanced | ✅ Horizontal scroll, one card visible at a time |
| BannerCarousel | Sparse | ✅ One banner visible, auto-advance is passive |
| FeedTabs + Chips | Dense | ⚠️ Two separate filter mechanisms stacked — users must parse both |
| PostCard Feed | Dense | ✅ Standard social feed pattern, familiar |

### 2.3 Progressive Disclosure

**Implemented:**
- Pull-to-search reveals search bar (good — Luke Wroblewski pattern)
- Dock morphs between navigation and composer modes
- Surprise cards hint at deeper features (Meet, Voice, Drifting Bottle) but don't navigate anywhere

**Missing:**
- No "see all" navigation for Popular Posts (the "Ver todos →" link in circles calls `onSeeAllTap` which is null)
- No post detail screen — tapping a post has no destination
- No room detail screen — tapping a live room has no destination
- No circle detail screen — tapping a circle card has no destination
- No profile editing — avatar tap opens AttachmentControlCenter, not a profile page

---

## 3. Mental Model Analysis

### 3.1 Navigation vs Social App Expectations

| User Expectation | Pandly Reality | Match? |
|---|---|---|
| Bottom tab bar switches between distinct screens | All 5 tabs show the same HomeScreen | ❌ Broken |
| Profile tab shows my profile | Profile tab re-renders HomeScreen | ❌ Broken |
| Chat tab shows conversations | Chat tab re-renders HomeScreen | ❌ Broken |
| Explore/Discover tab shows browseable content | Explore tab re-renders HomeScreen | ❌ Broken |
| Center button opens creation flow | Center '+' morphs dock to composer | ⚠️ Partial |
| Pull down to search | Pull-to-search works correctly | ✅ Match |

### 3.2 Create Flow Intuitiveness

The Create flow has **two competing implementations**:

1. **Active HomeScreen (PandlyAdaptiveDock):** '+' morphs the dock into a text composer with attachment button and voice recording. This is accessible but:
   - No template picker (unlike the AppShell version)
   - No content type selection (text, image, poll, audio)
   - The morph animation is sophisticated but the destination is unclear — "what am I creating?"

2. **AppShell (dead):** '+' toggles between navigation and composer mode, and the UtilityDeck bottom sheet shows Dice, Voice, Music, Sticker tools. This is also never reached.

**Verdict:** Users will discover the '+' opens a text field, but there's no guidance on what to create or how the output appears.

### 3.3 Chat+ Position

The Chat dock item (index 3) is positioned at the 4th slot. In the active HomeScreen:
- It's labeled "Chats" but renders the same HomeScreen
- The `ChatScreen` component exists (with mock messages) but is never instantiated from the active flow
- The `AppShell` would route to `ChatScreen(messages: _chatMessages)` but AppShell is dead

**Mental model mismatch:** Users expect a chat list or inbox. They get the home feed again.

### 3.4 Profile/Settings Split

The profile/settings architecture is fragmented:

1. **ProfileScreen** (dead) — shows avatar, username, locale picker, design system version
2. **AttachmentControlCenter overlay** (active) — triggered by tapping the profile avatar in the header, shows diamonds/coins/upgrades/media player/profile+settings/storage
3. **ProfileStatusHeader** — the avatar tap opens AttachmentControlCenter, not a profile view

The `_ProfileAndSettingsBentoColumn` in the overlay has a "Switch Language" button that calls `onSettingsTap`, which dismisses the overlay. There's no actual settings screen.

**Verdict:** Tapping your own avatar opens a control center with game currencies and a media player — not what users expect from a profile tap.

---

## 4. Wayfinding

### 4.1 "Where Am I?" Indicators

| Mechanism | Present? | Effective? |
|---|---|---|
| Active dock item highlight | ✅ LiquidGlassLens protrudes on active tab | ✅ Yes |
| Screen title / header | ❌ No persistent screen title | ❌ No |
| Breadcrumb | ❌ None | ❌ No |
| Status bar integration | ❌ None | ❌ No |

**Problem:** When users tap different dock items and see the same screen, there's no way to tell if navigation happened. The dock lens moves but the content doesn't change.

### 4.2 Back/Close Affordance

- ✅ Search overlay: Close button (×) + backdrop tap
- ✅ AttachmentControlCenter: Rotating close button + backdrop tap + swipe-down
- ✅ Composer mode: Close button (×) + swipe-down
- ✅ Emoji picker: Modal dismiss (standard)
- ⚠️ No system back button handling documented
- ❌ No "back to top" affordance in long feeds

### 4.3 Dead Ends

| Dead End | Severity | File Reference |
|---|---|---|
| Surprise cards (Meet/Voice/Drifting Bottle) — tap handlers are null | 🔴 P0 | `pandly_surprise_cards_deck.dart:19-24` |
| Live Rooms — `onRoomTap` parameter is null | 🔴 P0 | `popular_posts_section.dart:47-49` |
| Circle cards — `onCircleTap` parameter is null | 🔴 P0 | `popular_circles_section.dart:38-39` |
| "Ver todos →" link in Circles section — `onSeeAllTap` is null | 🔴 P0 | `popular_circles_section.dart:40` |
| Post header tap — `onHeaderTap: () {}` (no-op) | 🔴 P0 | `post_card.dart:37` |
| Post more button — `onMoreTap: () {}` (no-op) | 🟡 P1 | `post_card.dart:38` |
| Post comments — `onCommentsTap: () {}` (no-op) | 🟡 P1 | `post_card.dart:45` |
| GIF Stickers button — `onGifButtonTap ?? () {}` | 🟡 P1 | `profile_status_header.dart:216` |
| Messages button — `onMessagesTap ?? () {}` | 🟡 P1 | `profile_status_header.dart:195` |
| Groups button — `onGroupsTap ?? () {}` | 🟡 P1 | `profile_status_header.dart:202` |
| Notifications button — `onNotificationsTap ?? () {}` | 🟡 P1 | `profile_status_header.dart:35` |
| Bento "Start Roleplay" — routes to composer (not roleplay) | ⚠️ P2 | `home_screen.dart:88` (legacy) |
| Bento "Roll D20" — `onTap: () {}` | 🟡 P1 | `home_screen.dart:94` (legacy) |
| Bento "AI Storyteller" — no tap handler | 🟡 P1 | `home_screen.dart:99-121` (legacy) |
| Utility deck tools (Dice/Voice/Music/Sticker) — all close deck | ⚠️ P2 | `app_shell.dart:202-204` (dead) |

### 4.4 Search/Discovery Path

- ✅ Pull-to-search works (iOS Spotlight pattern)
- ✅ Search icon in header opens same search overlay
- ❌ Search field has no backend — `hintText: 'Busca mundos, personas o historias...'` but no search results screen
- ❌ No trending/discover section independent of the home feed
- ❌ ExploreScreen exists but is unreachable

---

## 5. Information Scent

### 5.1 Label/Icon Accuracy

| Navigation Item | Label | Icon | What User Expects | What They Get | Scent Match |
|---|---|---|---|---|---|
| Home | "Inicio" | home_rounded | Home feed | Home feed | ✅ Match |
| Circles | "Círculos" | bubble_chart_rounded | Community/circle browser | Same home feed | ❌ Broken |
| Create | "Crear" | add_rounded | Content creation | Composer morphs in dock | ⚠️ Partial |
| Chats | "Chats" | chat_bubble_outline | Message inbox | Same home feed | ❌ Broken |
| Profile | "Perfil" | person_rounded | User profile | Same home feed | ❌ Broken |

### 5.2 Misleading Navigation Items

1. **"Chats" dock item** — labeled and iconed as chat, but shows home feed. High confusion risk.
2. **"Círculos" dock item** — the Popular Circles section exists ON the home screen already, making a separate "Círculos" tab feel redundant even if it worked.
3. **Profile avatar tap** — tapping your own avatar opens the AttachmentControlCenter (game currencies, media player, storage) instead of a profile view. Users expect profile editing.
4. **"Ver todos →"** — visible text link that does nothing (null callback).
5. **Surprise cards** — "Meet", "Voice", "Drifting Bottle" suggest feature access but have no destinations.

### 5.3 Section Promise vs Delivery

| Section | Label/Promise | Delivers? |
|---|---|---|
| "Salas en vivo" (Live Rooms) | Suggests live, joinable rooms | ❌ Cards are static mockups, no join/enter action |
| "Círculos destacados" | Suggests browsable communities | ⚠️ Shows cards but "Ver todos" is broken, join toggle works but leads nowhere |
| "For You / Latest / From My Circle / People I Follow" | Suggests personalized feed filtering | ⚠️ Tabs switch but content doesn't change (mock data) |
| "All / Videos / Poll / Audios" | Suggests content type filtering | ⚠️ Chips animate but don't filter |
| Search bar ("Busca mundos, personas o historias...") | Suggests universal search | ❌ No search results implementation |

---

## 6. Competitor IA Comparison

### 6.1 Navigation Pattern Comparison

| Pattern | Instagram | TikTok | Discord | Snapchat | Pandly |
|---|---|---|---|---|---|
| Bottom tabs | 5 (Home, Search, Create, Reels, Profile) | 4 (Home, Friends, +, Inbox, Profile) | 3-4 (Messages, Explore, +, Profile) | 3-4 (Camera, Chat, Stories, Map) | 5 (Home, Circles, +, Chats, Profile) |
| Tab function | Each tab = distinct screen | Each tab = distinct screen | Each tab = distinct screen | Each tab = distinct screen | **All tabs = same screen** |
| Center action | Camera/Reels | Create (+) | Create (+) | Camera | Morphs to composer |
| Profile tab | Own profile + settings | Own profile + settings | User settings/profile | Snapcode + settings | **Home feed (broken)** |
| Search/discovery | Dedicated Explore tab | Dedicated Discover | Dedicated Explore | Dedicated Map/Search | Pull-to-search overlay only |
| Chat access | DM icon in header | Inbox tab | Primary tab | Chat tab | Chat tab (broken) |

### 6.2 What Pandly Does Differently (Unique/Divergent)

1. **LiquidGlassLens dock** — Physical spring-based tab indicator with gelatinous deformation. Unique, no competitor has this.
2. **AttachmentControlCenter overlay** — Game-currency bento grid (diamonds, coins, upgrades) triggered from profile avatar. Unique hybrid of Control Center + gaming dashboard.
3. **Surprise Cards deck** — Meet/Voice/Drifting Bottle quick-access cards. Discord-like " Activities" but inline.
4. **Single-screen architecture** — All navigation is within one screen via state management. No competitor does this.
5. **UtilityDeck** — Tool panel (Dice, Voice, Music, Sticker) accessible from create flow. Roleplay-specific feature.

### 6.3 IA Gaps vs Competitors

| Gap | Impact | Pandly Status |
|---|---|---|
| Dedicated profile screen | Users can't view/edit their profile | ❌ Missing (exists but unwired) |
| Dedicated chat/messaging screen | Users can't access conversations | ❌ Missing (exists but unwired) |
| Dedicated explore/discover screen | Users can't browse beyond home feed | ❌ Missing (exists but unwired) |
| Post detail view | Users can't read full posts or see comments | ❌ Missing entirely |
| Room/space detail view | Users can't join live rooms | ❌ Missing entirely |
| Circle/community detail view | Users can't browse community content | ❌ Missing entirely |
| User-to-user profile view | Users can't view other profiles | ❌ Missing entirely |
| Notification system | Users have no notification center | ❌ Missing entirely |
| Settings/account management | Users can't change account settings | ❌ Missing entirely |
| Content creation flow (multi-step) | Create is just a text field, no templates/media | ❌ Missing (templates in dead AppShell) |

---

## 7. Recommendations

### P0 — Critical (Blocks Core Functionality)

| # | Recommendation | Rationale | Files to Modify |
|---|---|---|---|
| 1 | **Wire AppShell as the real navigation shell** | Three screens (Explore, Chat, Profile) exist but are unreachable. AppShell already has the routing logic. | `main.dart:52-54` → import AppShell instead of HomeScreen directly |
| 2 | **Implement screen routing in AppShell's switch statement** | AppShell has `_selectedIndex` and a switch, but case 2 routes to HomeScreen instead of ExploreScreen. Fix the mapping. | `app_shell.dart:83-84` → change `HomeScreen` to `ExploreScreen` |
| 3 | **Connect all dead tap handlers** | 15+ tap callbacks are `() {}` (no-op). At minimum, wire surprise cards, live rooms, circles, and post interactions to their respective detail screens. | `pandly_surprise_cards_deck.dart`, `popular_posts_section.dart`, `popular_circles_section.dart`, `post_card.dart` |
| 4 | **Create post detail screen** | Users tap posts but nothing happens. A post detail screen is table-stakes for any social app. | New file: `lib/features/home/presentation/screens/post_detail_screen.dart` |
| 5 | **Create room/space detail screen** | Live rooms are a primary content type but have no entry point beyond the card. | New file: `lib/features/home/presentation/screens/room_detail_screen.dart` |

### P1 — Important (Degraded UX)

| # | Recommendation | Rationale | Files to Modify |
|---|---|---|---|
| 6 | **Unify the two HomeScreen implementations** | Two `HomeScreen` classes exist — one complex (with AdaptiveDockController), one legacy (with Bento grid). Only one is used. Delete or merge. | `lib/features/home/presentation/home_screen.dart` (legacy) — delete or refactor |
| 7 | **Unify the two dock implementations** | `PandlyAdaptiveDock` (active) and `AdaptiveSuperellipseDock` (dead) serve the same purpose. Consolidate. | `lib/design_system/dock/adaptive_superellipse_dock.dart` — deprecate |
| 8 | **Implement the "Ver todos →" navigation** | Visible link with null callback. Wire to circle list screen or remove. | `popular_circles_section.dart:215-228` |
| 9 | **Add a profile view as the Profile tab destination** | The ProfileScreen exists but is only reachable from dead AppShell. Wire it or create a proper profile screen with user posts, followers, settings. | `app_shell.dart:91` or new profile screen |
| 10 | **Add search results screen** | The search overlay opens but has no results view. Create a search results screen that responds to the query. | New file + wire to `home_screen.dart:356-363` |
| 11 | **Separate "Chats" from home feed** | The Chat tab should show a conversation list, not the home feed. Wire `ChatScreen` or create a chat list screen. | `app_shell.dart:87` or new chat list |
| 12 | **Add back button / system navigation handling** | No `WillPopScope` or `PopScope` anywhere. Android back button behavior is undefined. | `main.dart` or per-screen |

### P2 — Nice-to-Have (Polish)

| # | Recommendation | Rationale | Files to Modify |
|---|---|---|---|
| 13 | **Add screen titles / headers** | No persistent "where am I" indicator beyond the dock lens. Add subtle screen titles or breadcrumbs. | Per-screen |
| 14 | **Implement feed tab filtering** | `PandlyFeedTabs` and `FeedCategoryChips` switch visually but don't filter content. Connect to data layer. | `pandly_feed_tabs.dart`, `feed_category_chips.dart`, `post_models.dart` |
| 15 | **Implement deep links** | Add `GoRouter` or similar for shareable URLs, push notifications, and external entry points. | New routing layer |
| 16 | **Add notifications screen** | Header has a notifications button (`onNotificationsTap`) but no screen exists. | New file |
| 17 | **Add settings screen** | AttachmentControlCenter has a settings button but no settings page. The ProfileScreen has a locale picker but no other settings. | New file or expand `profile_screen.dart` |
| 18 | **Clean up javascript_lab** | Empty `screens/` directory suggests abandoned feature. Remove or implement. | `lib/features/javascript_lab/` |
| 19 | **Add onboarding/first-run flow** | No first-run experience. Users land directly in the home feed with no context. | New files |
| 20 | **Implement the UtilityDeck tools** | Dice, Voice, Music, Sticker tools are shown in the dead AppShell overlay but do nothing. | `app_shell.dart:173-177` (if AppShell is wired) |

---

## Appendix A: Navigation Flow Diagram (Text)

```
┌─────────────────────────────────────────────────────────────────┐
│                         main.dart                                │
│                    ShaderWarmupOverlay                           │
│                         HomeScreen                               │
│              (features/home/presentation/screens/)               │
└─────────────────────┬───────────────────────────────────────────┘
                      │
         ┌────────────┴────────────┐
         │    PandlyAdaptiveDock    │
         │  (5 destinations, all   │
         │   render same screen)   │
         └────────────┬────────────┘
                      │
    ┌─────┬─────┬─────┼─────┬─────┐
    │     │     │     │     │     │
  Home  Circles +    Chats Profile
  (0)   (1)   (2)   (3)   (4)
    │     │     │     │     │
    │     │     │     │     │
    └──┬──┘  Create  └──┬──┘
       │   (composer    │
       │    morph)      │
       │                │
       └───────┬────────┘
               │
    ┌──────────┴──────────┐
    │    Same HomeScreen   │
    │  (no routing occurs) │
    └──────────────────────┘

DEAD PATHS (AppShell):
┌──────────────┐     ┌──────────────┐
│   AppShell   │────→│ ExploreScreen│ (unreachable)
│  (not wired) │     └──────────────┘
│              │────→│  ChatScreen  │ (unreachable)
│              │     └──────────────┘
│              │────→│ ProfileScreen│ (unreachable)
└──────────────┘     └──────────────┘
```

## Appendix B: File Reference Index

| Issue | File | Line(s) |
|---|---|---|
| main.dart routes to HomeScreen directly, bypassing AppShell | `lib/main.dart` | 52-54 |
| AppShell imports dead screens | `lib/app_shell.dart` | 10-13 |
| AppShell case 2 renders HomeScreen instead of ExploreScreen | `lib/app_shell.dart` | 83-84 |
| AppShell case 4/5 renders ProfileScreen (dead) | `lib/app_shell.dart` | 90-92 |
| Two HomeScreen classes exist | `lib/features/home/presentation/screens/home_screen.dart` + `lib/features/home/presentation/home_screen.dart` | — |
| Two dock implementations | `lib/features/adaptive_dock/presentation/widgets/pandly_adaptive_dock.dart` + `lib/design_system/dock/adaptive_superellipse_dock.dart` | — |
| Post header tap is no-op | `lib/features/home/presentation/widgets/post/post_card.dart` | 37 |
| Live room tap handlers are null | `lib/features/home/presentation/widgets/popular_posts_section.dart` | 47-49 |
| Circle tap handlers are null | `lib/features/home/presentation/widgets/popular_circles_section.dart` | 38-39 |
| "Ver todos" link is null | `lib/features/home/presentation/widgets/popular_circles_section.dart` | 40 |
| Surprise card taps are null | `lib/features/home/presentation/widgets/pandly_surprise_cards_deck.dart` | 19-24 |
| GIF/Messages/Groups/Notifications buttons are no-ops | `lib/features/home/presentation/widgets/profile_status_header.dart` | 195-216 |
| ProfileScreen is only locale picker + version tag | `lib/features/profile/presentation/profile_screen.dart` | 1-133 |
| ExploreScreen has no search, just a world list | `lib/features/explore/presentation/explore_screen.dart` | 1-80 |
| ChatScreen is a static message list | `lib/features/chat/presentation/chat_screen.dart` | 1-63 |
| javascript_lab/screens/ is empty | `lib/features/javascript_lab/presentation/screens/` | — |
| Feed tabs have no filtering logic | `lib/features/home/presentation/widgets/pandly_feed_tabs.dart` | 107 |
| Category chips have no filtering logic | `lib/features/home/presentation/widgets/feed_category_chips.dart` | 49-57 |

---

*Audit conducted by opencode. All findings are based on static code analysis of the Pandly Flutter codebase at `/home/antoineceo/Descargas/PANDLY/lib/`.*
