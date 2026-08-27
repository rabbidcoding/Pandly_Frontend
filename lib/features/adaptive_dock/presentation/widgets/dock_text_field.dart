import 'package:flutter/material.dart';
import '../../../../core/theme/pandly_colors.dart';
import '../../../../core/theme/pandly_typography.dart';

class DockTextField extends StatelessWidget {
  const DockTextField({
    required this.controller,
    required this.focusNode,
    required this.placeholder,
    super.key,
    this.onSubmitted,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String placeholder;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      minLines: 1,
      maxLines: 4,
      style: PandlyTypography.diatypeBase.copyWith(
        fontSize: 15,
        height: 1.25,
        color: PandlyColors.snowWhite,
      ),
      cursorColor: PandlyColors.redPandaEmber,
      cursorWidth: 1.8,
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: PandlyTypography.searchHint.copyWith(
          fontSize: 14.5,
          color: PandlyColors.textSecondary,
        ),
        border: InputBorder.none,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
      ),
      onSubmitted: onSubmitted,
    );
  }
}
