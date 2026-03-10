import 'package:flutter/material.dart';

/// Spacing between sections in the scrollable list.
class SectionDividerSliver extends StatelessWidget {
  const SectionDividerSliver({super.key});

  @override
  Widget build(BuildContext context) {
    return const SliverToBoxAdapter(
      child: SizedBox(height: 24),
    );
  }
}
