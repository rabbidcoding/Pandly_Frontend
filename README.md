+<p align="center">
  <img src="assets/Logo/PANDLY_LOGO_PERFECT_FOR_PRODUCTION.png" alt="Pandly red panda mark" width="96" />
</p>

<h1 align="center">Pandly</h1>

<p align="center">
  <strong>Social interaction, with a little more life.</strong><br />
  <sub>A Gen Z social &amp; roleplay prototype built with Flutter.</sub>
</p>

<p align="center">
  <a href="https://github.com/rabbidcoding/Pandly_Frontend"><img src="https://img.shields.io/badge/Flutter-prototype-54C5F8?logo=flutter&logoColor=white" alt="Flutter prototype" /></a>
  <a href="pubspec.yaml"><img src="https://img.shields.io/badge/Dart-%3E%3D3.5-0175C2?logo=dart&logoColor=white" alt="Dart SDK 3.5 or newer" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-source--available-E6533C" alt="Source available license" /></a>
</p>

<p align="center">
  <img src=".github/assets/readme/hero/home-screen.jpg" alt="Pandly Home screen showing Pandly Space, live-room cards and the adaptive dock" width="330" />
</p>

Pandly is a Flutter-built social interface exploring a simple idea: social surfaces should feel responsive, expressive and tactile. The current repository is an interaction-focused prototype with a dark visual system, animated reactions, roleplay-oriented room surfaces, custom glass treatments and a red-panda identity.

> **Current scope** — the app currently runs on local fixtures. Feed, rooms, circles, chats, profiles and reactions are visual/product flows; authentication, persistence, networking and a production backend are not included yet.

## Contents

