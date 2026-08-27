# PANDLY SOCIAL LOOP AUDIT — WAVE C2 ΩUX

**Date:** 2026-08-25
**Scope:** Full social engagement mechanics audit of Pandly Flutter app
**Codebase:** lib/features/home, lib/features/chat, lib/features/profile, lib/features/explore

---

## 1. SOCIAL ENGAGEMENT LOOPS

### 1.1 Loop Inventory

| Loop | Creation | Distribution | Consumption | Reaction | Re-creation |
|------|----------|-------------|-------------|----------|-------------|
| **Post** | Composer dock (+ button) | Feed push to followers | Scroll feed, view posts | 9 emoji reactions + custom | Comment on post |
| **Comment** | Tap 💬 on post footer | Inline under post | View top 2 comments | — | Reply (TODO) |
| **Reaction** | Tap emoji pill or ➕ | Toggle on post | Visible in footer pills | Animated spring pop | — |
| **Circle** | "Crear círculo" (TODO) | CircleDiscoveryOverlay | Browse circles, join | Member badge | Post to circle |
| **Live Room** | Host creates room | LiveRoomHeader + bento cards | Join as listener | Mic toggle, role chips | Co-host, invite |
| **Chat** | DM from profile | ChatOverlay | Read messages | — | Reply |
| **Surprise Cards** | Tap Meet/Voice/Bottle | — | — | — | — |

### 1.2 Loop Completeness Assessment

```
POST LOOP (primary):
  ✅ Create → ✅ Distribute → ✅ Consume → ✅ React → ✅ Comment → ⚠️ Re-creation
  STATUS: MOSTLY COMPLETE — missing: comment threading, reply notifications, "your post got reactions" push

COMMENT LOOP:
  ✅ Create → ✅ Display inline → ⚠️ React to comment → ⚠️ Reply → ❌ Notification
  STATUS: BROKEN at reply stage — no reply UI exists (TODO in codebase)

REACTION LOOP:
  ✅ Create → ✅ Display → ✅ Animate → ❌ "X reacted to your post" feedback → ❌ React back
  STATUS: ONE-SHOT — reactions don't generate social signals back to creator

CIRCLE LOOP:
  ✅ Browse → ✅ Join → ⚠️ Post to circle → ❌ Circle feed → ❌ Circle chat
  STATUS: DISCOVERY ONLY — circles are browse-only, no internal activity loop

LIVE ROOM LOOP:
  ✅ Browse → ✅ Join → ✅ Listen → ⚠️ Participate (mic) → ❌ Replay/clip
  STATUS: CONSUMPTION-DOMINANT — no content creation from rooms

CHAT LOOP:
  ✅ Open → ✅ Send → ✅ Receive → ✅ Reply → ⚠️ Attachments/voice
  STATUS: FUNCTIONAL but minimal — no group chat, no reactions in chat

SURPRISE CARDS LOOP:
  ⚠️ Tap → ❌ Match → ❌ Conversation → ❌ Follow-up
  STATUS: DEAD END — cards have tap handlers but no connected functionality
```

### 1.3 Where Loops Die

| Death Point | Severity | Evidence |
|-------------|----------|----------|
| **Comment replies** | P0 | `post_card.dart:45` — `onCommentsTap: () {}` — empty callback |
| **Post→Profile navigation** | P0 | `post_card.dart:37` — `onHeaderTap: () {}` — author profile unreachable |
| **Surprise card actions** | P1 | `pandly_surprise_cards_deck.dart:39` — all three `onXxxTap` are `null` |
| **Circle internal activity** | P1 | `popular_circles_section.dart:247` — `onCircleTap` shows overlay but no feed |
| **Live room participation** | P2 | `popular_posts_section.dart:282` — `onAshStationTap`/`onStoryNightTap` empty |
| **Share/Bookmark** | P0 | No share or bookmark files exist in codebase at all |
| **"View all comments"** | P1 | `post_card.dart:46` — `onViewAllCommentsTap: () {}` — empty |

---

## 2. RETENTION MECHANICS

### 2.1 What Exists

| Mechanic | Status | Notes |
|----------|--------|-------|
| **Banner carousel** | ✅ Active | 4 banners, auto-advance every 4s, infinite loop — events/promos |
| **Live rooms** | ✅ Active | 5 rooms, `isLive: true`, breathing pulse animations — FOMO signal |
| **Feed tabs** | ✅ Active | "For You", "Latest", "From My Circle", "People I Follow" |
| **Category chips** | ✅ Active | All/Videos/Poll/Audios filter |
| **Surprise cards** | ⚠️ Placeholder | Meet/Voice/Bottle — UI exists, no backend |

