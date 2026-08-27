import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/pandly_colors.dart';

class AttachmentButton extends StatelessWidget {
  const AttachmentButton({
    super.key,
    this.onPressed,
    this.isOpen = false,
  });

  final VoidCallback? onPressed;
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Adjuntar contenido o medios',
      button: true,
      child: IconButton(
        onPressed: () {
          HapticFeedback.lightImpact();
          if (onPressed != null) {
            onPressed!();
          }
        },
        icon: AnimatedRotation(
          turns: isOpen ? 0.125 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withAlpha(20),
            ),
            child: const Icon(
              Icons.add_rounded,
              color: PandlyColors.snowWhite,
              size: 20,
            ),
          ),
        ),
        tooltip: 'Adjuntar',
      ),
    );
  }
}