- [Experience](#experience)
- [Liquid Glass](#liquid-glass)
- [Geometry](#geometry)
- [Motion](#motion)
- [Reactions](#reactions)
- [Visual system](#visual-system)
- [Architecture](#architecture)
- [Performance and verification](#performance-and-verification)
- [Project structure](#project-structure)
- [Run locally](#run-locally)
- [Contributing](#contributing)
- [License](#license)

## Experience

<table>
  <tr>
    <td width="33%" align="center">
      <img src=".github/assets/readme/product/feed.jpg" alt="Pandly feed with post cards, reactions and comments" width="250" />
      <br /><sub><strong>Feed</strong><br />Posts, reactions and comments in a compact social surface.</sub>
    </td>
    <td width="33%" align="center">
      <img src=".github/assets/readme/product/reactions-picker.jpg" alt="Pandly animated reaction picker" width="250" />
      <br /><sub><strong>Expression</strong><br />A five-column picker backed by the bundled reaction catalog.</sub>
    </td>
    <td width="33%" align="center">
      <img src=".github/assets/readme/product/rooms-and-circles.jpg" alt="Pandly rooms and community circles" width="250" />
      <br /><sub><strong>Rooms and circles</strong><br />Roleplay-oriented room cards and community surfaces.</sub>
    </td>
  </tr>
</table>

The visible product surface is composed of:

- Home/feed with four post formats: <code>grid</code>, <code>cover</code>, <code>vertical</code> and <code>text</code>.
- Reactions and comments represented through local post fixtures.
- Explore-style rooms and community circles.
- A five-destination adaptive dock for Home, Circles, Create, Chat and Profile.
- Chat, Profile and composer screens wired locally through the current navigation shell.
- A Rive-powered <code>Pandly Space</code> hero and Lottie-based reactions.

These flows are deliberately documented as prototype surfaces, not as a connected social network.

## Liquid Glass

### A surface that reacts, not just blurs.

<p align="center">
  <img src=".github/assets/readme/product/liquid-glass.jpg" alt="Pandly glass surfaces layered over the Home screen" width="340" />
  <img src=".github/assets/readme/engineering/liquid-glass-reference.jpg" alt="Optical glass layering reference" width="340" />
</p>

Pandly composes its glass language through the local <code>liquid_glass_easy</code> package, <code>LiquidGlassLens</code>, optical borders, translucent tints, distortion and chromatic-aberration tokens. The project also includes a Flutter fragment shader for sticker material.

The motion path is intentionally small:

~~~
accelerometer
    ↓
normalize + dead-zone
    ↓
clamped target offset
    ↓
damped 2D spring
    ↓
glass highlight / lens response
~~~

The sensor implementation uses the accelerometer, not the gyroscope. The controller caps the visual displacement and includes a sensor kill switch so the effect can be disabled when it is not appropriate. See [inertial_optics_controller.dart](lib/core/motion/inertial_optics_controller.dart), [rolu_glass_tokens.dart](lib/design_system/liquid_glass/rolu_glass_tokens.dart) and [rolu_glass_styles.dart](lib/design_system/liquid_glass/rolu_glass_styles.dart).

Not every translucent component uses the same rendering cost: lightweight reaction pills intentionally use a plain translucent fill, while lens-based surfaces use the richer glass pipeline.

## Geometry

### Curves with intent.

<p align="center">
  <img src=".github/assets/readme/engineering/superellipse-formula.jpg" alt="Superellipse equation: absolute x over a to the n plus absolute y over b to the n equals one" width="520" />
  <img src=".github/assets/readme/engineering/superellipse-example.gif" alt="Superellipse shapes changing as the exponent changes" width="300" />
</p>

The reference model is:

~~~
|x/a|ⁿ + |y/b|ⁿ = 1
~~~

In the current codebase, [PandlySquircleBorder](lib/design_system/geometry/pandly_geometry.dart) does **not** evaluate that equation directly. It builds a custom cubic Bézier approximation whose control length is guided by an exponent. The configured exponent presets range from <code>3.5</code> to <code>4.8</code>, producing a family of squircle-like contours rather than a mathematically exact superellipse.

That distinction matters: the README documents the implementation that exists, while the equation explains the geometry it is inspired by.

## Motion

Motion is treated as a small system rather than a collection of unrelated durations.

| Interaction | Current token |
|---|---:|
| Press down / up | <code>95 ms</code> / <code>145 ms</code> |
| Icon morph | <code>210 ms</code> |
| Lens move | <code>330 ms</code> |
| Dock morph | <code>340 ms</code> |
| Composer resize | <code>190 ms</code> |
| Send feedback | <code>240 ms</code> |
| Pill travel spring | mass <code>1.0</code>, stiffness <code>320</code>, ratio <code>0.81</code> |
| Dock morph spring | mass <code>1.25</code>, stiffness <code>260</code>, ratio <code>0.92</code> |
| Press feedback spring | mass <code>1.0</code>, stiffness <code>500</code>, ratio <code>1.0</code> |

Reaction feedback adds its own spring response: mass <code>0.45</code>, stiffness <code>420</code>, damping <code>22</code>, with an initial velocity of <code>6.5</code>. The source of truth is [pandly_motion.dart](lib/core/motion/pandly_motion.dart), with the reaction-specific implementation in [reaction_pill.dart](lib/features/home/presentation/widgets/post/reaction_pill.dart).

## Reactions

<p align="center">
  <img src=".github/assets/readme/product/reactions-picker.jpg" alt="Pandly reaction picker showing animated emoji assets" width="330" />
</p>

The repository contains **523 Lottie JSON assets**, and [EmojiCatalog](lib/features/home/presentation/widgets/post/post_footer_models.dart) references the same 523-entry bundle. The picker renders them through a five-column <code>GridView</code>; selecting a reaction triggers a local animated response.

The current implementation is intentionally local:

- the catalog is bundled rather than fetched from a remote manifest;
- reaction and comment data are not persisted;
- server aggregation and per-user state remain documented backend contracts;
- performance certification for the full animated picker is still outstanding.

## Visual system

<p align="center">
  <img src=".github/assets/readme/design-system/palette.svg" alt="Pandly implementation palette with OLED, glass, ember and glow tokens" width="820" />
</p>

The visual language is built from:

- OLED black and graphite surfaces for depth.
- Slate and mist borders for low-noise separation.
- Ember <code>#E6533C</code>, glow <code>#FF6A4D</code> and fur orange <code>#F08A5B</code> for red-panda warmth.
- Squircle-like custom borders, sticker-stroke typography and layered glass.
- Bundled display fonts: CherryBombOne, DynaPuff and LilitaOne.

There are currently two overlapping color/token namespaces under [lib/core/theme](lib/core/theme) and [lib/design_system](lib/design_system). The palette above shows values used by the implementation; it is not presented as a claim that token consolidation is complete.

## Architecture

<p align="center">
  <img src=".github/assets/readme/engineering/architecture.svg" alt="Pandly current runtime architecture" width="900" />
</p>

Pandly is currently a feature-oriented Flutter prototype:

~~~
ProviderScope
└── PandlyApp
    └── HomeScreen
        ├── Home / feed
        ├── Explore / rooms / circles
        ├── Chat
        ├── Profile
        ├── AdaptiveDock
        └── overlays + composer
~~~

The design system owns glass, geometry, sticker typography, living stickers and motion tokens. Feature widgets own most local state through <code>StatefulWidget</code> and controllers. Riverpod is present, but currently used selectively rather than as a universal state architecture.

Static <code>PostData</code>, <code>EmojiCatalog</code> and demo chat models form the current local source. Backend and persistence seams are marked with TODO contracts in the post and reaction modules; there is no <code>PostRepository</code>, <code>LocalStore</code>, authentication layer or network client in this repository yet.

## Performance and verification

Numbers in this README are evidence-labelled rather than promotional.

| Metric | Result | Evidence |
|---|---:|---|
| Bundled reaction assets | <code>523</code> | Asset count and <code>EmojiCatalog</code> match |
| Release APK artifact | <code>93,789,053 bytes</code> (<code>~93.8 MB</code>) | Historical artifact documented in [PERFORMANCE_AUDIT_PANDLY.md](PERFORMANCE_AUDIT_PANDLY.md) |
| Historical release cold start | <code>3,158 ms</code> median | Historical Ω0 record in [OMEGA0_REFERENCE_RUNTIME_CLOSURE_PANDLY.md](OMEGA0_REFERENCE_RUNTIME_CLOSURE_PANDLY.md) |
| Current frame-rate certification | Not measured | No reproducible device profile in this repository state |

Current verification status:

- <code>flutter analyze --no-pub</code> currently reports three compile/analyzer issues in <code>home_screen.dart</code> and <code>emoji_picker_sheet.dart</code>.
- The test tree contains 18 Dart files, 19 <code>test()</code> declarations and 51 <code>testWidgets()</code> declarations.
- There is no <code>integration_test/</code> directory.
- This README does not claim <code>54/54</code> passing tests because that number is obsolete for the current tree.

## Project structure

~~~
lib/
├── core/             # theme, motion, shader warm-up and runtime primitives
├── design_system/    # glass, geometry, typography and living visual materials
├── features/         # home, adaptive dock, chat, explore and profile flows
├── l10n/              # generated localization support and locale state
└── shared/           # overlays, safe images, glass buttons and error surfaces

assets/
├── emoji/            # 523 bundled Lottie JSON reactions
├── images/           # local product/content imagery
├── Post_Mockups/     # seeded post visual content
├── rive/             # bundled Pandly Space Rive asset
└── fonts/            # CherryBombOne, DynaPuff and LilitaOne

shaders/
└── pandly_sticker_material.frag
~~~

## Run locally

~~~
git clone https://github.com/rabbidcoding/Pandly_Frontend.git
cd Pandly_Frontend
flutter pub get
flutter run
~~~

The package declares Dart <code>&gt;=3.5.0 &lt;4.0.0</code>. Platform folders are present for Android, iOS, web, macOS, Linux and Windows; device/platform compatibility should be validated independently before release.

Useful development commands:

~~~
flutter analyze
flutter test
flutter build apk --release
~~~

## Contributing

Issues and focused pull requests are welcome for non-commercial development, design-system work, documentation and prototype improvements. Before opening a change:

1. Keep the scope focused and describe the user-visible effect.
2. Run <code>flutter analyze</code> and the relevant tests.
3. Identify modified files and add coverage where practical.
4. Preserve the license and third-party notices.

The repository does not currently include a separate contribution or security policy file.

## License

Pandly is distributed under the [Pandly Non-Commercial Source License 1.0](LICENSE).

This is a **source-available, non-commercial license**, not an OSI Open Source license. It permits inspection, study, modification and distribution only for permitted non-commercial purposes. Commercial use, commercialization, commercial forks, sublicensing for commercial purposes and trademark rights are not granted.

Third-party packages, fonts, media and other materials retain their own licenses and notices. Pandly-owned commercial rights remain reserved to Pandly, Inc.

<p align="center">
  <img src="assets/Logo/PANDLY_LOGO_PERFECT_FOR_PRODUCTION.png" alt="Pandly red panda mark" width="72" />
  <br />
  <sub>Built with Flutter. Shaped like a red panda.</sub>
</p>
