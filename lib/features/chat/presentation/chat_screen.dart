import 'package:flutter/material.dart';
import '../../../design_system/bento/bento_card.dart';
import '../../../design_system/colors/pandly_colors.dart';
import '../../../design_system/typography/pandly_typography.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({
    required this.messages,
    super.key,
  });

  final List<String> messages;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 130),
      itemCount: messages.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final isUser = index % 2 == 0;
        final message = messages[index];

        return Align(
          alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: BentoCard(
              variant: isUser ? BentoCardVariant.accent : BentoCardVariant.glass,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isUser ? 'Antoine' : 'Kaelen Everwood',
                        style: PandlyTypography.labelSmall.copyWith(
                          color: isUser ? PandlyColors.emberGlow : PandlyColors.softFurOrange,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '21:26',
                        style: PandlyTypography.instrument.copyWith(fontSize: 10),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    message,
                    style: PandlyTypography.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
