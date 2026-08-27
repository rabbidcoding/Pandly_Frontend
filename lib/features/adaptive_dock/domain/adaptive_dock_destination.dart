import 'package:flutter/material.dart';

class AdaptiveDockDestination {
  const AdaptiveDockDestination({
    required this.id,
    required this.label,
    required this.activeIcon,
    required this.inactiveIcon,
    this.semanticLabel,
  });

  final String id;
  final String label;
  final IconData activeIcon;
  final IconData inactiveIcon;
  final String? semanticLabel;
}