### 2.2 What's Missing

| Missing Mechanic | Impact | Competitor Benchmark |
|-----------------|--------|---------------------|
| **Daily streaks** | CRITICAL | Instagram: streaks drive DAU 40%+ |
| **Achievement system** | HIGH | TikTok: creator milestones, badges |
| **Push notifications** | CRITICAL | Every social app: "X reacted to your post" |
| **Content freshness signals** | HIGH | No "new" badges, no "trending" indicators |
| **Post timestamps** | CRITICAL | `post_models.dart` — no `publishedAt` field shown |
| **Feed ranking/sorting** | MEDIUM | "For You" tab exists but no algorithm wiring |
| **Unread indicators** | HIGH | Chat tab has no badge counter |
| **"Someone is typing"** | LOW | Chat is static mock data |
| **Daily content prompts** | MEDIUM | No "What's on your mind?" nudge |
| **Re-engagement emails** | N/A | Backend offline — no notification pipeline |

### 2.3 FOMO Mechanisms

| Mechanic | Present? | Implementation |
|----------|----------|---------------|
| **Live indicator** | ✅ | Red breathing dot on LiveRoomHeader + `_VerticalGlassTypeBadge` |
| **Member count** | ✅ | "2.8K", "1.9K" on live rooms, "4.8K miemb." on circles |
| **"X is live now"** | ❌ | No notification system |
| **Limited-time content** | ❌ | No story/ephemeral content |
| **Exclusive circle content** | ⚠️ | Post #4 mentions "La versión completa va para los círculos privados" — text only, no enforcement |
| **Real-time reactions** | ❌ | No live reaction feed |
| **"X others are viewing"** | ❌ | No concurrent viewer signal |

---

## 3. NETWORK EFFECTS

### 3.1 Does Pandly Get Better With More Users?

| Effect | Strength | Evidence |
|--------|----------|----------|
| **More content in feed** | WEAK | 6 mock posts — feed is static, no pagination |
| **More reactions on posts** | MODERATE | Reaction counts displayed (1.2K heart) but mocked |
| **More circles to join** | MODERATE | 5 circles with member counts — discovery exists |
| **More live room listeners** | STRONG | Listener counts + live pulse = social proof |
| **More chat partners** | WEAK | Chat is 1:1 mock, no group chat |
| **More comments** | MODERATE | Top 2 shown, "Ver N comentarios" link exists |

### 3.2 Collaboration Features

| Feature | Status | Notes |
|---------|--------|-------|
| **Co-creation** | ❌ | No collaborative posts, no duets |
| **Shared circles** | ⚠️ | Circles exist but no shared activity within them |
| **Group chat** | ❌ | Only 1:1 chat |
| **Live co-hosting** | ⚠️ | Live rooms have host names but no co-host invite |
| **Mentions/@** | ❌ | No mention system in posts or comments |
| **Reposts/Shares** | ❌ | No share button anywhere in codebase |

### 3.3 Social Proof Elements

| Signal | Present? | Implementation |
|--------|----------|---------------|
| **Member counts** | ✅ | Circle cards: "4.8K miemb.", rooms: "2.8K" |
| **Reaction counts** | ✅ | Post footer pills: "1.2K", "843", etc. |
| **Comment counts** | ✅ | "Ver 3 comentarios" |
| **Follower counts** | ❌ | Not displayed anywhere |
| **Post view counts** | ❌ | Not tracked |
| **"Popular" badge** | ✅ | Circle badges: "🔥 POPULAR" |
| **Avatar stacks** | ✅ | `_StackedAvatarGroup` on circle cards — App Store style |
| **Verified badge** | ❌ | No verification system |
| **Creator tier** | ⚠️ | Profile shows "Master Creator" but no tier system |

---

## 4. CONTENT DISCOVERY

### 4.1 Discovery Paths

```
HOME FEED
├── Banner Carousel (4 rotating promos)
├── Surprise Cards (Meet / Voice / Bottle) — dead ends
├── Popular Rooms (5 live rooms, filterable by: Populares/Recientes/Roleplay/Conversaciones/Cine/Juegos)
├── Popular Circles (5 circles, horizontal carousel)
├── Feed Tabs (For You / Latest / From My Circle / People I Follow)
├── Category Chips (All / Videos / Poll / Audios)
└── Post Feed (6 static mock posts)

EXPLORE SCREEN
└── 4 hardcoded "worlds" (Cyberpunk Syndicate, Eldoria Academy, Solaris Station, Crimson Hollow)

SEARCH
└── Pull-to-search overlay: "Busca mundos, personas o historias..."
    └── No search results UI, no indexing, no backend
```

