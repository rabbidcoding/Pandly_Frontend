import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../../core/theme/pandly_colors.dart';
import 'emoji_picker_sheet.dart';
import 'post_footer_models.dart';
import 'reaction_pill.dart';
import 'top_comments_card.dart';

/// ═══════════════════════════════════════════════════════════════════════
/// UNIVERSAL POST FOOTER
/// ═══════════════════════════════════════════════════════════════════════
///
/// Layout (top → bottom):
///
///   Row 1  [❤ 1.2K][😂 843][🔥 612][😱 431][🎉 298][😢 187]   ← ranks 1-6
///   Row 2  [😎 154][🤠 121][🤑 98][ 😇🤓🤡 +165 ]  ( ➕ )( 💬 )  ← 7-9 +
///          personal pills (user-only custom emojis) append here        overflow
///   ── glass superellipse card ──
///   top comment #1
///   ────────── hairline ──────────
///   top comment #2
///   Ver N comentarios
///
/// STATE OWNERSHIP
/// ---------------
/// The footer owns *local optimistic* state only. Every mutation is also
/// reported upward so the app layer can sync with the server.
///
/// TODO(BACKEND) — integration map:
///   • Initial state  ← GET /posts/{id}/reactions + /comments/top + /count
///   • Pill toggle    → POST /posts/{id}/reactions/toggle {emojiId}
///                      (optimistic ±1 locally; reconcile with response)
///   • Custom pick    → same endpoint. Server rule: if the emoji is not in
///     the post's top-K aggregates it becomes a per-user reaction row —
///     global count grows (others see it inside the overflow pill's
///     combined counter) while the author ALSO gets a personal compact
///     pill rendered from [myPersonal].
///   • Heart pinning  ← server orders aggregates with heart first; client
///     re-pins defensively in [_orderedReactions].
/// ═══════════════════════════════════════════════════════════════════════
class PostFooter extends StatefulWidget {
  const PostFooter({
    super.key,
    this.reactions = demoReactions,
    this.topComments = demoTopComments,
    this.totalComments = 3,
    this.onCommentsTap,
    this.onViewAllCommentsTap,
  });

  /// Aggregated reactions, popularity-ordered, heart pinned first.
  /// TODO(BACKEND): from GET /reactions — client never sorts server data
  /// except defensively re-pinning the heart.
  final List<ReactionStat> reactions;

  /// Top 2 comments by popularity. TODO(BACKEND): GET /comments/top?limit=2
  final List<PostComment> topComments;

  /// Total comments. TODO(BACKEND): GET /comments/count
  final int totalComments;

  final VoidCallback? onCommentsTap;
  final VoidCallback? onViewAllCommentsTap;

  /// ── DEMO DATA (backend offline) ──────────────────────────────────────
  /// TODO(BACKEND): delete once the reactions/comments endpoints land.
  static const demoReactions = <ReactionStat>[
    ReactionStat(emojiAsset: EmojiCatalog.heart, count: 1284),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_7.json', count: 843),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_146.json', count: 612),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_54.json', count: 431),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_148.json', count: 298),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_134.json', count: 187),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_107.json', count: 154),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_104.json', count: 121),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_105.json', count: 98),
    // ranks 10-12 → rendered as icons inside the overflow pill:
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_103.json', count: 64),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_106.json', count: 41),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_109.json', count: 27),
    // long tail → only counted inside the overflow combined counter:
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_103.json', count: 18),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_109.json', count: 9),
    ReactionStat(emojiAsset: 'assets/emoji/Emoji_146.json', count: 6),
  ];

  static const demoTopComments = <PostComment>[
    PostComment(
      id: 'c1',
      alias: 'Miss Heed',
      body:
          'Este post me arrancó una sonrisa enorme, la vibra del panda rojo '
          'en el espacio es exactamente lo que necesitaba hoy. ¿Cuándo '
          'sacan más stickers de esta serie?',
    ),
    PostComment(
      id: 'c2',
      alias: 'Gerson',
      body: 'El carrusel de banners quedó fluidísimo, se siente nativo.',
    ),
  ];

  @override
  State<PostFooter> createState() => _PostFooterState();
}

class _PostFooterState extends State<PostFooter> {
  late List<ReactionStat> _reactions;
  final List<String> _myPersonal = <String>[];

  @override
  void initState() {
    super.initState();
    _reactions = List.of(widget.reactions);
  }

  /// Heart always first (product rule), then popularity order as received.
  List<ReactionStat> get _orderedReactions {
    final list = List.of(_reactions);
    final heartIdx = list.indexWhere((r) => r.emojiAsset == EmojiCatalog.heart);
    if (heartIdx > 0) {
      final heart = list.removeAt(heartIdx);
      list.insert(0, heart);
    }
    return list;
  }

  void _toggle(ReactionStat stat) {
    setState(() {
      final i = _reactions.indexOf(stat);
      final r = _reactions[i];
      _reactions[i] = r.copyWith(
        reactedByMe: !r.reactedByMe,
        count: r.count + (r.reactedByMe ? -1 : 1),
      );
    });
    // TODO(BACKEND): fire-and-forget POST /reactions/toggle {emojiId};
    // reconcile the optimistic count with the server response.
  }

