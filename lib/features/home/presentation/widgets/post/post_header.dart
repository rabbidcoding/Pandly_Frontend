import 'package:flutter/material.dart';
import '../../../../../core/theme/pandly_colors.dart';
import '../../../../../core/theme/pandly_typography.dart';
import '../../../../../shared/widgets/asset_image_safe.dart';

/// Universal post header — round avatar, alias with gender symbol beside it,
/// small username below, and a ⋯ more button at the right.
/// Deliberately chrome-free (no borders, no backgrounds): it repeats across
/// every post in the feed, so it must stay light and quiet. Apple-style.
class PostHeader extends StatelessWidget {
  const PostHeader({
    super.key,
    required this.avatarPath,
    required this.alias,
    required this.username,
    this.genderSymbol,
    this.genderColor,
    this.onMoreTap,
    this.onHeaderTap,
  });

  final String avatarPath;
  final String alias;
  final String username;

  /// e.g. '♀' / '♂'. Rendered small, right after the alias.
  final String? genderSymbol;
  final Color? genderColor;

  final VoidCallback? onMoreTap;
  final VoidCallback? onHeaderTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Round profile photo
        GestureDetector(
          onTap: onHeaderTap,
          child: ClipOval(
            child: SizedBox(
              width: 42,
              height: 42,
              child: AssetImageSafe(
                assetPath: avatarPath,
                fit: BoxFit.cover,
                // 42dp avatar ×2 for crispness; circular mask, square decode.
                maxDecodeLogicalWidth: 84,
                fallbackWidget: Container(
                  color: PandlyColors.slateGlass,
                  alignment: Alignment.center,
                  child: Text(
                    alias.isNotEmpty ? alias[0].toUpperCase() : '?',
                    style: PandlyTypography.userName.copyWith(fontSize: 17),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),

        // Alias + gender symbol / username below
        Expanded(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onHeaderTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        alias,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: PandlyTypography.userName
                            .copyWith(fontSize: 15.5),
                      ),
                    ),
                    if (genderSymbol != null) ...[
                      const SizedBox(width: 4),
                      Text(
                        genderSymbol!,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          height: 1.0,
                          color: genderColor ?? const Color(0xFF29B6F6),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 1),
                Text(
                  username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: PandlyTypography.diatypeBase.copyWith(
                    fontSize: 12,
                    color: PandlyColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),

        // ⋯ More
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onMoreTap,
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
            child: Icon(
              Icons.more_horiz_rounded,
              size: 20,
              color: PandlyColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}