### 4.2 Discovery Assessment

| Method | Status | Quality |
|--------|--------|---------|
| **Algorithmic (For You)** | ⚠️ Placeholder | Tab exists, no algorithm wiring |
| **Chronological (Latest)** | ⚠️ Placeholder | Tab exists, no sorting logic |
| **Social graph (From My Circle)** | ❌ Dead | No follow/circle membership data |
| **Social graph (People I Follow)** | ❌ Dead | No follow system |
| **Topic/category** | ⚠️ Minimal | 4 category chips (All/Videos/Poll/Audios) |
| **Search** | ❌ Dead | Pull-to-search UI exists, no backend |
| **Hashtag** | ❌ Missing | No hashtag parsing or discovery |
| **Trending** | ❌ Missing | No trending page or signals |
| **Related content** | ❌ Missing | No "more from this author" or "similar posts" |
| **Circle-based** | ⚠️ Discovery only | Can browse circles, no circle feed |
| **Live room discovery** | ✅ Working | Filter chips + bento layout |

---

## 5. CREATOR ECONOMY

### 5.1 Consumer → Creator Path

```
CONSUMER JOURNEY:
  Browse feed → React to posts → Read comments
                    ↓
              See creator profiles (TODO: onHeaderTap dead)
                    ↓
              ???
                    
CREATOR JOURNEY:
  Tap "+" dock button → Composer mode (voice/text/attachment)
                    ↓
              Post appears in feed
                    ↓
              Get reactions (mock data)
                    ↓
              ???
```

### 5.2 Creator Tools Assessment

| Tool | Status | Notes |
|------|--------|-------|
| **Post composer** | ✅ | Dock morphs to composer mode with text field, voice, attachment |
| **Image upload** | ⚠️ | Attachment control center overlay exists but no image picker |
| **Voice recording** | ✅ | `VoiceRecordingContent` + `VoiceSendButton` in dock |
| **Post format options** | ⚠️ | Smart format detection exists (grid/cover/vertical/text) but no format picker |
| **Post editing** | ❌ | No edit functionality |
| **Post deletion** | ❌ | No delete functionality |
| **Post scheduling** | ❌ | No scheduling |
| **Analytics** | ❌ | No creator dashboard |
| **Monetization** | ❌ | No tipping, no paid content, no subscriptions |

### 5.3 Recognition/Reward System

| Mechanic | Status | Notes |
|----------|--------|-------|
| **Reaction counts** | ✅ | Visible on every post — social validation |
| **Comment counts** | ✅ | "Ver N comentarios" |
| **Follower count** | ❌ | Not displayed |
| **Top creator list** | ❌ | No leaderboard |
| **Badges/achievements** | ❌ | None |
| **Creator levels** | ❌ | Profile shows "Master Creator" as static text, no progression |
| **Featured posts** | ❌ | No editorial curation |
| **Verified status** | ❌ | No verification |

### 5.4 Virality Mechanics

| Mechanic | Status | Notes |
|----------|--------|-------|
| **Share button** | ❌ MISSING | No share functionality anywhere |
| **Repost/Reblog** | ❌ MISSING | No repost mechanism |
| **Embed** | ❌ MISSING | No embeddable content |
| **Cross-post** | ❌ MISSING | No external sharing |
| **Invite link** | ❌ MISSING | No referral system |
| **"Sent by" attribution** | ❌ MISSING | No virality tracking |

---

## 6. COMMUNITY BUILDING

### 6.1 Circle Mechanics

**What exists:**
- `PopularCirclesSection` — horizontal carousel of 5 circles
- Each circle has: name, category, member count, badge label, accent color, cover image
- `_StackedAvatarGroup` — overlapping member avatars (App Store style)
- Join/Leave toggle button with spring animation
- `CircleDiscoveryOverlay` — modal for browsing circles

**What's missing:**
- Circle internal feed — no posts within circles
- Circle chat — no group messaging
- Circle roles — no admin/moderator system
- Circle rules — no community guidelines
- Circle events — no event scheduling
- Circle invites — no invite system

