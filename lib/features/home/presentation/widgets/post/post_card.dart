import 'package:flutter/material.dart';
import 'post_footer.dart';
import 'post_header.dart';
import 'post_image_grid.dart';
import 'post_models.dart';
import 'post_preview_text.dart';
import 'post_single_images.dart';

/// Universal post card — composes the two universal components
/// ([PostHeader] + [PostFooter]) around a format-specific body.
///
/// Body routing comes from [detectPostFormat] (smart, data-driven):
///   grid     → header · title+preview · adaptive grid
///   cover    → header · horizontal image · title+preview
///   vertical → header · title+preview · portrait image
///   text     → header · title + 4-paragraph preview
class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final PostData post;

  @override
  Widget build(BuildContext context) {
    final format = detectPostFormat(post);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        PostHeader(
          avatarPath: post.author.avatarAsset,
          alias: post.author.alias,
          username: post.author.username,
          genderSymbol: post.author.genderSymbol,
          genderColor: post.author.genderColor,
          // TODO(NAV): author profile screen + post options sheet.
          onHeaderTap: () {},
          onMoreTap: () {},
        ),
        const SizedBox(height: 12),
        ..._buildBody(format),
        const SizedBox(height: 14),
        PostFooter(
          // TODO(BACKEND): real per-post reaction/comment state.
          onCommentsTap: () {},
          onViewAllCommentsTap: () {},
        ),
      ],
    );
  }

  List<Widget> _buildBody(PostFormat format) {
    switch (format) {
      case PostFormat.grid:
        return [
          PostPreviewText(title: post.title, body: post.body),
          const SizedBox(height: 12),
          PostImageGrid(images: post.images),
        ];

      case PostFormat.cover:
        return [
          PostCoverImage(image: post.images.first),
          const SizedBox(height: 12),
          PostPreviewText(title: post.title, body: post.body),
        ];

      case PostFormat.vertical:
        return [
          PostPreviewText(title: post.title, body: post.body),
          const SizedBox(height: 12),
          PostVerticalImage(image: post.images.first),
        ];

      case PostFormat.text:
        return [
          PostPreviewText(
            title: post.title,
            body: post.body,
            maxParagraphs: 4,
          ),
        ];
    }
  }
}