  Future<void> _pickCustomEmoji() async {
    final asset = await showEmojiPickerSheet(context);
    if (asset == null || !mounted) return;

    final existing = _reactions.where((r) => r.emojiAsset == asset).toList();
    if (existing.isNotEmpty) {
      // Repeated emoji → joins its global aggregate.
      _toggle(existing.first);
      return;
    }
    // Not among the post's aggregates → personal pill, user-only.
    // (For everyone else it just lives inside the global overflow count.)
    // TODO(BACKEND): POST /reactions/toggle creates the per-user row.
    setState(() {
      if (_myPersonal.contains(asset)) {
        _myPersonal.remove(asset);
      } else {
        _myPersonal.add(asset);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final ordered = _orderedReactions;
    final top9 = ordered.take(9).toList();
    final rest = ordered.length > 9 ? ordered.sublist(9) : const <ReactionStat>[];

    // Overflow counter = everything beyond the 9 main pills.
    final overflowCount = rest.fold<int>(0, (s, r) => s + r.count);
    final overflowIcons = rest.take(3).map((r) => r.emojiAsset).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── Row 1: ranks 1-6 (Wrap → graceful on ultra-narrow screens) ──
        Wrap(
          spacing: 4,
          runSpacing: 4,
          children: [
            for (var i = 0; i < 6 && i < top9.length; i++)
              ReactionPill(
                emojiAsset: top9[i].emojiAsset,
                count: top9[i].count,
                selected: top9[i].reactedByMe,
                onToggle: () => _toggle(top9[i]),
              ),
          ],
        ),
        const SizedBox(height: 5),

        // ── Row 2: ranks 7-9 + overflow + circular actions ──
        Row(
          children: [
            for (var i = 6; i < 9 && i < top9.length; i++) ...[
              if (i > 6) const SizedBox(width: 4),
              ReactionPill(
                emojiAsset: top9[i].emojiAsset,
                count: top9[i].count,
                selected: top9[i].reactedByMe,
                onToggle: () => _toggle(top9[i]),
              ),
            ],
            if (overflowIcons.isNotEmpty) ...[
              const SizedBox(width: 4),
              _OverflowPill(icons: overflowIcons, count: overflowCount),
            ],
            const Spacer(),
            _CircularAddPill(onTap: _pickCustomEmoji),
            const SizedBox(width: 5),
            _CircularCommentsPill(
              onTap: widget.onCommentsTap,
            ),
          ],
        ),

        // ── Personal pills (user-only custom emojis) — own Wrap row so
        // they can never push the circular actions off-screen. ──
        if (_myPersonal.isNotEmpty) ...[
          const SizedBox(height: 5),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: [
              for (var i = 0; i < _myPersonal.length; i++)
                ReactionPill(
                  emojiAsset: _myPersonal[i],
                  count: 1,
                  selected: true,
                  compact: true,
                  onToggle: () {
                    setState(() => _myPersonal.removeAt(i));
                    // TODO(BACKEND): toggle-off the per-user reaction row.
                  },
                ),
            ],
          ),
        ],
        const SizedBox(height: 10),

        // ── Top-comments glass card ──
        TopCommentsCard(
          comments: widget.topComments,
          totalComments: widget.totalComments,
          onViewAllTap: widget.onViewAllCommentsTap,
        ),
      ],
    );
  }
}

/// Wide pill: the 3 emojis that follow the main nine + the combined
/// counter of every remaining reaction. Non-interactive for now.
/// TODO(UI+BACKEND): tap → "todas las reacciones" sheet (full aggregate
/// list + reactor avatars from GET /posts/{id}/reactions/people).
class _OverflowPill extends StatelessWidget {
  const _OverflowPill({required this.icons, required this.count});

  final List<String> icons;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 26,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0x14FFFFFF),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0x1AFFFFFF), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < icons.length; i++) ...[
            if (i > 0) const SizedBox(width: 1),
            Lottie.asset(
              icons[i],
              width: 13,
              height: 13,
              repeat: false,
              animate: false,
            ),
          ],
          const SizedBox(width: 3),
          Text(
            '+${_fmt(count)}',
            style: const TextStyle(
              fontSize: 10.5,
              height: 1.0,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  static String _fmt(int n) {
    if (n >= 1000) {
      final v = n / 1000;
      return '${v.toStringAsFixed(v < 10 ? 1 : 0)}K';
    }
    return '$n';
  }
}

/// Circular "+" pill — opens the emoji picker sheet. Gray plus drawn over
/// a neutral emoji, per spec.
class _CircularAddPill extends StatelessWidget {
  const _CircularAddPill({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0x14FFFFFF),
          border: Border.all(color: const Color(0x1AFFFFFF), width: 1),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Lottie.asset(
              EmojiCatalog.demoOrder[5], // 😢 crying cat as neutral base
              width: 14,
              height: 14,
              repeat: false,
              animate: false,
            ),
            Positioned(
              right: 1,
              bottom: 1,
              child: Container(
                width: 11,
                height: 11,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF3A3A3C),
                ),
                child: const Icon(
                  // add_reaction: semantically exact AND avoids colliding
                  // with the dock's add_rounded icon in widget tests.
                  Icons.add_reaction_outlined,
                  size: 9,
                  color: Color(0xFFC8CED8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Circular comments pill — speech bubble.
class _CircularCommentsPill extends StatelessWidget {
  const _CircularCommentsPill({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0x14FFFFFF),
          border: Border.all(color: const Color(0x1AFFFFFF), width: 1),
        ),
        child: const Center(
          child: Icon(
            Icons.mode_comment_outlined,
            size: 13,
            color: PandlyColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