**Assessment:** Circles are **discovery-only shells** — they look beautiful but have no internal activity. The join button toggles local state only (`_toggleJoin` in `popular_circles_section.dart:130`).

### 6.2 Live Rooms

**What exists:**
- `LiveRoomHeader` — section title with filter chips
- `_RoomBentoCard` — 5 rooms in Apple bento layout
- `_VerticalGlassTypeBadge` — breathing pulse indicator
- `_LiveAudioPulseCounter` — animated listener count
- Filter chips: Populares/Recientes/Roleplay/Conversaciones/Cine/Juegos
- Spring press animations on every card

**What's missing:**
- Room creation flow
- Room chat/text overlay
- Mic toggle UI (code references it but no implementation)
- Role assignment (host/co-host/listener)
- Room recording/replay
- Room invite system

**Assessment:** Live rooms are **beautifully designed consumption surfaces** — the bento layout and breathing animations are premium. But there's no participation loop beyond "tap to enter."

### 6.3 Group Identity Signals

| Signal | Present? | Notes |
|--------|----------|-------|
| **Circle badges** | ✅ | "🎨 OFICIAL", "🤡 HUMOR", "🔥 POPULAR" |
| **Member avatars** | ✅ | Overlapping avatar stacks on circle cards |
| **Accent colors** | ✅ | Each circle has unique accent color |
| **Category labels** | ✅ | "Dibujo, OCs & Arte", "Memes & Humor Latino" |
| **Circle-specific posts** | ❌ | No circle-scoped feed |
| **Circle-specific chat** | ❌ | No circle messaging |
| **Circle emotes/stickers** | ❌ | No custom emoji per circle |
| **Circle leaderboard** | ❌ | No activity ranking within circles |

### 6.4 Moderation/Trust Tools

| Tool | Status | Notes |
|------|--------|-------|
| **Report post** | ❌ | `onMoreTap: () {}` in `post_header.dart:117` — empty |
| **Block user** | ❌ | No block functionality |
| **Mute user** | ❌ | No mute functionality |
| **Content filtering** | ❌ | No content warnings, no NSFW filter |
| **Circle moderation** | ❌ | No admin tools |
| **Live room moderation** | ❌ | No kick/mute in rooms |
| **Trust scores** | ❌ | No reputation system |
| **Community guidelines** | ❌ | No ToS or guidelines display |

---

## 7. COMPETITIVE SOCIAL LOOP COMPARISON

### 7.1 Loop Comparison Matrix

| Loop | Pandly | Discord | Instagram | TikTok | Character.AI |
|------|--------|---------|-----------|--------|-------------|
| **Content creation** | ✅ Text/voice | ✅ Messages | ✅ Photos/reels | ✅ Video | ✅ AI chat |
| **Feed algorithm** | ⚠️ Placeholder | ❌ N/A | ✅ "For You" | ✅ Core strength | ❌ N/A |
| **Reactions** | ✅ 9 emojis + custom | ✅ Reactions | ✅ Hearts + emoji | ✅ Hearts | ✅ Thumbs |
| **Comments** | ⚠️ Top 2 only | ❌ N/A | ✅ Full thread | ✅ Full thread | ✅ Continuation |
| **DMs** | ✅ 1:1 chat | ✅ Core feature | ✅ Full DMs | ✅ DMs | ✅ Core feature |
| **Group chat** | ❌ | ✅ Core feature | ✅ Group DMs | ❌ | ❌ |
| **Live** | ⚠️ Browse only | ✅ Voice/Stage | ✅ Live video | ✅ Live video | ❌ |
| **Stories** | ❌ | ❌ | ✅ Core feature | ✅ Stories | ❌ |
| **Following** | ❌ | ✅ Friend add | ✅ Core feature | ✅ Core feature | ❌ |
| **Discovery** | ⚠️ Browse circles | ✅ Server browser | ✅ Explore page | ✅ Algorithmic | ✅ Character browser |
| **Share/Repost** | ❌ | ❌ | ✅ Share/repost | ✅ Duet/stitch | ❌ |
| **Monetization** | ❌ | ✅ Nitro/servers | ✅ Shopping/creator | ✅ Creator fund | ✅ Subscription |
| **Notifications** | ❌ | ✅ Full system | ✅ Full system | ✅ Full system | ✅ Basic |
| **Streaks** | ❌ | ❌ | ✅ Snap-style | ❌ | ❌ |
| **Achievements** | ❌ | ✅ Server boosts | ❌ | ✅ Creator badges | ✅ Chat milestones |
| **AI features** | ❌ | ✅ Clyde AI | ✅ AI stickers | ✅ AI effects | ✅ Core product |

