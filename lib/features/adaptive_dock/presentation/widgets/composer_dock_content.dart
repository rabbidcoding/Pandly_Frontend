import 'package:flutter/material.dart';
import '../../domain/adaptive_dock_mode.dart';
import 'attachment_button.dart';
import 'dock_text_field.dart';
import 'voice_send_button.dart';

class ComposerDockContent extends StatelessWidget {
  const ComposerDockContent({
    required this.controller,
    required this.focusNode,
    required this.placeholder,
    required this.submissionState,
    super.key,
    this.onSend,
    this.onAttachmentPressed,
    this.onVoiceLongPress,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String placeholder;
  final ComposerSubmissionState submissionState;
  final VoidCallback? onSend;
  final VoidCallback? onAttachmentPressed;
  final VoidCallback? onVoiceLongPress;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        final hasText = value.text.trim().isNotEmpty;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(width: 4),
            AttachmentButton(
              onPressed: onAttachmentPressed,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: DockTextField(
                controller: controller,
                focusNode: focusNode,
                placeholder: placeholder,
                onSubmitted: onSubmitted,
              ),
            ),
            const SizedBox(width: 4),
            VoiceSendButton(
              hasText: hasText,
              submissionState: submissionState,
              onSendTap: onSend,
              onVoiceLongPress: onVoiceLongPress,
            ),
            const SizedBox(width: 4),
          ],
        );
      },
    );
  }
}
