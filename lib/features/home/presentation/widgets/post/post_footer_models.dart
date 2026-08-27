import 'package:flutter/material.dart';

/// ═══════════════════════════════════════════════════════════════════════
/// POST FOOTER DATA MODELS + BACKEND CONTRACT
/// ═══════════════════════════════════════════════════════════════════════
///
/// TODO(BACKEND) — CONTRACT v1 (Pandly Reactions & Comments)
///
/// GET /posts/{postId}/reactions
///   → 200 {
///       "total": int,                       // sum of ALL reaction counts
///       "aggregates": [                     // sorted by count DESC
///         { "emojiId": "Emoji_150", "count": 1284 },
///         { "emojiId": "Emoji_7",   "count": 843  }, ...
///       ],
///       "myReactions": ["Emoji_150"],       // emojiIds reacted by caller
///       "myCustomReactions": ["Emoji_104"]  // caller's picks NOT in top-K
///     }
///
///   PRODUCT RULES the server MUST enforce:
///   • The heart (emojiId `Emoji_150`, U+2764) is ALWAYS rank #1 in the
///     payload ordering regardless of raw counts (client also re-pins
///     defensively — see [PostFooterReactions.pinned]).
///   • Client renders top 9 aggregates as pills (6 + 3 layout) and ONE
///     overflow pill: icons = ranks 10..12, counter = total − Σ(top 9).
///   • A custom emoji pick that is NOT among the post's top-K aggregates
///     is stored as a per-user reaction row: it increments the GLOBAL
///     count (others see it inside the overflow combined counter) but is
///     ALSO returned in `myCustomReactions` so the author sees it as a
///     personal pill. It must NOT be inserted into other users' top-K.
///
/// POST /posts/{postId}/reactions/toggle   body: { "emojiId": string }
///   → 200 same shape as GET (idempotent toggle; server is source of truth)
///
/// GET /posts/{postId}/comments/top?limit=2
///   → 200 [{ id, authorAlias, authorAvatar, body, likeCount, score }]
///   score = likeCount + 2·replyCount   (popularity; tunable server-side)
///
/// GET /posts/{postId}/comments/count   → 200 { "count": int }
///
/// WS (optional live updates): `post.reactions.updated`, `post.comments.new`
/// ═══════════════════════════════════════════════════════════════════════

/// One aggregated reaction on a post.
/// TODO(BACKEND): mirrors `aggregates[]` from GET /reactions.
@immutable
class ReactionStat {
  const ReactionStat({
    required this.emojiAsset,
    required this.count,
    this.reactedByMe = false,
  });

  /// Asset path under `assets/emoji/`, e.g. 'assets/emoji/Emoji_150.json'.
  /// TODO(BACKEND): server returns emojiId ('Emoji_150'); client maps
  /// id → asset via [EmojiCatalog.resolve].
  final String emojiAsset;
  final int count;
  final bool reactedByMe;

  ReactionStat copyWith({int? count, bool? reactedByMe}) => ReactionStat(
        emojiAsset: emojiAsset,
        count: count ?? this.count,
        reactedByMe: reactedByMe ?? this.reactedByMe,
      );
}

/// A top comment shown inside the footer's glass card.
/// TODO(BACKEND): mirrors GET /comments/top items.
@immutable
class PostComment {
  const PostComment({
    required this.id,
    required this.alias,
    required this.body,
    this.avatarAsset,
  });

  final String id;
  final String alias;
  final String body;

  /// Optional avatar; null renders the alias-initial fallback.
  /// TODO(BACKEND): swap to network URL + cache layer.
  final String? avatarAsset;
}

/// Static catalog helpers for the emoji asset bundle.
/// TODO(BACKEND): replace with a remote manifest (emojiId → asset/lottie URL)
/// so new emojis ship server-side without app updates.
abstract final class EmojiCatalog {
  /// The heart — ALWAYS the first reaction pill (product rule).
  static const String heart = 'assets/emoji/Emoji_150.json';

