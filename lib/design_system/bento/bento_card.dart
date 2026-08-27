import 'package:flutter/material.dart';
import '../colors/pandly_colors.dart';
import '../geometry/pandly_geometry.dart';
import '../liquid_glass/rolu_glass_lens.dart';
import '../liquid_glass/rolu_glass_styles.dart';

enum BentoCardVariant {
  standard,
  elevated,
  accent,
  glass,
}

class BentoCard extends StatelessWidget {
  const BentoCard({
    required this.child,
    super.key,
    this.variant = BentoCardVariant.glass,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.cornerRadius = PandlyRadius.large,
    this.exponent = PandlyExponent.card,
  });

  final Widget child;
  final BentoCardVariant variant;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double cornerRadius;
  final double exponent;

  Color get _backgroundColor {
    switch (variant) {
      case BentoCardVariant.standard:
        return PandlyColors.softGraphite;
      case BentoCardVariant.elevated:
        return PandlyColors.slateGlass;
      case BentoCardVariant.accent:
        return const Color(0x1DE6533C);
      case BentoCardVariant.glass:
        return const Color(0x22252A32);
    }
  }

  BorderSide get _borderSide {
    switch (variant) {
      case BentoCardVariant.accent:
        return const BorderSide(color: PandlyColors.redPandaEmber, width: 1);
      case BentoCardVariant.elevated:
        return const BorderSide(color: PandlyColors.mistLine, width: 1);
      case BentoCardVariant.standard:
      case BentoCardVariant.glass:
        return const BorderSide(color: Color(0x33313743), width: 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget cardContent = Container(
      padding: padding,
      decoration: ShapeDecoration(
        color: _backgroundColor,
        shape: PandlySquircleBorder(
          cornerRadius: cornerRadius,
          exponent: exponent,
          side: _borderSide,
        ),
      ),
      child: child,
    );

    if (variant == BentoCardVariant.glass) {
      cardContent = RoluGlassLens(
        style: RoluLiquidGlassStyles.standardCard,
        child: Padding(
          padding: padding,
          child: child,
        ),
      );
    }

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: PandlySquircleBorder(
            cornerRadius: cornerRadius,
            exponent: exponent,
          ),
          onTap: onTap,
          child: cardContent,
        ),
      );
    }

    return cardContent;
  }
}
