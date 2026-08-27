# PANDLY — Social User Journeys (ΩUX CANONICAL ARTIFACT #4)

> **Canonical status:** this file is the ΩUX deliverable of record for user journeys.
> Source of analysis: `PANDLY_USER_JOURNEYS.md` (WAVE G working paper), incorporated verbatim below without modification.

---

# PANDLY — User Journey Audit (ΩUX · WAVE G)

**Scope:** every user journey walked end-to-end through `/lib/` against the real runtime graph.
**Runtime reality check:** `main.dart:52` mounts exactly ONE screen — `HomeScreen` (`features/home/presentation/screens/home_screen.dart`). The dock moves a glass lens; **the body never changes**. There is exactly **one `Navigator.push` in the entire app**: the emoji picker (`emoji_picker_sheet.dart:15`). Zero persistence packages in `pubspec.yaml`.

**Dead code that haunts this audit:** `app_shell.dart`, `features/home/presentation/home_screen.dart` (old), `chat_screen.dart`, `explore_screen.dart`, `profile_screen.dart` — ~430 lines of *working* UI (message list, language switcher) that **nothing imports**. Two journeys below are "trapped", not missing.

Legend: ✅ works end-to-end · ⚠️ friction / cosmetic-only · ❌ dead tap or dead end

---

## J1: First Launch → First Impression (0–30s) — VERDICT: **Complete (fragile)**

Steps:
1. Cold open → shader warmup pass runs offscreen (32ms, `shader_warmup_service.dart`) → ✅ instant paint, no jank
2. Home renders: avatar header, Rive space hero animating, three glossy bento cards, live-room wall → ✅ genuine visual wow in <2s
3. User taps the panda/space hero → ❌ static decoration, no response
4. User taps **Meet / Voice / Drifting Bottle** cards (the loudest affordances on screen) → ❌ spring press animation plays, haptic fires, **then nothing** — deck is instantiated with no callbacks (`home_screen.dart:224`)
5. User taps a Live Room card ("2.8K listening") → ❌ same trap: haptic + spring, no room (`popular_posts_section.dart` wired with null callbacks at `home_screen.dart:228`)
6. User long-presses/scrolls → pull-to-search rubber band with progressive haptics → ✅ this gesture actually delivers (opens search… see J9)

Emotional curve: 📈📈 steep spike at first paint (liquid glass + Rive hero genuinely lands), 📉📉📉 cliff between second 5–20 as the three most tappable things on screen all no-op. Gen Z tolerance for dead glass ≈ two taps.

Dead ends: Surprise deck ×3, all 5 live rooms, space hero, GIF STICKERS badge (`profile_status_header.dart:216`), Messages icon (`:193`), Groups icon (`:201`).
Time-to-value: **~2s to visual hook, but first *working* interaction (reacting to a post) requires scrolling past ~2 viewports.**
Fix priority: **P0** — the wow is real; the betrayal is faster.

---

## J2: Content Consumption Loop — VERDICT: **Broken**

Steps:
1. Scroll feed → ✅ buttery (pre-warmed bounded decodes, RepaintBoundaries everywhere)
2. See post → read title/body preview → ✅ smart format detection (grid/cover/vertical/text) is genuinely good
3. Tap reaction pill → ✅ optimistic toggle, spring pop, Lottie replays once (`reaction_pill.dart:55–61`) — **the only fully alive control in the feed**
4. Tap 💬 comment pill → ❌ `onCommentsTap: () {}` hardcoded (`post_card.dart:45`)
5. Tap "Ver 3 comentarios" → ❌ `onViewAllTap` never passed (`top_comments_card.dart:57`)
6. Tap author avatar/name → ❌ `onHeaderTap: () {}` (`post_card.dart:37`)
7. Tap ⋯ more → ❌ `onMoreTap: () {}` (`post_card.dart:38`)
8. Tap any post image → ❌ no tap handler exists at all (no fullscreen viewer, no zoom)
9. Repeat → ⚠️ every one of the 6 posts shows the **identical** reaction counts and the **same two** comments ("Miss Heed" + "Gerson") — the illusion of a living feed collapses by post #3

Emotional curve: 📈 rises while reading, 📈 small peak per reaction pop, 📉 hard fall at the comment pill (the universal "engage deeper" affordance), 📉 monotone boredom once the copy-paste footer pattern is noticed.
Dead ends: comments (both entry points), author profiles, post menu, images.
Time-to-value: ~10s to first reaction; **no path deeper than skin depth exists.**
Fix priority: **P0**

---

## J3: Creation Journey (+) — VERDICT: **Broken (and it lies)**

