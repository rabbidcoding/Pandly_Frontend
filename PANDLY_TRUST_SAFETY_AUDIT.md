# PANDLY TRUST & SAFETY AUDIT — WAVE C7 ΩUX

**Date:** 2026-08-25
**Scope:** Full trust & safety audit of Pandly Flutter app (user safety, content safety, privacy, interaction safety, trust signals, legal compliance, competitive benchmarking)
**Codebase:** `lib/features/home`, `lib/features/chat`, `lib/features/profile`, `lib/features/explore`, `lib/features/adaptive_dock`
**App stage:** Pre-backend (all data mock) — **this is the cheapest moment to build safety in**
**Audience:** Gen Z social + roleplay; realistically skews 13–24, i.e., a minor-heavy user base

---

## EXECUTIVE SUMMARY

Pandly currently has **zero trust & safety surface area**. There is no age gate, no report/block/mute UI, no moderation layer, no profanity filter, no privacy settings, no crisis resources, no ToS/community guidelines acceptance flow. Every interaction surface that exists today — posts, comments, DMs, live voice rooms, and especially the **Surprise Cards (Meet / Voice / Drifting Bottle)** which are literal stranger-connection mechanics — ships with **no friction against bad actors**.

For a general-audience app this would be a serious gap. For an app whose positioning ("Gen Z roleplay", playful mascot, sticker typography) will reliably attract 13–17 year olds, it is a **launch blocker**, not a nice-to-have. App Store review (Guideline 1.2 UGC) will reject a UGC app without filtering + reporting + blocking + published terms. More importantly, the feature mix Pandly has chosen — anonymous-ish bottles, random voice pairing, live rooms with mic access — is the exact feature class that produces real-world harm headlines when shipped to minors unmoderated.

**Verdict:** 🔴 NOT SAFE TO SHIP any UGC or social matching until P0 items land. Because there is no backend yet, every recommendation below can be designed into the architecture for ~10% of the cost of retrofitting post-launch.

**Scorecard:**

| Dimension | Score | Status |
|---|---|---|
| User Safety (age gates, safe mode) | 0/10 | 🔴 Nothing exists |
| Content Safety (moderation, filtering) | 1/10 | 🟠 One orphan comment about server sync |
| Privacy (settings, block/mute, deletion) | 1/10 | 🟠 Language picker only |
| Interaction Safety (harassment, predators) | 0/10 | 🔴 Stranger features, zero guardrails |
| Trust Signals (badges, reporting, appeals) | 0/10 | 🔴 Nothing exists |
| Legal Compliance (COPPA, GDPR-K, ToS) | 0/10 | 🔴 No ToS, no guidelines, no consent flows |

---

## EVIDENCE BASE (what the code actually shows)

```
PROFILE     lib/features/profile/presentation/profile_screen.dart
            → Alias "Antoine", @antoineceo, emoji avatar, language picker.
            → NO settings screen, NO account controls, NO privacy section,
              NO block list, NO data export/delete, NO sign-out even.

CHAT        lib/features/chat/presentation/chat_screen.dart
            → Stateless ListView<String> of messages. No long-press actions,
              no report, no block, no message deletion, no media handling.

SURPRISE    lib/features/home/presentation/widgets/pandly_surprise_cards_deck.dart
CARDS       → Card 1 "Meet" (sticker Meet Chat Sorpresa)   = stranger matching
            → Card 2 "Voice" (Voz Sorpresa)                = random voice call
            → Card 3 "Drifting Bottle" (Carta Errante)     = anonymous message relay
            → All three are tap-dead-end mocks TODAY, but they're on the home
              deck as flagship features. Highest-risk surfaces in the app.

LIVE ROOMS  Per WAVE C2 audit: LiveRoomHeader, bento cards, mic toggle, role chips.
            → No host moderation tools, no hand-raise approval queue, no
              listener mute, no room-level report, no recording disclosure.

POSTS       lib/features/home/presentation/widgets/post/*
            → mockPosts with image grids, reactions, top-comments card.
            → No comment composer guardrails, no NSFW blur, no report affordance
              anywhere in post_card/post_footer/post_header.

DOCK        lib/features/adaptive_dock/presentation/widgets/voice_recording_content.dart
            → Voice capture exists in composer. No transcript filter, no length cap.

CODEBASE-WIDE grep for report/block/moderat/safety/age/consent/privacy:
            → ONE hit: post_footer.dart:27 "reported upward so the app layer can
              sync with the server." That's it. Zero safety logic in all of lib/.
```

