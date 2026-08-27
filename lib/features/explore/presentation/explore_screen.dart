import 'package:flutter/material.dart';
import '../../../design_system/bento/bento_card.dart';
import '../../../design_system/colors/pandly_colors.dart';
import '../../../design_system/typography/pandly_typography.dart';
import '../../../localization/rolu_localization.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final worlds = [
      ('Cyberpunk Syndicate', 'Sci-Fi Roleplay', '1.2k active'),
      ('Eldoria Academy', 'Fantasy High Lore', '840 active'),
      ('Solaris Station', 'Space Exploration', '512 active'),
      ('Crimson Hollow', 'Gothic Mystery', '390 active'),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 130),
      children: [
        Text(
          l10n.worldHeading,
          style: PandlyTypography.headlineMedium,
        ),
        const SizedBox(height: 16),
        ...worlds.map((w) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: BentoCard(
                variant: BentoCardVariant.glass,
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: const ShapeDecoration(
                        color: PandlyColors.slateGlass,
                        shape: StadiumBorder(),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.public_rounded,
                          color: PandlyColors.emberGlow,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            w.$1,
                            style: PandlyTypography.titleMedium.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${w.$2} • ${w.$3}',
                            style: PandlyTypography.metadata,
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: PandlyColors.coolSilver,
                      size: 16,
                    ),
                  ],
                ),
              ),
            )),
      ],
    );
  }
}