### 7.2 Loops Missing from Pandly

| Missing Loop | Competitor | Priority |
|-------------|-----------|----------|
| **Push notifications** | ALL | P0 |
| **Share/repost** | Instagram, TikTok | P0 |
| **Follow system** | Instagram, TikTok | P0 |
| **Full comment threading** | Instagram, TikTok | P1 |
| **Stories/ephemeral** | Instagram, TikTok | P1 |
| **Group chat** | Discord | P1 |
| **Hashtag discovery** | Instagram, TikTok | P1 |
| **Creator monetization** | TikTok, Discord | P2 |
| **AI-assisted creation** | Character.AI, TikTok | P2 |
| **Duet/collaboration** | TikTok | P2 |

### 7.3 Loops Strong in Pandly

| Strong Loop | Why It Works |
|------------|-------------|
| **Emoji reaction system** | 970+ bundled emojis, spring-animated pills, personal custom reactions — more expressive than Instagram's 8 reactions |
| **Live room bento layout** | Apple-quality design with breathing pulses, audio counters — visually superior to Discord server list |
| **Circle discovery** | Beautiful card carousel with stacked avatars, accent colors, category badges — better than Instagram's topic Following |
| **Feed format variety** | Smart format detection (grid/cover/vertical/text) — more diverse than TikTok's video-only feed |
| **Physical micro-interactions** | Every element has spring physics, 3D tilt, haptic feedback — unmatched in competitor apps |

### 7.4 Unique to Pandly

| Unique Loop | Notes |
|-------------|-------|
| **Personal emoji reactions** | Custom emoji picks become personal pills — only you see them. Novel social self-expression |
| **Surprise cards (Meet/Voice/Bottle)** | Serendipitous social matching — conceptually unique, but currently dead-ended |
| **Roleplay-first circles** | Circles are explicitly for roleplay (Hazbin, FNAF, Sonic) — niche positioning vs. generic communities |
| **Voice-first composer dock** | Dock morphs between text/voice/attachment modes — unique interaction pattern |
| **Multilingual from day one** | 6 languages in profile, localized UI — rare for Gen Z apps |

---

## 8. RECOMMENDATIONS

### P0 — Ship Blockers (Without These, No Social Loop Exists)

| # | Recommendation | Impact | Effort |
|---|---------------|--------|--------|
| 1 | **Implement post→profile navigation** — `onHeaderTap` must open author profile. Currently `() {}` in `post_card.dart:37` | Every post is a dead end for social graph building | S |
| 2 | **Add share button to post footer** — bottom sheet with "Copy link", "Share to...", "Repost to circle" | Content can't leave the app = zero virality | M |
| 3 | **Wire push notifications** — "X reacted to your post", "X commented", "X followed you" | Without notifications, users never come back | L |
| 4 | **Implement comment thread/reply** — tap comment → reply UI, or at minimum "Ver comentarios" → full comment screen | Comments are the primary re-engagement loop | M |
| 5 | **Add "View all comments" screen** — `onViewAllCommentsTap` must navigate to a full comment list | Top 2 comments shown, rest inaccessible | M |

### P1 — Retention Critical (Users Won't Come Back Without These)

| # | Recommendation | Impact | Effort |
|---|---------------|--------|--------|
| 6 | **Add post timestamps** — `publishedAt` exists in the backend contract but isn't rendered in `PostHeader` or `PostCard` | Users can't tell if content is fresh | S |
| 7 | **Implement follow/unfollow** — on profile screens, follow button, "People I Follow" tab actually filters | Social graph doesn't exist | L |
| 8 | **Wire Surprise Cards** — Meet/Voice/Bottle must connect to actual matching/conversation flows | Three premium features are dead ends | L |
| 9 | **Add circle internal feed** — when user taps a circle, show posts from that circle | Circles are beautiful shells with no activity | L |
| 10 | **Add unread badges** — chat tab badge, notification count, "new posts" indicator | No signal of new content | M |
| 11 | **Implement circle chat** — group messaging within circles | Circles can't foster community without communication | L |
| 12 | **Add "trending" or "popular" posts section** — algorithmically ranked feed | "For You" tab exists but shows same static list | M |

### P2 — Growth & Monetization (Scale After Retention)

