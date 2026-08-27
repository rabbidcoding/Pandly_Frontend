import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../design_system/bento/bento_card.dart';
import '../../../design_system/colors/pandly_colors.dart';
import '../../../design_system/typography/pandly_typography.dart';
import '../../../localization/locale_controller.dart';
import '../../../localization/rolu_localization.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final currentLocale = ref.watch(localeProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 130),
      children: [
        Center(
          child: Column(
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: PandlyColors.slateGlass,
                  shape: BoxShape.circle,
                  border: Border.all(color: PandlyColors.redPandaEmber, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x66E6533C),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('🐼', style: TextStyle(fontSize: 44)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Antoine',
                style: PandlyTypography.headlineSmall.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '@antoineceo • Master Creator',
                style: PandlyTypography.metadata,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Language & Localization Picker Card
        BentoCard(
          variant: BentoCardVariant.glass,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.language_rounded, color: PandlyColors.softFurOrange),
                  const SizedBox(width: 8),
                  Text(
                    l10n.switchLanguage,
                    style: PandlyTypography.titleMedium.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildLocaleChip(ref, const Locale('en'), 'English 🇺🇸', currentLocale),
                  _buildLocaleChip(ref, const Locale('es'), 'Español 🇪🇸', currentLocale),
                  _buildLocaleChip(ref, const Locale('es', 'MX'), 'Español (MX) 🇲🇽', currentLocale),
                  _buildLocaleChip(ref, const Locale('pt', 'BR'), 'Português (BR) 🇧🇷', currentLocale),
                  _buildLocaleChip(ref, const Locale('de'), 'Deutsch 🇩🇪', currentLocale),
                  _buildLocaleChip(ref, const Locale('fr'), 'Français 🇫🇷', currentLocale),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        BentoCard(
          variant: BentoCardVariant.elevated,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Design System Spec', style: PandlyTypography.bodyMedium),
              Text('Post-Frontier v1.0', style: PandlyTypography.instrument),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLocaleChip(
    WidgetRef ref,
    Locale locale,
    String label,
    Locale? currentLocale,
  ) {
    final isSelected = currentLocale == locale ||
        (currentLocale == null && locale.languageCode == 'en');

    return ChoiceChip(
      selected: isSelected,
      label: Text(label),
      selectedColor: PandlyColors.redPandaEmber,
      backgroundColor: PandlyColors.slateGlass,
      labelStyle: TextStyle(
        color: isSelected ? PandlyColors.snowWhite : PandlyColors.coolSilver,
        fontSize: 12,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
      ),
      onSelected: (_) {
        ref.read(localeProvider.notifier).setLocale(locale);
      },
    );
  }
}
