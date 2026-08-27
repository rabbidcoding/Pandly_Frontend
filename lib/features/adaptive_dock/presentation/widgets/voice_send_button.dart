import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../../../shared/widgets/premium_glass_surface.dart';
import '../../domain/adaptive_dock_mode.dart';

class VoiceSendButton extends StatelessWidget {
  const VoiceSendButton({
    required this.hasText,
    required this.submissionState,
    super.key,
    this.onSendTap,
    this.onVoiceLongPress,
  });

  final bool hasText;
  final ComposerSubmissionState submissionState;
  final VoidCallback? onSendTap;
  final VoidCallback? onVoiceLongPress;

  @override
  Widget build(BuildContext context) {
    final isSending = submissionState == ComposerSubmissionState.sending;

    if (isSending) {
      return const SizedBox(
        width: 40,
        height: 40,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: CircularProgressIndicator(
            strokeWidth: 2.2,
            valueColor: AlwaysStoppedAnimation<Color>(PandlyColors.snowWhite),
          ),
        ),
      );
    }

    if (hasText) {
      return Semantics(
        label: 'Enviar mensaje',
        button: true,
        child: GestureDetector(
          onTap: () {
            HapticFeedback.mediumImpact();
            if (onSendTap != null) onSendTap!();
          },
          child: const SizedBox(
            width: 40,
            height: 40,
            child: PremiumGlassSurface(
              level: GlassLevel.elevated,
              borderRadius: 20.0,
              padding: EdgeInsets.zero,
              gradient: RadialGradient(
                colors: [
                  Color(0xFFFF3B30),
                  Color(0xFFFF2D20),
                  Color(0xFF801008),
                ],
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_upward_rounded,
                  color: PandlyColors.snowWhite,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Semantics(
      label: 'Grabar nota de voz',
      button: true,
      child: GestureDetector(
        onLongPress: () {
          HapticFeedback.mediumImpact();
          if (onVoiceLongPress != null) onVoiceLongPress!();
        },
        child: IconButton(
          onPressed: () {
            HapticFeedback.lightImpact();
          },
          icon: const Icon(
            Icons.mic_none_rounded,
            color: PandlyColors.coolSilver,
            size: 22,
          ),
          tooltip: 'Nota de voz',
        ),
      ),
    );
  }
}