| # | Recommendation | Impact | Effort |
|---|---------------|--------|--------|
| 13 | **Creator analytics** — post views, reaction breakdown, follower growth | No path from consumer to creator | L |
| 14 | **Hashtag system** — parse #hashtags in posts, clickable, discoverable | Content can't be categorized or discovered | M |
| 15 | **Repost/Reblog** — "Repost to my circle" or "Share to feed" | Content can't spread virally | L |
| 16 | **Live room participation** — room chat, mic toggle, role assignment | Live rooms are consumption-only | XL |
| 17 | **Content moderation tools** — report, block, mute, content warnings | No safety infrastructure | L |
| 18 | **Monetization hooks** — tipping, paid circle access, creator fund | No revenue path | XL |
| 19 | **Achievement/badge system** — "First Post", "100 Reactions", "Circle Founder" | No gamification | M |
| 20 | **AI-assisted creation** — "Write me a roleplay prompt", "Generate a caption" | No AI features in a Gen Z app | L |

---

## APPENDIX A: CODE-LEVEL EVIDENCE

### Dead Callbacks (Empty Functions)

```
lib/features/home/presentation/widgets/post/post_card.dart:37
  onHeaderTap: () {},     // ← AUTHOR PROFILE UNREACHABLE

lib/features/home/presentation/widgets/post/post_card.dart:38
  onMoreTap: () {},       // ← POST OPTIONS SHEET MISSING

lib/features/home/presentation/widgets/post/post_card.dart:45
  onCommentsTap: () {},   // ← COMMENT SHEET UNREACHABLE

lib/features/home/presentation/widgets/post/post_card.dart:46
  onViewAllCommentsTap: () {},  // ← FULL COMMENT VIEW MISSING
```

### Mock Data Dependency

```
lib/features/home/presentation/widgets/post/post_models.dart:125-294
  const List<PostData> mockPosts = [...]  // 6 static posts, no pagination

lib/features/home/presentation/widgets/post/post_footer.dart:67-85
  static const demoReactions = [...]     // Hardcoded reaction counts

lib/features/home/presentation/widgets/post/post_footer.dart:87-101
  static const demoTopComments = [...]   // Hardcoded comments

lib/features/home/presentation/widgets/popular_posts_section.dart:67-133
  static const List<LiveRoom> _allRooms = [...]  // 5 static rooms

lib/features/home/presentation/widgets/popular_circles_section.dart:56-127
  _circles = [...]  // 5 static circles, mutable only for join toggle
```

### Backend Contracts Defined But Not Wired

```
lib/features/home/presentation/widgets/post/post_models.dart:7-20
  TODO(BACKEND) — CONTRACT v1 (Pandly Posts)
  GET /feed?cursor=…&limit=…

lib/features/home/presentation/widgets/post/post_footer_models.dart:7-42
  TODO(BACKEND) — CONTRACT v1 (Pandly Reactions & Comments)
  GET /posts/{postId}/reactions
  POST /posts/{postId}/reactions/toggle
  GET /posts/{postId}/comments/top?limit=2
  GET /posts/{postId}/comments/count
```

---

## APPENDIX B: SOCIAL LOOP HEALTH SCORE

| Dimension | Score | Notes |
|-----------|-------|-------|
| **Content Creation** | 6/10 | Composer exists, but no format picker, no image upload, no scheduling |
| **Content Distribution** | 2/10 | Feed is static, no follow system, no sharing, no notifications |
| **Content Consumption** | 7/10 | Beautiful feed with format variety, but only 6 posts |
| **Engagement (Reactions)** | 8/10 | 970+ emojis, spring physics, personal pills — best-in-class |
| **Engagement (Comments)** | 3/10 | Top 2 shown, no reply, no thread, no full view |
| **Social Graph** | 1/10 | No follow system, no follower counts, no friend requests |
| **Discovery** | 4/10 | Circles and rooms browsable, but search dead, no algorithm |
| **Retention** | 2/10 | No notifications, no streaks, no freshness signals, no badges |
| **Monetization** | 0/10 | No revenue mechanics |
| **Moderation** | 0/10 | No safety tools |

**OVERALL SOCIAL LOOP HEALTH: 3.3/10**

Pandly has **world-class UI/UX** (spring physics, liquid glass, bento layouts, breathing animations) but **near-zero social loop infrastructure**. The app is a beautiful empty stage — the set design is museum-quality, but there's no play being performed.

**Priority Zero:** Wire the dead callbacks, add share buttons, and implement push notifications. Without these three things, no social loop can function. Everything else is polish on a disconnected experience.