  /// Demo ordering used while the backend is offline. First entry is the
  /// pinned heart; the rest simulate a real aggregate ordering.
  static const List<String> demoOrder = <String>[
    heart, // ❤️  rank 1 (pinned)
    'assets/emoji/Emoji_7.json', // 😂 laugh-cry
    'assets/emoji/Emoji_146.json', // 🔥 fire
    'assets/emoji/Emoji_54.json', // 😱 scream
    'assets/emoji/Emoji_148.json', // 🎉 party
    'assets/emoji/Emoji_134.json', // 😢 crying cat
    'assets/emoji/Emoji_107.json', // 😎 sunglasses
    'assets/emoji/Emoji_104.json', // 🤠 cowboy
    'assets/emoji/Emoji_105.json', // 🤑 money
    // ranks 10..12 → shown as icons inside the overflow pill:
    'assets/emoji/Emoji_103.json', // 😇 halo
    'assets/emoji/Emoji_106.json', // 🤓 nerd
    'assets/emoji/Emoji_109.json', // 🤡 clown
  ];

  /// Every bundled emoji (picker sheet grid). Static const — the bundle has
  /// numbering gaps (97, 122, 182, 258-279 do not exist), so the list is
  /// generated from the real files instead of a range.
  /// TODO(BACKEND): fetch remote manifest + popularity ordering instead.
  static const List<String> _bundled = <String>[
    'assets/emoji/Emoji_1.json', 'assets/emoji/Emoji_2.json',
    'assets/emoji/Emoji_3.json', 'assets/emoji/Emoji_4.json',
    'assets/emoji/Emoji_5.json', 'assets/emoji/Emoji_6.json',
    'assets/emoji/Emoji_7.json', 'assets/emoji/Emoji_8.json',
    'assets/emoji/Emoji_9.json', 'assets/emoji/Emoji_10.json',
    'assets/emoji/Emoji_11.json', 'assets/emoji/Emoji_12.json',
    'assets/emoji/Emoji_13.json', 'assets/emoji/Emoji_14.json',
    'assets/emoji/Emoji_15.json', 'assets/emoji/Emoji_16.json',
    'assets/emoji/Emoji_17.json', 'assets/emoji/Emoji_18.json',
    'assets/emoji/Emoji_19.json', 'assets/emoji/Emoji_20.json',
    'assets/emoji/Emoji_21.json', 'assets/emoji/Emoji_22.json',
    'assets/emoji/Emoji_23.json', 'assets/emoji/Emoji_24.json',
    'assets/emoji/Emoji_25.json', 'assets/emoji/Emoji_26.json',
    'assets/emoji/Emoji_27.json', 'assets/emoji/Emoji_28.json',
    'assets/emoji/Emoji_29.json', 'assets/emoji/Emoji_30.json',
    'assets/emoji/Emoji_31.json', 'assets/emoji/Emoji_32.json',
    'assets/emoji/Emoji_33.json', 'assets/emoji/Emoji_34.json',
    'assets/emoji/Emoji_35.json', 'assets/emoji/Emoji_36.json',
    'assets/emoji/Emoji_37.json', 'assets/emoji/Emoji_38.json',
    'assets/emoji/Emoji_39.json', 'assets/emoji/Emoji_40.json',
    'assets/emoji/Emoji_41.json', 'assets/emoji/Emoji_42.json',
    'assets/emoji/Emoji_43.json', 'assets/emoji/Emoji_44.json',
    'assets/emoji/Emoji_45.json', 'assets/emoji/Emoji_46.json',
    'assets/emoji/Emoji_47.json', 'assets/emoji/Emoji_48.json',
    'assets/emoji/Emoji_49.json', 'assets/emoji/Emoji_50.json',
    'assets/emoji/Emoji_51.json', 'assets/emoji/Emoji_52.json',
    'assets/emoji/Emoji_53.json', 'assets/emoji/Emoji_54.json',
    'assets/emoji/Emoji_55.json', 'assets/emoji/Emoji_56.json',
    'assets/emoji/Emoji_57.json', 'assets/emoji/Emoji_58.json',
    'assets/emoji/Emoji_59.json', 'assets/emoji/Emoji_60.json',
    'assets/emoji/Emoji_61.json', 'assets/emoji/Emoji_62.json',
    'assets/emoji/Emoji_63.json', 'assets/emoji/Emoji_64.json',
    'assets/emoji/Emoji_65.json', 'assets/emoji/Emoji_66.json',
    'assets/emoji/Emoji_67.json', 'assets/emoji/Emoji_68.json',
    'assets/emoji/Emoji_69.json', 'assets/emoji/Emoji_70.json',
    'assets/emoji/Emoji_71.json', 'assets/emoji/Emoji_72.json',
    'assets/emoji/Emoji_73.json', 'assets/emoji/Emoji_74.json',
    'assets/emoji/Emoji_75.json', 'assets/emoji/Emoji_76.json',
    'assets/emoji/Emoji_77.json', 'assets/emoji/Emoji_78.json',
    'assets/emoji/Emoji_79.json', 'assets/emoji/Emoji_80.json',
    'assets/emoji/Emoji_81.json', 'assets/emoji/Emoji_82.json',
    'assets/emoji/Emoji_83.json', 'assets/emoji/Emoji_84.json',
    'assets/emoji/Emoji_85.json', 'assets/emoji/Emoji_86.json',
    'assets/emoji/Emoji_87.json', 'assets/emoji/Emoji_88.json',
    'assets/emoji/Emoji_89.json', 'assets/emoji/Emoji_90.json',
    'assets/emoji/Emoji_91.json', 'assets/emoji/Emoji_92.json',
    'assets/emoji/Emoji_93.json', 'assets/emoji/Emoji_94.json',
    'assets/emoji/Emoji_95.json', 'assets/emoji/Emoji_96.json',
    'assets/emoji/Emoji_98.json', 'assets/emoji/Emoji_99.json',
    'assets/emoji/Emoji_100.json', 'assets/emoji/Emoji_101.json',
    'assets/emoji/Emoji_102.json', 'assets/emoji/Emoji_103.json',
    'assets/emoji/Emoji_104.json', 'assets/emoji/Emoji_105.json',
    'assets/emoji/Emoji_106.json', 'assets/emoji/Emoji_107.json',
    'assets/emoji/Emoji_108.json', 'assets/emoji/Emoji_109.json',
    'assets/emoji/Emoji_110.json', 'assets/emoji/Emoji_111.json',
    'assets/emoji/Emoji_112.json', 'assets/emoji/Emoji_113.json',
    'assets/emoji/Emoji_114.json', 'assets/emoji/Emoji_115.json',
    'assets/emoji/Emoji_116.json', 'assets/emoji/Emoji_117.json',
    'assets/emoji/Emoji_118.json', 'assets/emoji/Emoji_119.json',
    'assets/emoji/Emoji_120.json', 'assets/emoji/Emoji_121.json',
    'assets/emoji/Emoji_123.json', 'assets/emoji/Emoji_124.json',
    'assets/emoji/Emoji_125.json', 'assets/emoji/Emoji_126.json',
    'assets/emoji/Emoji_127.json', 'assets/emoji/Emoji_128.json',
    'assets/emoji/Emoji_129.json', 'assets/emoji/Emoji_130.json',
    'assets/emoji/Emoji_131.json', 'assets/emoji/Emoji_132.json',
    'assets/emoji/Emoji_133.json', 'assets/emoji/Emoji_134.json',
    'assets/emoji/Emoji_135.json', 'assets/emoji/Emoji_136.json',
    'assets/emoji/Emoji_137.json', 'assets/emoji/Emoji_138.json',
    'assets/emoji/Emoji_139.json', 'assets/emoji/Emoji_140.json',
    'assets/emoji/Emoji_141.json', 'assets/emoji/Emoji_142.json',
    'assets/emoji/Emoji_143.json', 'assets/emoji/Emoji_144.json',
    'assets/emoji/Emoji_145.json', 'assets/emoji/Emoji_146.json',
    'assets/emoji/Emoji_147.json', 'assets/emoji/Emoji_148.json',
    'assets/emoji/Emoji_149.json', 'assets/emoji/Emoji_150.json',
    'assets/emoji/Emoji_151.json', 'assets/emoji/Emoji_152.json',
    'assets/emoji/Emoji_153.json', 'assets/emoji/Emoji_154.json',
    'assets/emoji/Emoji_155.json', 'assets/emoji/Emoji_156.json',
    'assets/emoji/Emoji_157.json', 'assets/emoji/Emoji_158.json',
    'assets/emoji/Emoji_159.json', 'assets/emoji/Emoji_160.json',
    'assets/emoji/Emoji_161.json', 'assets/emoji/Emoji_162.json',
    'assets/emoji/Emoji_163.json', 'assets/emoji/Emoji_164.json',
    'assets/emoji/Emoji_165.json', 'assets/emoji/Emoji_166.json',
    'assets/emoji/Emoji_167.json', 'assets/emoji/Emoji_168.json',
    'assets/emoji/Emoji_169.json', 'assets/emoji/Emoji_170.json',
    'assets/emoji/Emoji_171.json', 'assets/emoji/Emoji_172.json',
    'assets/emoji/Emoji_173.json', 'assets/emoji/Emoji_174.json',
    'assets/emoji/Emoji_175.json', 'assets/emoji/Emoji_176.json',
    'assets/emoji/Emoji_177.json', 'assets/emoji/Emoji_178.json',
    'assets/emoji/Emoji_179.json', 'assets/emoji/Emoji_180.json',
    'assets/emoji/Emoji_181.json', 'assets/emoji/Emoji_183.json',
    'assets/emoji/Emoji_184.json', 'assets/emoji/Emoji_185.json',
    'assets/emoji/Emoji_186.json', 'assets/emoji/Emoji_187.json',
    'assets/emoji/Emoji_188.json', 'assets/emoji/Emoji_189.json',
    'assets/emoji/Emoji_190.json', 'assets/emoji/Emoji_191.json',
    'assets/emoji/Emoji_192.json', 'assets/emoji/Emoji_193.json',
    'assets/emoji/Emoji_194.json', 'assets/emoji/Emoji_195.json',
    'assets/emoji/Emoji_196.json', 'assets/emoji/Emoji_197.json',
    'assets/emoji/Emoji_198.json', 'assets/emoji/Emoji_199.json',
    'assets/emoji/Emoji_200.json', 'assets/emoji/Emoji_201.json',
    'assets/emoji/Emoji_202.json', 'assets/emoji/Emoji_203.json',
    'assets/emoji/Emoji_204.json', 'assets/emoji/Emoji_205.json',
    'assets/emoji/Emoji_206.json', 'assets/emoji/Emoji_207.json',
    'assets/emoji/Emoji_208.json', 'assets/emoji/Emoji_209.json',
    'assets/emoji/Emoji_210.json', 'assets/emoji/Emoji_211.json',
    'assets/emoji/Emoji_212.json', 'assets/emoji/Emoji_213.json',
    'assets/emoji/Emoji_214.json', 'assets/emoji/Emoji_215.json',
    'assets/emoji/Emoji_216.json', 'assets/emoji/Emoji_217.json',
    'assets/emoji/Emoji_218.json', 'assets/emoji/Emoji_219.json',
    'assets/emoji/Emoji_220.json', 'assets/emoji/Emoji_221.json',
    'assets/emoji/Emoji_222.json', 'assets/emoji/Emoji_223.json',
    'assets/emoji/Emoji_224.json', 'assets/emoji/Emoji_225.json',
    'assets/emoji/Emoji_226.json', 'assets/emoji/Emoji_227.json',
    'assets/emoji/Emoji_228.json', 'assets/emoji/Emoji_229.json',
    'assets/emoji/Emoji_230.json', 'assets/emoji/Emoji_231.json',
    'assets/emoji/Emoji_232.json', 'assets/emoji/Emoji_233.json',
    'assets/emoji/Emoji_234.json', 'assets/emoji/Emoji_235.json',
    'assets/emoji/Emoji_236.json', 'assets/emoji/Emoji_237.json',
    'assets/emoji/Emoji_238.json', 'assets/emoji/Emoji_239.json',
    'assets/emoji/Emoji_240.json', 'assets/emoji/Emoji_241.json',
    'assets/emoji/Emoji_242.json', 'assets/emoji/Emoji_243.json',
    'assets/emoji/Emoji_244.json', 'assets/emoji/Emoji_245.json',
    'assets/emoji/Emoji_246.json', 'assets/emoji/Emoji_247.json',
    'assets/emoji/Emoji_248.json', 'assets/emoji/Emoji_249.json',
    'assets/emoji/Emoji_250.json', 'assets/emoji/Emoji_251.json',
    'assets/emoji/Emoji_252.json', 'assets/emoji/Emoji_253.json',
    'assets/emoji/Emoji_254.json', 'assets/emoji/Emoji_255.json',
    'assets/emoji/Emoji_256.json', 'assets/emoji/Emoji_257.json',
    'assets/emoji/Emoji_280.json', 'assets/emoji/Emoji_281.json',
    'assets/emoji/Emoji_282.json', 'assets/emoji/Emoji_283.json',
    'assets/emoji/Emoji_284.json', 'assets/emoji/Emoji_285.json',
    'assets/emoji/Emoji_286.json', 'assets/emoji/Emoji_287.json',
    'assets/emoji/Emoji_288.json', 'assets/emoji/Emoji_289.json',
    'assets/emoji/Emoji_290.json', 'assets/emoji/Emoji_291.json',
    'assets/emoji/Emoji_292.json', 'assets/emoji/Emoji_293.json',
    'assets/emoji/Emoji_294.json', 'assets/emoji/Emoji_295.json',
    'assets/emoji/Emoji_296.json', 'assets/emoji/Emoji_297.json',
    'assets/emoji/Emoji_298.json', 'assets/emoji/Emoji_299.json',
    'assets/emoji/Emoji_300.json', 'assets/emoji/Emoji_301.json',
    'assets/emoji/Emoji_302.json', 'assets/emoji/Emoji_303.json',
    'assets/emoji/Emoji_304.json', 'assets/emoji/Emoji_305.json',
    'assets/emoji/Emoji_306.json', 'assets/emoji/Emoji_307.json',
    'assets/emoji/Emoji_308.json', 'assets/emoji/Emoji_309.json',
    'assets/emoji/Emoji_310.json', 'assets/emoji/Emoji_311.json',
    'assets/emoji/Emoji_312.json', 'assets/emoji/Emoji_313.json',
    'assets/emoji/Emoji_314.json', 'assets/emoji/Emoji_315.json',
    'assets/emoji/Emoji_316.json', 'assets/emoji/Emoji_317.json',
    'assets/emoji/Emoji_318.json', 'assets/emoji/Emoji_319.json',
    'assets/emoji/Emoji_320.json', 'assets/emoji/Emoji_321.json',
    'assets/emoji/Emoji_322.json', 'assets/emoji/Emoji_323.json',
    'assets/emoji/Emoji_324.json', 'assets/emoji/Emoji_325.json',
    'assets/emoji/Emoji_326.json', 'assets/emoji/Emoji_327.json',
    'assets/emoji/Emoji_328.json', 'assets/emoji/Emoji_329.json',
    'assets/emoji/Emoji_330.json', 'assets/emoji/Emoji_331.json',
    'assets/emoji/Emoji_332.json', 'assets/emoji/Emoji_333.json',
    'assets/emoji/Emoji_334.json', 'assets/emoji/Emoji_335.json',
    'assets/emoji/Emoji_336.json', 'assets/emoji/Emoji_337.json',
    'assets/emoji/Emoji_338.json', 'assets/emoji/Emoji_339.json',
    'assets/emoji/Emoji_340.json', 'assets/emoji/Emoji_341.json',
    'assets/emoji/Emoji_342.json', 'assets/emoji/Emoji_343.json',
    'assets/emoji/Emoji_344.json', 'assets/emoji/Emoji_345.json',
    'assets/emoji/Emoji_346.json', 'assets/emoji/Emoji_347.json',
    'assets/emoji/Emoji_348.json', 'assets/emoji/Emoji_349.json',
    'assets/emoji/Emoji_350.json', 'assets/emoji/Emoji_351.json',
    'assets/emoji/Emoji_352.json', 'assets/emoji/Emoji_353.json',
    'assets/emoji/Emoji_354.json', 'assets/emoji/Emoji_355.json',
    'assets/emoji/Emoji_356.json', 'assets/emoji/Emoji_357.json',
    'assets/emoji/Emoji_358.json', 'assets/emoji/Emoji_359.json',
    'assets/emoji/Emoji_360.json', 'assets/emoji/Emoji_361.json',
    'assets/emoji/Emoji_362.json', 'assets/emoji/Emoji_363.json',
    'assets/emoji/Emoji_364.json', 'assets/emoji/Emoji_365.json',
    'assets/emoji/Emoji_366.json', 'assets/emoji/Emoji_367.json',
    'assets/emoji/Emoji_368.json', 'assets/emoji/Emoji_369.json',
    'assets/emoji/Emoji_370.json', 'assets/emoji/Emoji_371.json',
    'assets/emoji/Emoji_372.json', 'assets/emoji/Emoji_373.json',
    'assets/emoji/Emoji_374.json', 'assets/emoji/Emoji_375.json',
    'assets/emoji/Emoji_376.json', 'assets/emoji/Emoji_377.json',
    'assets/emoji/Emoji_378.json', 'assets/emoji/Emoji_379.json',
    'assets/emoji/Emoji_380.json', 'assets/emoji/Emoji_381.json',
    'assets/emoji/Emoji_382.json', 'assets/emoji/Emoji_383.json',
    'assets/emoji/Emoji_384.json', 'assets/emoji/Emoji_385.json',
    'assets/emoji/Emoji_386.json', 'assets/emoji/Emoji_387.json',
    'assets/emoji/Emoji_388.json', 'assets/emoji/Emoji_389.json',
    'assets/emoji/Emoji_390.json', 'assets/emoji/Emoji_391.json',
    'assets/emoji/Emoji_392.json', 'assets/emoji/Emoji_393.json',
    'assets/emoji/Emoji_394.json', 'assets/emoji/Emoji_395.json',
    'assets/emoji/Emoji_396.json', 'assets/emoji/Emoji_397.json',
    'assets/emoji/Emoji_398.json', 'assets/emoji/Emoji_399.json',
    'assets/emoji/Emoji_400.json', 'assets/emoji/Emoji_401.json',
    'assets/emoji/Emoji_402.json', 'assets/emoji/Emoji_403.json',
    'assets/emoji/Emoji_404.json', 'assets/emoji/Emoji_405.json',
    'assets/emoji/Emoji_406.json', 'assets/emoji/Emoji_407.json',
    'assets/emoji/Emoji_408.json', 'assets/emoji/Emoji_409.json',
    'assets/emoji/Emoji_410.json', 'assets/emoji/Emoji_411.json',
    'assets/emoji/Emoji_412.json', 'assets/emoji/Emoji_413.json',
    'assets/emoji/Emoji_414.json', 'assets/emoji/Emoji_415.json',
    'assets/emoji/Emoji_416.json', 'assets/emoji/Emoji_417.json',
    'assets/emoji/Emoji_418.json', 'assets/emoji/Emoji_419.json',
    'assets/emoji/Emoji_420.json', 'assets/emoji/Emoji_421.json',
    'assets/emoji/Emoji_422.json', 'assets/emoji/Emoji_423.json',
    'assets/emoji/Emoji_424.json', 'assets/emoji/Emoji_425.json',
    'assets/emoji/Emoji_426.json', 'assets/emoji/Emoji_427.json',
    'assets/emoji/Emoji_428.json', 'assets/emoji/Emoji_429.json',
    'assets/emoji/Emoji_430.json', 'assets/emoji/Emoji_431.json',
    'assets/emoji/Emoji_432.json', 'assets/emoji/Emoji_433.json',
    'assets/emoji/Emoji_434.json', 'assets/emoji/Emoji_435.json',
    'assets/emoji/Emoji_436.json', 'assets/emoji/Emoji_437.json',
    'assets/emoji/Emoji_438.json', 'assets/emoji/Emoji_439.json',
    'assets/emoji/Emoji_440.json', 'assets/emoji/Emoji_441.json',
    'assets/emoji/Emoji_442.json', 'assets/emoji/Emoji_443.json',
    'assets/emoji/Emoji_444.json', 'assets/emoji/Emoji_445.json',
    'assets/emoji/Emoji_446.json', 'assets/emoji/Emoji_447.json',
    'assets/emoji/Emoji_448.json', 'assets/emoji/Emoji_449.json',
    'assets/emoji/Emoji_450.json', 'assets/emoji/Emoji_451.json',
    'assets/emoji/Emoji_452.json', 'assets/emoji/Emoji_453.json',
    'assets/emoji/Emoji_454.json', 'assets/emoji/Emoji_455.json',
    'assets/emoji/Emoji_456.json', 'assets/emoji/Emoji_457.json',
    'assets/emoji/Emoji_458.json', 'assets/emoji/Emoji_459.json',
    'assets/emoji/Emoji_460.json', 'assets/emoji/Emoji_461.json',
    'assets/emoji/Emoji_462.json', 'assets/emoji/Emoji_463.json',
    'assets/emoji/Emoji_464.json', 'assets/emoji/Emoji_465.json',
    'assets/emoji/Emoji_466.json', 'assets/emoji/Emoji_467.json',
    'assets/emoji/Emoji_468.json', 'assets/emoji/Emoji_469.json',
    'assets/emoji/Emoji_470.json', 'assets/emoji/Emoji_471.json',
    'assets/emoji/Emoji_472.json', 'assets/emoji/Emoji_473.json',
    'assets/emoji/Emoji_474.json', 'assets/emoji/Emoji_475.json',
    'assets/emoji/Emoji_476.json', 'assets/emoji/Emoji_477.json',
    'assets/emoji/Emoji_478.json', 'assets/emoji/Emoji_479.json',
    'assets/emoji/Emoji_480.json', 'assets/emoji/Emoji_481.json',
    'assets/emoji/Emoji_482.json', 'assets/emoji/Emoji_483.json',
    'assets/emoji/Emoji_484.json', 'assets/emoji/Emoji_485.json',
    'assets/emoji/Emoji_486.json', 'assets/emoji/Emoji_487.json',
    'assets/emoji/Emoji_488.json', 'assets/emoji/Emoji_489.json',
    'assets/emoji/Emoji_490.json', 'assets/emoji/Emoji_491.json',
    'assets/emoji/Emoji_492.json', 'assets/emoji/Emoji_493.json',
    'assets/emoji/Emoji_494.json', 'assets/emoji/Emoji_495.json',
    'assets/emoji/Emoji_496.json', 'assets/emoji/Emoji_497.json',
    'assets/emoji/Emoji_498.json', 'assets/emoji/Emoji_499.json',
    'assets/emoji/Emoji_500.json', 'assets/emoji/Emoji_501.json',
    'assets/emoji/Emoji_502.json', 'assets/emoji/Emoji_503.json',
    'assets/emoji/Emoji_504.json', 'assets/emoji/Emoji_505.json',
    'assets/emoji/Emoji_506.json', 'assets/emoji/Emoji_507.json',
    'assets/emoji/Emoji_508.json', 'assets/emoji/Emoji_509.json',
    'assets/emoji/Emoji_510.json', 'assets/emoji/Emoji_511.json',
    'assets/emoji/Emoji_512.json', 'assets/emoji/Emoji_513.json',
    'assets/emoji/Emoji_514.json', 'assets/emoji/Emoji_515.json',
    'assets/emoji/Emoji_516.json', 'assets/emoji/Emoji_517.json',
    'assets/emoji/Emoji_518.json', 'assets/emoji/Emoji_519.json',
    'assets/emoji/Emoji_520.json', 'assets/emoji/Emoji_521.json',
    'assets/emoji/Emoji_522.json', 'assets/emoji/Emoji_523.json',
    'assets/emoji/Emoji_524.json', 'assets/emoji/Emoji_525.json',
    'assets/emoji/Emoji_526.json', 'assets/emoji/Emoji_527.json',
    'assets/emoji/Emoji_528.json', 'assets/emoji/Emoji_529.json',
    'assets/emoji/Emoji_530.json', 'assets/emoji/Emoji_531.json',
    'assets/emoji/Emoji_532.json', 'assets/emoji/Emoji_533.json',
    'assets/emoji/Emoji_534.json', 'assets/emoji/Emoji_535.json',
    'assets/emoji/Emoji_536.json', 'assets/emoji/Emoji_537.json',
    'assets/emoji/Emoji_538.json', 'assets/emoji/Emoji_539.json',
    'assets/emoji/Emoji_540.json', 'assets/emoji/Emoji_541.json',
    'assets/emoji/Emoji_542.json', 'assets/emoji/Emoji_543.json',
    'assets/emoji/Emoji_544.json', 'assets/emoji/Emoji_545.json',
    'assets/emoji/Emoji_546.json', 'assets/emoji/Emoji_547.json',
    'assets/emoji/Emoji_548.json',
  ];

  static const List<String> all = _bundled;
}
