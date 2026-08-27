import 'package:flutter/material.dart';

class BentoGrid extends StatelessWidget {
  const BentoGrid({
    required this.children,
    super.key,
    this.crossAxisCount,
    this.spacing = 12.0,
  });

  final List<Widget> children;
  final int? crossAxisCount;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = crossAxisCount ??
            (width >= 900
                ? 12
                : width >= 600
                    ? 8
                    : 4);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: 1.1,
          ),
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
        );
      },
    );
  }
}