---

## 1. USER SAFETY

### 1.1 Age Assurance Strategy

Current state: nothing. The app doesn't even ask a birthdate. This means Pandly cannot distinguish a 12-year-old from a 32-year-old, which breaks COPPA, GDPR-K, UK Age Appropriate Design Code, and makes every downstream safety decision (DM permissions, live room access, ad targeting) impossible.

**Recommended tiered age assurance** (proportionate, standard practice):

| Tier | Mechanism | Friction | When |
|---|---|---|---|
| **T0 — Self-declared DOB** | Neutral birthdate field at signup (never ask "are you 13+?" directly; use month/year pickers that don't reveal why). Gate entire app behind valid DOB. | None | Everyone, at signup |
| **T1 — Under-13 hard block** | If DOB <13: refuse account creation with neutral messaging ("Pandly isn't available in your region yet"). Do NOT create a "child mode" — running a COPPA-compliant under-13 experience (verifiable parental consent, no behavioral ads, restricted social graph) is a company-defining product decision, not a checkbox. | Low | At signup |
| **T2 — Signal-based age estimation** | For accounts declaring 13–17: run signals through a vendor (e.g., Yoti, Persona, k-ID) only if regulatory pressure demands; otherwise rely on declared age + behavioral tripwires (see 1.4). | Medium | Teens |
| **T3 — Verification for privileged actions** | Going live, hosting public rooms, or DM-ing non-mutual-follow adults may require ID/liveness via vendor. Never store raw ID images; use vendor token pass/fail only. | High | Only where legally required (e.g., UK OSA for high-risk features) |

Key design rules:
- **Never let users edit their DOB upward freely.** One change allowed, flagged, requires support review.
- **Age ≠ maturity band.** Store both declared age and computed band (under-16 / 16–17 / 18+) and drive defaults off the *band*.
- The DOB collector must be **shipped before ANY backend goes live**, because retroactively sorting an existing user base is 100x harder.

### 1.2 Identity Validation

Roleplay apps have a tension: users *want* fictional identities. Correct model:

- **Alias-first is fine** — do not force real names. Instagram/TikTok/Discord all allow pseudonyms.
- But separate two concepts:
  - **Display identity** (alias, persona, avatar) — free, creative, roleplay-safe.
  - **Account identity** (one verified human per account) — needed to stop ban evasion, brigading, and bot farms. Phone/email verification + device fingerprinting at the anti-abuse layer, invisible to normal users.
- Impersonation of real people/brands: require a report-driven takedown path plus obvious "Parody/Fan/Roleplay" self-labels for accounts mimicking notable figures.
- Verified badges (§5.1) should verify *notability*, never *real-name policy* — a verified badge on "@luna_wolf_roleplay" is fine if it proves control/authenticity of the persona.

### 1.3 Parental Controls

Realistic scoping for v1: full parental dashboards (like Bark/Aura integrations) are out of scope, but three cheap primitives matter:

1. **Family Center link (later, P2):** parent-linked view showing privacy settings and who their teen talks to *without exposing message content* — this is the Discord Quest/Family Center pattern and the industry-accepted compromise between safety and teen autonomy.
2. **Teen default lockdown (P0):** for declared 13–17 accounts, defaults ON: private-ish profile, DMs followers-only, live room listening-only, no Drifting Bottle, no Meet with strangers, safe search/blur on. Teens can relax some settings; they cannot relax them below platform floor (e.g., DMs from anyone-under-18-only cannot be opened to all-adults).
3. **Time/session nudges (P1):** take-a-break reminders late at night; daily limit setting inside the app (self-imposed), which doubles as parental-control optics for app-store review.

### 1.4 Safe Mode

A single master toggle, **default ON for teens, opt-in for adults**:

- Blurs media marked sensitive by classifier or reporter consensus (click-to-view, like IG/TikTok).
- Filters profanity/slurs in comments, DMs, bottle contents (sender sees own text normally; recipients see filtered unless sender opts out — the TikTok "you can't say that to them" pattern).
- Restricts discovery: profile not surfaced in "People you may know"/Meet pools outside age band ±2y.
- Hides adult-flagged accounts from teen search entirely.
- Tripwire escalation: if an account *receives* repeated flagged content while Safe Mode is ON, auto-tighten + prompt review.

### 1.5 Crisis Resources

Zero-cost, mandatory, and missing. A persistent entry point (Settings → Support, and auto-surfaced when classifier detects self-harm ideation in reports/messages):

- Localized hotline list (988 US, Samaritans UK, 024 Spain, etc.) keyed off device locale.
- Standardized interstitial: "If you're going through something difficult, support is available" + breathing-room animation before showing hotlines.
- Train the report flow: a "someone might hurt themselves" reason must route to resources shown to *both* reporter context and (where lawful and reviewed by trained staff) welfare-check guidance — never automated outreach.

### 1.6 Account Recovery & Takeback

Not strictly T&S but adjacent: right now there's no auth at all. When backend lands: email/Apple/Google SSO recovery, and a "hijacked account?" fast lane in Help — account takeover is one of the most-reported harm classes among teens.

---

## 2. CONTENT SAFETY

### 2.1 Moderation Strategy (target-state architecture)

Because there's no backend yet, define the pipeline contract NOW so the client is built for it:

```
UPLOAD/SEND (posts, comments, DMs, bottles, room titles)
   │
   ├─ CLIENT PRE-FILTER      → profanity/slur blocklist (hard-block slurs;
   │                           soft-warn profanity), URL shortener stripping,
   │                           known-CSAM hash check placeholder hook
   │
   ├─ INGEST API             → rate limits per bucket (see §2.4),
   │                           authn, schema validation
   │
   ├─ CLASSIFICATION         → text: toxicity/hate/self-harm/sexual/gore
   │                           image: nudity/exploitation/violence/hash-match
   │                           audio (live rooms, voice notes): ASR→text pipeline
   │                           vendor first (Hive, AWS Rekognition+Comprehend,
   │                           Google Vertex, or TrustLab/Spectrum Labs style stack)
   │
   ├─ ACTION MATRIX          → score × content type × author age band × audience size
   │                           allow / label / blur / restrict reach / hold-for-review /
   │                           remove + strike / ban / escalate-human / escalate-NCMEC
   │
   └─ HUMAN REVIEW           → queued, SLA'd (CSAM & credible threats: minutes;
                               everything else hours→days), QA sampling, appealable
```

Non-negotiables baked into this shape:
- **Hash-matching (PhotoDNA-style) hook at ingest from day one** — CSAM handling is a legal obligation (US: 18 U.S.C. §2258A reporting to NCMEC once you operate a provider; EU CSAR incoming). You cannot bolt this on after launch.
- **Live audio is the hardest medium**: real-time ASR → text classifier on hosts and speakers; clip retention window (e.g., 30–90d) for review; one-tap "flag this moment" capturing ±60s buffer.
- **Roleplay-specific rule:** fiction is not a defense for grooming/coordinated harm; classifiers and policies must treat sexual content involving "characters" framed as minors as CSAM-adjacent and route to humans.

### 2.2 Profanity & Text Filtering (client-side, shippable pre-launch)

- Tiered lists: **slurs/hate** (hard block at compose time, everywhere), **profanity** (soft filter per §1.4), **spam patterns** (repeated chars, crypto/investment keywords, "follow me at", discord.gg links).
- Leet/spacing/homoglyph normalization (`a$$ault`, `ѕlut` Cyrillic lookalikes, `k i l l`) before matching.
- Multilingual from day one — the app already ships en/es/es-MX/pt-BR/de/fr localization; an English-only filter on a localized app is security theater. Source maintained community lists per language (e.g., List of Dirty Naughty Obscene words) + vendor APIs later.
- Compose-time UX: red-line the offending text with reason ("This word violates our guidelines") rather than silently blocking send.

### 2.3 Image Moderation

- On-device pre-check optional (ML Kit nudity detector exists for Android/iOS) as a cheap first gate; authoritative classification server-side.
- Sensitive-but-allowed content (artistic/costume edge cases common in roleplay art) gets the **blur envelope** (§1.4), never silent removal, with appeal.
- Mock assets today include fan-art style images; when UGC arrives, fan-art of minors' likeness + sexualization is a predictable violation category — name it explicitly in guidelines.

### 2.4 Spam Detection

Cheapest wins first:

| Signal | Threshold idea | Action |
|---|---|---|
| Post/comment frequency | >N/min, >M/hour | Rate-limit + CAPTCHA |
| Duplicate content across threads | near-dup text/image hash | Shadow-restrict reach |
| Link patterns | new-account + external link in first post | Hold for review |
| Follow/DM velocity | >K follows or first-message-per-hour | Throttle + flag |
| Bottle abuse | same content into N bottles | Block + strike |
| Room raid signals | join-burst from related accounts | Auto slow-mode, lock room |

New accounts (<24–48h) should be in a low-trust sandbox: capped DMs, capped discoverability, mandatory CAPTCHA at signup.

---

## 3. PRIVACY

### 3.1 Current Data Practices (audit of what exists)

- **Collected today:** effectively none beyond locale preference (client-side). Mock profiles, local assets. This is the *only* good news: there's still time for privacy-by-design.
- **Planned collection (implied by features):** DOB, email/SSO identifier, posts/images, DMs, live audio, voice notes, motion sensor data (`sensors_plus` is already a dependency — used for glass physics today, but it IS a sensor permission and must be disclosed), crash logs, future analytics.

### 3.2 Required Settings Surface (missing entirely — profile_screen.dart has no settings section)

Privacy screen must include, minimum:

- **Account visibility:** Public / Followers / Private.
- **Discoverability:** searchable by username / phone / email toggles; appear in Meet pool toggle.
- **DMs:** Everyone / Mutuals / Off (+ per-conversation mute).
- **Activity status:** show when online (off by default for teens).
- **Blocked & muted accounts list** with unblock/unmute.
- **Safe Mode toggle** (§1.4).
- **Ad/analytics personalization toggle** where applicable.
- **Language & region** (exists today — good).

### 3.3 Block / Mute / Restrict

Nothing exists in chat_screen.dart (no long-press, no overflow menu). Required matrix:

| Action | Effect | Visibility to target |
|---|---|---|
| **Mute** | You don't see their content; they see yours | Invisible |
| **Restrict** (teen-safety nicety) | Their comments on your posts go to hidden-by-default; DMs land in request folder | Ambiguous |
| **Block** | Neither side sees content; kills DMs, removes from Meet pool, blocks alt-contact via circles | Not notified explicitly |
| **Report** | Evidence snapshot to queue (§5.2); optionally suggests block after | Never told |

Rules: block must also sever *future* re-encounter paths (bottle pool, Voice roulette, room co-presence routing) — most apps forget this and blocked users keep meeting victims in random-pairing features. **In random-pairing features specifically, blocking must propagate to the pairing pool synchronously.**

### 3.4 Data Export & Deletion

GDPR Art. 15/17/20, CCPA/CPRA equivalents — plan now, cheap to stub:

- **Export:** async job → downloadable JSON/media archive within 30 days.
- **Delete account:** in-app (NOT email-request-only), 14–30d grace with cancel option, then hard delete including message content (retain minimal safety/legal hold flags where legally required — CSAM reports must be retained per 18 U.S.C. §2258A; state this in the privacy policy).
- **Deactivate vs delete** distinction (Instagram pattern).
- Minor-specific: GDPR-K/UK ICO expects erasure requests from minors to be honored promptly and info presented in child-friendly language.

### 3.5 Permissions Hygiene

`sensors_plus` (motion) is already bundled for glass physics. Fine — but declare it in the privacy manifest (iOS PrivacyInfo.xcprivacy / Android Data Safety form), and ensure no analytics SDK ever receives raw sensor streams. Microphone permission (voice dock, live rooms) needs a pre-prompt explainer ("to record voice notes and speak in rooms").

---

## 4. INTERACTION SAFETY

### 4.1 Harassment Prevention Mechanics

- **Comment controls (per-post):** filter comments containing keywords chosen by the poster (Instagram's Hidden Words pattern); turn off comments; pin/delete/report each comment. Today `post_footer.dart` wires comments but there is zero per-comment action surface.
- **DM request folder:** messages from non-mutuals land in Requests with limited previews (no images until accept — kills the shock-image attack vector), bulk "decline all."
- **Word filters user-side:** everyone gets a global personal blocklist applied to comments+DMs.
- **Raid resistance:** circle/live-room join bursts trigger slow-mode automatically (§2.4).

### 4.2 Bullying Detection & Intervention

Two-sided intervention beats punishment theater:

- **Sender nudge (pre-send):** if composer text scores high on hostility, show "Are you sure? This could come across as hurtful" with Undo/Send — proven to reduce hostile sends substantially (Instagram/Google JigsawPerspective work).
- **Receiver prompts:** after repeated negative interactions from one account, offer "Limit this person" one-tap (restrict+mute combined).
- **Victim-side triage in report flow:** asking "Is this harassment/bullying?" routes to faster SLA and offers support content, not just enforcement.

### 4.3 Predator Protection (the highest-stakes section for Pandly)

The feature mix amplifies classic grooming vectors. Threat-model each:

| Feature | Vector | Mandatory countermeasure |
|---|---|---|
| **Drifting Bottle** (anonymous relay) | Adult drops bait ("ASL? add me on…") into pool; victim replies anonymously | Teens excluded from pool by default (or teen-only pool); strip external handles/contact patterns via regex+classifier; report on every bottle; no reply-chain persistence without mutual opt-in |
| **Meet** (stranger match) | Matching ignores age; adult targets minors | Hard age-band matching for <18 (never cross 18+/u18 in either direction, regardless of either party's settings); mutual-consent reveal; block propagates to pool (§3.3) |
| **Voice roulette** | Live voice = immediate intimacy, coercion harder to resist than text | Under-18: disabled or mutual-follow-only; recording disclosure; in-call "leave & report" always visible; ASR monitoring (§2.1) |
| **Live rooms** | Host curates audience, promotes speakers → controlled environment grooming | Speaker promotion requires viewer history threshold for teen listeners; listeners see "host verified/moderated" badges; room-level report captures rolling clip buffer |
| **DMs generally** | Contact-grooming over weeks | Teen DM floors (§1.3); nudity detection on inbound image DMs for teens → auto-blur + safety message + option to report without sender knowing (TikTok/IG pattern) |
| **Roleplay framing itself** | "It's just RP" desensitization, escalation scripts | Guidelines explicitly forbid sexualized content involving minor-coded characters/personas regardless of stated ages; train reviewers on RP-context grooming patterns |

Behavioral signals worth scoring (feed the risk model, don't act alone): rapid sequential friend requests to younger accounts, move-off-platform asks ("add me on Snap/Telegram") — detectable via regex on text and worth its own detector since platform-hopping is step 2 of virtually every grooming attempt —, gift/economy leverage once any economy exists, repeat one-way DM contact after blocks (ban-evasion fingerprint).

**Move-off-platform detection is the single highest-value predator signal** and costs almost nothing to implement textually. Ship it in v1.

### 4.4 Consent Mechanics

- **Media of other people:** posting photos containing identifiable third parties requires no formal system (unrealistic to enforce), but guidelines + report reason "includes me/my child without consent" with priority SLA (this is also how parents will first engage with the platform — handle well).
- **Recording:** any room recording/clip feature requires all-speaker consent indicator (recording dot) and teen-listener policy compliance.
- **Intimate imagery:** preemptive nudge at attachment picker for teen accounts ("Never share nudes — you can't unsend trust"); on inbound, blur+interstitial (above).
- **Bottle anonymity:** recipient must be told the message is from an anonymous sender before opening (set expectation, prevents impersonation-via-anonymity too).

---

## 5. TRUST SIGNALS

### 5.1 Verification Badges

- Two-tier: **Notable** (public figures, artists with proven identity — blue-style) and **Status** (roleplay-community credibility: "Master Creator" already exists as a string in profile_screen.dart:51 — formalize it as an earned, revocable badge with criteria, not a hardcoded label).
- Anti-pattern to avoid: selling verification (Twitter-X lesson) — purchased badges actively destroy trust with Gen Z.
- Badge tap → explanation card ("What does this mean? How was it earned?"). Unexplained badges are decoration.

### 5.2 Report Mechanisms (currently ZERO in the entire app)

Every content node gets a consistent entry point:

```
Post header ⋯ menu    → Report · Not interested · Mute · Block · Copy link
Comment long-press    → Report · Mute user · Delete (own)
Profile ⋯             → Report · Block · Share
DM conversation ⋯     → Report · Block · Clear chat
Message long-press    → Report message
Live room header      → Report room · Leave quietly (silent exit, no notify)
Bottle                → Report bottle
```

Report flow requirements:
- **Reason taxonomy** mirroring guidelines (Spam · Harassment · Hate · Sexual content · Self-harm/suicide · Violence/threats · Impersonation · CSAM/child safety · Scam/fraud · Other).
- **Child-safety reasons get instant escalation UI** — distinct screen, no multi-step wizard friction, links to NCMEC Take It Down / IWF tools for victims of imagery.
- **Context snapshot:** report payload carries the object + surrounding thread + actor history server-side (design the API now).
- **Status transparency:** "We got your report" → outcome notification ("action taken / no action, here's why") — closure feedback is the #1 driver of reported-user trust and universally skipped by small teams.
- **Repeat-reporter fatigue guard:** dedupe identical open reports.

### 5.3 Appeals

Every enforcement action (removal, strike, restriction, ban) includes an in-app appeal button with SLA and human review. Wrongful takedowns of teens' art (very common with aggressive filters on fandom/RP content) are a churn engine; appeals are also your QA dataset for false positives.

### 5.4 Transparency

- Publish **Community Guidelines** (§6.4) and **ToS** in-app, versioned, with changelog.
- Quarterly transparency summary (reports received, actioned %, median response time) — even tiny numbers published honestly beat silence.
- Enforcement notices tell users *which* guideline clause fired ("Harassment §2.1") — vague bans breed conspiracy theories and rage-quits.

---

## 6. LEGAL COMPLIANCE

### 6.1 COPPA (US, under-13)

- Decision required: **either** block under-13 outright (recommended — see §1.1 T1) **or** build the full verifiable-parental-consent + child-data-minimization program. Half-measures are how companies get FTC fines.
- Even with a hard block: neutral-age-gate implementation matters ("neutral age screen" is a defined concept — don't gamify it, don't hint the "right" answer).
- Knowledge standard: once you *should know* a user is under-13 (parent emails you, school mentions it, they say so in-app), COPPA obligations attach — need a support intake path for this.

### 6.2 GDPR-K (EU, under-16 varies by member state 13–16) + UK ICO AAC

- Article 8: children below national digital-consent age need parental consent for information-society services → simplest compliant posture mirrors COPPA: set floor at the highest relevant age band or gate by region with consent flow.
- UK Age Appropriate Design Code is *defaults law*: privacy-protective defaults, geolocation off, no nudge techniques against children's interests, high-privacy by default — this maps 1:1 onto §1.3/§1.4 teen defaults.
- DSA (EU): once Pandly operates in the EU with UGC, obligations scale with size, but day-one duties exist regardless: notice-and-action mechanism (= report flow with reasoning, §5.2), internal complaint-handling (= appeals, §5.3), ToS enforcement with statements of reasons, designated Compliance contact, transparent ad/recommender basics. Build the report/appeal machinery once — it satisfies OSA (UK) baseline too, where highly-accessible-to-minors services face the heaviest duties (age assurance proportionality, risk assessment).

### 6.3 Other regimes to note in the roadmap

- **US state laws (UT/TX/AR etc.)** requiring age verification for minors' social apps — moving target; track, don't panic-build.
- **Australia eSafety / Social Media Minimum Age (16+, Dec 2025):** if launching in AU, this is existential — requires reasonable-steps age assurance. Decide market order accordingly.
- **EU AI Act:** if you deploy emotion-inference or biometric categorization for minors — avoid; content classifiers are fine.
- **App store rules:** Apple Guideline 1.2 (UGC: filtering, reporting, blocking, published terms — literally our §2.2/§5.2/§3.3/§6.4 checklist), Google Families Policy (same + Data Safety form accuracy), and both stores' new-ish developer verification/age-signal APIs (Apple Declared Age Range API, Play Families self-cert) — adopt the free store-provided age signals as a T2 input.

### 6.4 Documents That Don't Exist Yet (required before ANY public beta)

| Document | Status | Owner-grade requirement |
|---|---|---|
| Terms of Service | ❌ None | Plain-language + full versions; arbitration/class-action clause decided consciously |
| Privacy Policy | ❌ None | Must enumerate every collector above incl. sensors_plus; children's data section |
| Community Guidelines | ❌ None | Roleplay-aware: fiction vs. harm boundary (§4.3), fan-art rules, impersonation/parody labels |
| Live/voice policy | ❌ None | Recording consent, speaker conduct, moderator authority |
| Law-enforcement guidelines page | ❌ None | Publish process before you get the first subpoena |
| Report/appeal SLAs | ❌ None | Written internally, summarized publicly |

### 6.5 Governance

Even pre-scale: named Safety Lead (can be fractional), documented escalation tree (CSAM → NCMEC/legal within statutory clock; credible threat → law enforcement; self-harm → resources+welfare protocol), moderator training plan, and a written Risk Assessment (OSA/DSA both demand one) refreshed quarterly.

---

## 7. COMPETITIVE TRUST COMPARISON

| Capability | Instagram | TikTok | Discord | Snapchat | **Pandly today** |
|---|---|---|---|---|---|
| Age gate at signup | ✅ DOB | ✅ DOB | ✅ DOB | ✅ DOB | ❌ |
| Teen account defaults (private, DM floors) | ✅ Teen Accounts (2024, strong) | ✅ Family Pairing + teen defaults | ⚠️ opt-in sensitive-media filters | ✅ friends-only default | ❌ |
| Report on every content type | ✅ | ✅ | ✅ | ✅ | ❌ |
| Block/Mute/Restrict | ✅ +Restrict | ✅ +filtered DMs | ✅ per-channel granularity | ✅ | ❌ |
| Profanity/slur filtering | ✅ Hidden Words | ✅ + keyword mgmt | ✅ AutoMod (server-level) | ✅ | ❌ |
| Nude-blur in DMs | ✅ (auto, teens) | ✅ | ⚠️ servers vary | ✅ | ❌ |
| Parental supervision | ✅ Supervision | ✅ Family Pairing | ✅ Family Center | ✅ Family Center | ❌ |
| Live moderation tools | ✅ host controls | ✅ moderators/co-hosts | ✅ rich (roles, AutoMod) | ⚠️ basic | ❌ (rooms have mic toggles only) |
| Random stranger matching w/ age separation | n/a (no roulette) | ⚠️ LIVE random pairs age-gated | n/a (join by invite) | ⚠️ Quick Add (graph-based, not random) | ❌ planned WITHOUT separation |
| Crisis resources surfacing | ✅ search-triggered + report-flow | ✅ | ✅ | ✅ | ❌ |
| Hash-match CSAM detection | ✅ | ✅ | ✅ | ✅ | ❌ no hook |
| Transparency reports | ✅ quarterly | ✅ | ✅ | ✅ | ❌ |
| Appeals workflow | ✅ | ✅ | ✅ | ✅ | ❌ |

**Reading of the table:** the four majors treat the items above as table stakes — regulators and app stores now effectively mandate most of them. Pandly's differentiator risk is the **feature class**: neither Instagram nor Snapchat runs true anonymous-random stranger pairing (Discord's roulette culture lives in unmoderated third-party servers precisely because platforms won't own it). If Pandly ships Meet/Voice/Bottle, it is voluntarily stepping into the highest-liability quadrant with none of the infrastructure the incumbents pair with it. Either ship those features WITH the full §4.3 stack, or ship posts/circles/rooms first and defer stranger-mechanics until moderation maturity exists.

Also benchmark-worthy (Gen Z perception, not just feature checkboxes):
- **Trust is built by visible, explained moderation,** not invisible perfection. TikTok's "removed for X" banners and IG's account-status page are copy-worthy.
- **Teens hate surveillance-flavored safety** (parents reading chats). Family Center's metadata-not-content model is the accepted compromise.
- **Appealability = fairness perception.** Communities forgive mistakes; they don't forgive unexplained permanent bans.

---

## 8. RECOMMENDATIONS (prioritized)

Legend: **P0** = launch blocker / legal exposure / physical-safety risk. **P1** = required within weeks of launch. **P2** = maturity-phase.

### P0 — before ANY public beta with UGC or matching (none exist yet; build alongside backend)

| # | Item | Section | Effort | Notes |
|---|---|---|---|---|
| 1 | Neutral age gate + under-13 hard block; immutable-ish DOB | §1.1 | S | Blocks COPPA/GDPR-K exposure; drives ALL defaults |
| 2 | Report flow on EVERY content node (post/comment/DM/profile/room/bottle/message) with child-safety fast path | §5.2 | M | Apple 1.2 + DSA baseline |
| 3 | Block / Mute / Restrict + synchronous propagation to Meet/Bottle/Voice pools | §3.3, §4.3 | M | Block that leaks through roulette = headline risk |
| 4 | Client profanity/slur filter (multilingual: en/es/pt/de/fr) + move-off-platform detector | §2.2, §4.3 | M | Cheapest predator signal available |
| 5 | ToS + Privacy Policy + Community Guidelines acceptance at signup (versioned) | §6.4 | S | Store rejection without these is guaranteed |
| 6 | CSAM hash-match hook at ingest + NCMEC reporting runbook + escalation tree doc | §2.1, §6.5 | S–M | Statutory once you're a provider; design the API slot now |
| 7 | Teen default lockdown (private-leaning, DM floors, no stranger features, Safe Mode ON) driven by age band | §1.3, §1.4 | M | ICO AAC / OSA alignment |
| 8 | Age-band separation in ALL stranger mechanics; teens excluded from Bottle/Voice roulette at launch | §4.3 | S | Or defer the features entirely (equally acceptable) |
| 9 | In-app account deletion + data-export endpoint spec | §3.4 | S | GDPR Arts. 15/17/20 |
| 10 | Crisis-resources screen + report-reason routing for self-harm | §1.5 | S | Near-zero cost, potentially life-saving optics |

### P1 — within ~90 days of launch

| # | Item | Section | Notes |
|---|---|---|---|
| 11 | Server classification pipeline (text+image vendors) + action matrix + human review queue w/ SLAs | §2.1 | Scale beyond client filters |
| 12 | DM request folder + nude-blur for teen inbound images | §4.1, §4.3 | IG/TikTok-standard |
| 13 | Live room toolkit: ASR monitoring, clip-on-flag (±60s), speaker-promotion gating, host mod controls, leave-quietly | §2.1, §4.3 | Rooms are your riskiest owned surface |
| 14 | Sender pre-send hostility nudge + receiver "limit this person" triage | §4.2 | Proven bullying reducer |
| 15 | Report-outcome notifications + appeals workflow with SLA | §5.2, §5.3 | DSA complaint-handling duty |
| 16 | Rate limits/CAPTCHA/spam velocity rules + new-account sandbox | §2.4 | Raid/spam immunity |
| 17 | Enforcement notices citing guideline sections + Account Status page | §5.4 | Trust-through-transparency |
| 18 | Privacy settings screen complete (visibility/discoverability/DMs/activity status/blocked list) | §3.2 | Currently zero settings UI |
| 19 | Store age-signal integration (Apple Declared Age Range, Play Families) as estimation input | §6.3 | Free signal, regulators expect it |
| 20 | First transparency summary + LE guidelines page | §5.4, §6.4 | Cheap credibility with press/regulators |

### P2 — maturity phase (post-traction)

| # | Item | Section | Notes |
|---|---|---|---|
| 21 | Family Center-style linked supervision (metadata, not content) | §1.3 | Discord/Snap pattern |
| 22 | Behavioral risk model (multi-signal grooming/raid/scam scoring) feeding human review | §4.3 | Requires data volume |
| 23 | Formalized earned badge system (Master Creator → real criteria, revocable) + notable verification | §5.1 | Already half-named in code |
| 24 | Audio-native moderation improvements (speaker-diarized ASR, voice-hash repeat-offender matching) | §2.1 | Voice roulette quality bar |
| 25 | Regional expansion gating (AU SMA 16+, state-law tracking) | §6.3 | Market-order decision |
| 26 | Moderator wellbeing program + QA sampling + false-positive tuning loop | §6.5, §5.3 | Ops maturity |
| 27 | Self-serve privacy dashboard upgrades (downgrade-my-account, ad-personalization controls) | §3.2 | Regulatory horizon |

### Sequencing note

Items 1–5 are mutually reinforcing and should be specced INTO THE BACKEND CONTRACTS NOW (report payloads, age-band fields on every actor/object, block-propagation semantics, enforcement-event schema). Retrofitting age bands onto an existing social graph is the most expensive migration in consumer software; doing it pre-launch is a week of schema work.

---

## FINAL VERDICT

| Question | Answer |
|---|---|
| Is Pandly shippable to the public today? | 🔴 No — store rejection guaranteed; harm exposure severe |
| Is the situation recoverable? | 🟢 Yes — best possible timing: no users harmed yet, no backend locked in |
| Single biggest structural risk | Stranger-mechanics (Meet/Voice/Bottle) without age-band separation |
| Single cheapest highest-value fix | Move-off-platform text detector + universal report flow |
| Recommended next wave | Wave C8: spec T&S backend contracts (age band, report schema, block semantics) alongside the first real auth/backend milestone |

*End of audit — PANDLY_TRUST_SAFETY_AUDIT.md, WAVE C7 ΩUX.*
