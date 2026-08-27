import 'package:flutter/material.dart';
import '../../../../../design_system/geometry/pandly_geometry.dart';
import '../../../../../core/theme/pandly_colors.dart';
import 'post_footer_models.dart';

/// Universal top-comments card: superellipse light-gray glass rectangle
/// showing the #1 comment, a hairline gray separator, the #2 comment, and
/// the total-comments line. Comments clip to one paragraph — overflow
/// fades out and ends in ⋯. No BackdropFilter: plain translucent fill so
/// the feed stays cheap to render.
class TopCommentsCard extends StatelessWidget {
  const TopCommentsCard({
    super.key,
    required this.comments,
    required this.totalComments,
    this.onViewAllTap,
  });

  /// Exactly the top 2 by popularity (server-ranked).
  /// TODO(BACKEND): GET /posts/{id}/comments/top?limit=2
  final List<PostComment> comments;

  /// Total comments on the post — rendered as "Ver N comentarios".
  /// TODO(BACKEND): GET /posts/{id}/comments/count
  final int totalComments;

  final VoidCallback? onViewAllTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      decoration: const ShapeDecoration(
        // Light glass: almost-white gray, very translucent, zero blur.
        color: Color(0x14FFFFFF),
        shape: PandlySquircleBorder(
          cornerRadius: 18,
          exponent: PandlyExponent.button,
          side: BorderSide(color: Color(0x1FFFFFFF), width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (comments.isNotEmpty) _CommentBody(comment: comments[0]),
          if (comments.length > 1) ...[
            const SizedBox(height: 8),
            // Hairline gray semi-transparent separator.
            Container(height: 1, color: const Color(0x24FFFFFF)),
            const SizedBox(height: 8),
            _CommentBody(comment: comments[1]),
          ],
          const SizedBox(height: 6),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onViewAllTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Text(
                totalComments == 1
                    ? 'Ver 1 comentario'
                    : 'Ver $totalComments comentarios',
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.0,
                  color: PandlyColors.textTertiary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CommentBody extends StatelessWidget {
  const _CommentBody({required this.comment});

  final PostComment comment;

  @override
  Widget build(BuildContext context) {
    final body = '${comment.alias}  ${comment.body}';
    return Text(
      body,
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
        fontSize: 12.5,
        height: 1.35,
        color: Color(0xE6FFFFFF),
      ),
    );
  }
}
