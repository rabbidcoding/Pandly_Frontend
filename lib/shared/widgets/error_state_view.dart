import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../core/theme/pandly_colors.dart';
import '../../core/theme/pandly_typography.dart';
import '../../design_system/geometry/pandly_geometry.dart';
import 'premium_glass_surface.dart';

/// Branded global crash surface for Pandly.
///
/// Replaces Flutter's default gray/red error grid with a dark-glass
/// composition that belongs to the product. Used as [ErrorWidget.builder]
/// and can be embedded anywhere a subtree fails.
///
/// Never introduces new design tokens — only live core tokens.
class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    super.key,
    this.message,
    this.onRetry,
    this.details,
    this.title,
  });

  /// Human-readable message. When null the widget shows a localized default.
  final String? message;

  /// Optional retry callback. When null no retry affordance is shown.
  final VoidCallback? onRetry;

  /// Original Flutter error details. When non-null and [kDebugMode] is true
  /// an expandable details section is shown.
  final FlutterErrorDetails? details;

  /// Optional custom title. Defaults to Spanish product copy.
  final String? title;

  @override
  Widget build(BuildContext context) {
    final effectiveTitle = title ?? 'Algo salió mal';
    final effectiveMessage =
        message ?? 'Ha ocurrido un error inesperado. Inténtalo de nuevo.';

    return Semantics(
      label: effectiveTitle,
      child: Container(
        color: PandlyColors.oledBase,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: PremiumGlassSurface(
              level: GlassLevel.elevated,
              borderRadius: PandlyRadius.standard,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: PandlyColors.burntRed.withValues(alpha: 0.18),
                      border: Border.all(
                        color: PandlyColors.burntRed.withValues(alpha: 0.45),
                        width: 1,
                      ),
                    ),
                    child: const Icon(
                      Icons.error_outline_rounded,
                      color: PandlyColors.burntRed,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    effectiveTitle,
                    textAlign: TextAlign.center,
                    style: PandlyTypography.sectionTitle.copyWith(
                      color: PandlyColors.snowWhite,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    effectiveMessage,
                    textAlign: TextAlign.center,
                    style: PandlyTypography.actionDescription.copyWith(
                      color: PandlyColors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                  if (onRetry != null) ...[
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: onRetry,
                        style: FilledButton.styleFrom(
                          backgroundColor: PandlyColors.redPandaEmber,
                          foregroundColor: PandlyColors.snowWhite,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              PandlyRadius.compact,
                            ),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          'Reintentar',
                          style: PandlyTypography.diatypeBase.copyWith(
                            color: PandlyColors.snowWhite,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (kDebugMode && details != null) ...[
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(horizontal: 12),
                        childrenPadding:
                            const EdgeInsets.fromLTRB(12, 0, 12, 12),
                        collapsedBackgroundColor:
                            Colors.white.withValues(alpha: 0.06),
                        backgroundColor: Colors.white.withValues(alpha: 0.06),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        collapsedShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        title: Text(
                          'Detalles técnicos',
                          style: PandlyTypography.azeretBase.copyWith(
                            fontSize: 11,
                            color: PandlyColors.textSecondary,
                          ),
                        ),
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: SelectableText(
                              details!.exceptionAsString(),
                              style: PandlyTypography.azeretBase.copyWith(
                                fontSize: 10,
                                height: 1.4,
                                color: PandlyColors.coolSilver,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