Steps:
1. Tap center **+** in dock → ✅ dock morphs into composer, keyboard rises (`adaptive_dock_controller.dart:70–88`) — this micro-animation is excellent
2. Expect "pick template / create post" → ❌ there is no template picker, no camera, no post composition anywhere in the codebase. What opens is a **chat message composer** wearing the Create costume
3. Type text → ✅ typing works, multiline morphs dock height
4. Tap send → ✅ spinner → success checkmark (`home_screen.dart:437–441`)
5. Look for your creation in the feed → ❌ the message is cleared into the void. Nothing was created, stored, or displayed. The success animation **confirms a fiction**

Side doors: attachment button in composer → opens Control Center overlay (media, diamonds, storage) — an attachment sheet with nothing attachable to a post. Long-press mic → ❌ `onVoiceStart` is never wired by HomeScreen, so voice recording is unreachable (its cancel handler IS wired — cancelling a recording you can never start).

Emotional curve: 📈 anticipation spike at the morph (best transition in the app), 📈 rise while typing, 📉📉 freefall at "send succeeded into nothing." A fake success state is worse than a dead button: it teaches users the app lies.
Dead ends: entire journey after step 4. Templates: vaporware.
Time-to-value: never. Median abort point: ~25s.
Fix priority: **P0** — the + button is the single most prominent affordance in the product.

---

## J4: Social Connection — VERDICT: **Vaporware**

Steps:
1. See interesting user (post author, commenter alias, circle member stack) → ✅ visible
2. Tap their avatar/name → ❌ dead (`post_card.dart:37`). Commenter names aren't even tappable widgets (`top_comments_card.dart:85` renders plain text)
3. Visit profile → ❌ no profile screen exists for other users (own "profile" is a control-center overlay, see J10)
4. Follow → ❌ the string "follow" does not exist in the codebase (verified via grep). No follow model, button, or state
5. Interact → ❌ DM impossible (J7); the only social act available is reacting to a post

Emotional curve: 📈 curiosity sparked by rich identity signals (aliases, gender glyphs, avatar stacks — the *presentation* of a social graph is excellent), 📉 immediate dead stop. Every door is painted on.
Dead ends: all of them. There is no step 2.
Time-to-value: N/A — journey length is exactly 1 tap.
Fix priority: **P1** (needs navigation + profiles first).

---

## J5: Circle Discovery → Joining — VERDICT: **Broken (half-alive)**

Steps:
1. Scroll to "Círculos destacados" → ✅ strong cards: badges, member counts, stacked avatars
2. Swipe carousel → ✅ bouncing physics, lazy assets
3. Tap **Unirse** → ✅ toggles to "Miembro ✓" with haptic (`popular_circles_section.dart:130–146`) — local state only, resets on restart
4. Tap the circle card itself (expecting the circle) → ❌ `onCircleTap?.call(circle)` is null (`home_screen.dart:232` passes nothing)
5. Tap "Ver todos →" → ❌ `onSeeAllTap?.call()` null (`popular_circles_section.dart:218`)
6. Participate inside circle → ❌ no circle screen, circle feed, or circle chat exists in any form

Emotional curve: 📈 discovery delight, 📈 tiny dopamine hit on join toggle, 📉 confusion ("I'm a member… of what? where do I go?"), 📉 abandonment. Membership without a place is a broken promise.
Dead ends: card tap, "Ver todos", post-join void.
Time-to-value: join = 1 tap; **participation = impossible.**
Fix priority: **P1**

---

## J6: Live Room Experience — VERDICT: **Vaporware**

Steps:
1. See "Salas en vivo" — LIVE badges pulsing, listener counts breathing (`_LiveAudioPulseCounter`) → ✅ best-in-class live signaling, genuinely creates FOMO
2. Filter pills Populares/Recientes/Roleplay… → ⚠️ filters re-order the 5 mock rooms locally (`popular_posts_section.dart:135–154`) — the only filter in the app that does anything, and what it does is shuffle 5 items
3. Tap any room (hero 2.8K-listener stage included) → ❌ all five call null callbacks (`popular_posts_section.dart:282–347`); no room screen exists
4. Listen/participate → ❌ nothing to enter

The cruelest detail: the app ships a fully functional audio engine (`audioplayers`) — used solely to play Poker Face inside the Control Center easter egg — while every "live" room is mute.
Emotional curve: 📈📈 FOMO spike (pulsing badges work psychologically), 📉 instant rejection at first tap, 📉 cynicism when the second room also fails ("this whole thing is a facade").
Dead ends: all 5 rooms × 6 filters = 30 dead configurations.
Time-to-value: never.
Fix priority: **P1** (a stub "listening room" sheet would rescue the FOMO the cards already generate).

---

## J7: Chat Journey — VERDICT: **Vaporware (trapped)**

