import 'package:flutter/material.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../../../core/theme/pandly_typography.dart';

class VoiceRecordingContent extends StatelessWidget {
  const VoiceRecordingContent({
    required this.duration,
    super.key,
    this.onCancel,
  });

  final Duration duration;
  final VoidCallback? onCancel;

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onCancel,
            child: Row(
              children: [
                const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: PandlyColors.coolSilver,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  'Desliza para cancelar',
                  style: PandlyTypography.diatypeBase.copyWith(
                    fontSize: 12,
                    color: PandlyColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: PandlyColors.intenseRed,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x99FF2D20),
                      blurRadius: 6,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Text(
                _formatDuration(duration),
                style: PandlyTypography.counterText.copyWith(
                  fontSize: 13,
                  color: PandlyColors.snowWhite,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
