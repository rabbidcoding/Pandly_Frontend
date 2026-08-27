import 'package:flutter/material.dart';
import '../../../../../core/theme/pandly_colors.dart';

/// Post text block: title + fading preview paragraphs.
/// The preview clips at [maxLines] and dissolves gradually via a
/// bottom ShaderMask, ending in a subtle ⋯ — Apple-style teaser.
class PostPreviewText extends StatelessWidget {
  const PostPreviewText({
    super.key,
    required this.title,
    required this.body,
    this.maxParagraphs = 2,
  });

  final String title;
  final String body;

  /// 2 paragraphs for image posts, 4 for text-only posts.
  final int maxParagraphs;

  // Lines per paragraph estimate: body paragraphs are separated by \n.
  static const int _linesPerParagraph = 3;

  @override
  Widget build(BuildContext context) {
    final maxLines = maxParagraphs * _linesPerParagraph;
    // TODO(UI): detect truncation precisely with TextPainter didOverflow;
    // length heuristic is enough for the mockup feed.
    final isTruncated = body.length > maxParagraphs * 140;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 16,
            height: 1.25,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              Colors.white,
              Colors.transparent,
            ],
            stops: [0.0, 0.62, 1.0],
          ).createShader(bounds),
          blendMode: BlendMode.dstIn,
          child: Text(
            body,
            maxLines: maxLines,
            overflow: TextOverflow.clip,
            style: const TextStyle(
              fontSize: 13,
              height: 1.45,
              color: Color(0xE6FFFFFF),
            ),
          ),
        ),
        if (isTruncated)
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Text(
              '⋯',
              style: TextStyle(
                fontSize: 14,
                height: 1.0,
                color: PandlyColors.textSecondary,
              ),
            ),
          ),
      ],
    );
  }
}