Steps:
1. Open chat via header Messages icon → ❌ dead (`profile_status_header.dart:193`, callback never passed)
2. Open chat via dock "Chats" tab → ❌ lens slides over the tab, `selectedIndex` updates (`adaptive_dock_controller.dart:53–58`)… and the home screen keeps rendering the home screen. Tab selection changes nothing except the lens position
3. Conversation → unreachable. `ChatScreen` **exists and works** — message bubbles, sender names, timestamps (`chat_screen.dart`) — but its only importer is `AppShell`, whose only importer is nobody
4. Reply → the dock composer *is* a reply box with send states, but it replies to no conversation; sent text evaporates (see J3)
5. Return → n/a

Emotional curve: 📈 intent forms (badges, tooltips say "Mensajes"), 📉 dead icon, 📉 lens-moving-but-nothing-happening is the worst kind of feedback — motion implying progress that never arrives.
Dead ends: both entrances; the destination itself.
Time-to-value: never.
Fix priority: **P0-adjacent / P1** — cheapest fix in the audit: wire the existing screens into an `IndexedStack`. The chat UI is already built.

---

## J8: Reaction Deep-Dive — VERDICT: **Complete** 🏆 (the one true loop)

Steps:
1. Tap ➕ pill on any post → ✅ half-screen sheet springs up with real physics (`emoji_picker_sheet.dart:93–118`)
2. Browse 523 Lottie emojis → ✅ verified: 523 JSON files in `assets/emoji`, catalog matches bundle exactly including numbering gaps (`post_footer_models.dart:117–380`)
3. Pick one → ✅ sheet pops, emoji joins aggregates if present, else becomes a **personal pill row** — a genuinely novel mechanic, correctly modeled per the backend contract docs (`post_footer.dart:141–161`)
4. Reaction appears → ✅ spring overshoot pop + emoji plays once (`reaction_pill.dart:55–61`)
5. Toggle off → ✅ count decrements, personal pill removes
6. Repeat on another post → ⚠️ state lives in each `PostFooter`'s `initState`; fine now (6 posts always mounted in a `Column`), but every post starts from the **same demo aggregate** — your ❤️ on post 1 doesn't exist on post 2, and counts are identical everywhere

Caveats keeping it from 10: picker has no search/categories/recents (523 items, one flat grid, needle-in-haystack after the first 40); no persistence, so reactions die with the process; overflow pill "+165" isn't tappable (TODO in code).
Emotional curve: 📈 steady climb — browse → pick → pop is a real micro-delight loop; ⚠️ mild fatigue scrolling 100+ rows of unlabeled animated emojis.
Dead ends: none. This journey is done.
Time-to-value: **~4 seconds.** Best TTV in the product.
Fix priority: **P2** (polish: recents row, category tabs, persistence).

---

## J9: Search & Discovery — VERDICT: **Broken (payoff withheld)**

Steps:
1. Pull down on feed → ✅ logarithmic rubber-band + progressive haptic pulses + Spotlight-style pill ("Buscar en Pandly...") at -38px (`home_screen.dart:159–190`) — arguably the best-implemented gesture in the app
2. Search bar springs in → ✅ autofocus, hint "Busca mundos, personas o historias..."
3. Type anything → ❌ `TextField` has no `onChanged`/`onSubmitted` and no results consumer. It is a text field pointed at nothing
4. Submit/expect results → ❌ no result models, no filtering, no empty-state, no "no hay resultados"
5. Dismiss → ✅ tap-outside or ✕ closes cleanly

Emotional curve: 📈📈 the pull gesture builds real anticipation (haptics escalate like a slot machine), 📉📉 total silence after typing. Building this much tension and releasing none of it converts delight into distrust.
Dead ends: the entire query lifecycle.
Time-to-value: never.
Fix priority: **P0** — client-side substring filter over `mockPosts` + circles would complete this journey in an afternoon.

---

## J10: Profile & Identity — VERDICT: **Broken (mislabeled)**

Steps:
1. View own profile → tap header avatar → ✅ something opens: the **Attachment Control Center** overlay (diamonds/coins/upgrades counters, music player, bamboo storage bar) — a game-inventory HUD, not a profile
2. Edit profile → ❌ name/avatar/gender are constructor defaults `'✶✶ 𝙼𝚒𝚜𝚜 𝙷𝚎𝚎𝚍 ✶✶'` (`home_screen.dart:452–453`); no edit surface exists
3. Switch role/character → ❌ roleplay persona switching — the core premise of a roleplay app — does not exist in code
4. Settings/language → tile labeled "Cambiar idioma" → ❌ `_onSettingsTap` just **closes the overlay** (`attachment_control_center_overlay.dart:1023–1031`). Meanwhile a fully working 6-language switcher sits trapped in dead `ProfileScreen` (`profile_screen.dart:82–89`)
5. Hero animation avatar→overlay → ✅ the one polished moment ('pandly-profile-avatar-hero' flight works)

