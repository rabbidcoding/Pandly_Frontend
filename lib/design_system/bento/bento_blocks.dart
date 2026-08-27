import 'package:flutter/material.dart';
import '../colors/pandly_colors.dart';
import '../geometry/pandly_geometry.dart';
import '../typography/pandly_typography.dart';
import 'bento_card.dart';

/// Action Block (1x1): Quick interactive trigger
class BentoActionBlock extends StatelessWidget {
  const BentoActionBlock({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
    this.badge,
    this.color = PandlyColors.redPandaEmber,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final String? badge;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      onTap: onTap,
      variant: BentoCardVariant.glass,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: ShapeDecoration(
                  color: color.withAlpha(46),
                  shape: const PandlySquircleBorder(
                    cornerRadius: PandlyRadius.compact,
                    exponent: PandlyExponent.squircle,
                  ),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              if (badge != null)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: const ShapeDecoration(
                    color: PandlyColors.burntRed,
                    shape: StadiumBorder(),
                  ),
                  child: Text(
                    badge!,
                    style: const TextStyle(
                      color: PandlyColors.snowWhite,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          Text(
            title,
            style: PandlyTypography.titleSmall.copyWith(
              color: PandlyColors.snowWhite,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

/// Character Block: Active character / roleplay persona card
class BentoCharacterBlock extends StatelessWidget {
  const BentoCharacterBlock({
    required this.name,
    required this.role,
    required this.world,
    super.key,
    this.onTap,
  });

  final String name;
  final String role;
  final String world;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      onTap: onTap,
      variant: BentoCardVariant.accent,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const ShapeDecoration(
              color: PandlyColors.softFurOrange,
              shape: CircleBorder(),
            ),
            child: const Center(
              child: Icon(
                Icons.pets_rounded,
                color: PandlyColors.graphiteMist,
                size: 26,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: PandlyTypography.titleMedium.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$role • $world',
                  style: PandlyTypography.metadata,
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: PandlyColors.coolSilver,
          ),
        ],
      ),
    );
  }
}

/// Live Block: Real-time roleplay or community session indicator
class BentoLiveBlock extends StatelessWidget {
  const BentoLiveBlock({
    required this.title,
    required this.activeParticipants,
    super.key,
    this.onTap,
  });

  final String title;
  final int activeParticipants;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      onTap: onTap,
      variant: BentoCardVariant.elevated,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: PandlyColors.emberGlow,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'LIVE NOW',
                style: PandlyTypography.instrument.copyWith(
                  color: PandlyColors.emberGlow,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: PandlyTypography.titleMedium.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$activeParticipants active roleplayers',
            style: PandlyTypography.metadata,
          ),
        ],
      ),
    );
  }
}