Emotional curve: 📈 smooth Hero flight raises expectations of a profile page, 📉 "why did my avatar open a wallet?", 📉 tapping settings closes the thing you opened settings from — a loop that reads as a bug even though it's wired that way on purpose.
Dead ends: editing, identity/persona switching, actual settings, language.
Time-to-value: never (identity cannot be expressed).
Fix priority: **P1**

---

## J11: The Return Visit (Day 2) — VERDICT: **Vaporware**

Steps:
1. Open app day 2 → ✅ launches identically
2. Notice anything different → ❌ impossible. No persistence layer exists (pubspec: no shared_preferences/hive/sqlite). Reactions reset, circle joins reset, drafts lost, feed is the same 6 posts in the same order forever
3. Get pulled back → ❌ no notifications (none implemented), no badge on the dock (capability exists — `hasNotificationDot` in `glass_icon_button.dart:14` — used by no caller), no streaks, no fresh content rotation
4. Re-experience J1's dead taps → ❌ same betrayal, now predictable

Day 2 in Pandly is indistinguishable from day 1 minus the novelty. The retention loop has no input variables.
Emotional curve: 📈 faint nostalgia on reopen, 📉 flatline of recognition ("it's the exact same screen"), 📉 uninstall consideration.
Dead ends: time itself.
Time-to-value: N/A.
Fix priority: **P1** (blocked behind content/state layers, but cheap primitives — persist reactions/joins + date-seeded feed order — would create *some* delta).

---

# Journey Health Table

| # | Journey | Score /10 | Verdict | One-line diagnosis |
|---|---------|-----------|---------|--------------------|
| J1 | First Launch | **5.0** | Complete (fragile) | Real wow, then the 3 loudest buttons no-op |
| J2 | Content Consumption | **4.0** | Broken | React works; comments/profiles/images all dead |
| J3 | Creation | **2.0** | Broken | Message composer cosplaying Create; fake success |
| J4 | Social Connection | **1.0** | Vaporware | "Follow" absent from codebase entirely |
| J5 | Circle Discovery→Join | **3.0** | Broken | Join toggles; membership opens no door |
| J6 | Live Rooms | **1.0** | Vaporware | Perfect FOMO signage, zero rooms behind it |
| J7 | Chat | **1.0** | Vaporware (trapped) | Working ChatScreen unreachable by design |
| J8 | Reactions | **8.5** | Complete | The only finished journey; add persistence+recents |
| J9 | Search | **3.0** | Broken | Best gesture in app → text field into the void |
| J10 | Profile & Identity | **2.0** | Broken | Avatar opens a wallet HUD; settings closes itself |
| J11 | Return Visit | **1.0** | Vaporware | Zero persistence = Day 2 is a rerun |

**Average: 2.86 / 10** — one shipped loop (J8), two half-loops, eight facades.

---

# The Single Most Broken Journey

**J3 — Creation.** Not because it's the least complete (J4/J6/J7 are emptier), but because it's the *most deceptive*. The + button occupies the prime dock slot; tapping it delivers the app's best transition; the user invests effort typing; and the UI responds with a success checkmark — for an action that didn't happen. Dead ends frustrate; fake successes destroy trust. In a Gen Z creation-first social app, the create loop lying is existential. Every other broken journey wastes a tap; J3 wastes hope.

---

# The 5 Fixes That Unlock the Most Journey Completions

1. **Wire the dock to real screens via `IndexedStack`** (resurrect `AppShell`'s switch logic; `ChatScreen` + `ProfileScreen` already exist).
   → Unlocks J7 fully, J10 partially, un-breaks J1/J4 expectations. Cheapest fix, biggest reach: 4+ journeys.

2. **Comments sheet from the 💬 pill and "Ver N comentarios"** — one modal listing `demoTopComments` + an optimistic input box.
   → Completes J2's deepest dead end; gives authors a reason to exist; feeds J4's future profiles.

3. **Make search return results**: client-side filter over `mockPosts` titles/bodies/authors + circles + live rooms, rendered under the existing bar.
   → Converts J9 from the app's biggest tease into a full discovery loop feeding J2, J5, J6.

4. **Replace the + composer with a post composer** (text + asset pick + format auto-detect already implemented in `detectPostFormat`) and prepend to `mockPosts`.
   → Completes J3 truthfully; makes the feed mutable (first prerequisite of J11); reuses existing rendering pipeline wholesale.

5. **Add `shared_preferences` persistence for reactions, joins, drafts, and published posts + date-seeded feed shuffle.**
   → Makes J8 durable, J5 meaningful, J11 non-zero. Without this fix every other completion is amnesiac.

*Bonus (not counted): delete or mount the 434 lines of dead screens — right now the app's second-most-functional features are ghosts.*
