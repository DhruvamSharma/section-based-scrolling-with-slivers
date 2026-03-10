import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/scroll_mechanics_constants.dart';

/// A sliver that displays a section title (e.g. "For You", "Featured").
///
/// When [onOffsetReported] is provided, wraps the content in
/// SliverLayoutBuilder to report the scroll offset of this section header via
/// precedingScrollExtent.
class SectionHeaderSliver extends StatelessWidget {
  const SectionHeaderSliver({
    required this.section,
    this.onOffsetReported,
    super.key,
  });

  final Sections section;

  /// Called with the scroll offset at which this section header appears.
  /// Only used when offset tracking is needed (Milestone 2+).
  final void Function(double offset)? onOffsetReported;

  @override
  Widget build(BuildContext context) {
    final headerContent = SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverToBoxAdapter(
        child: Text(
          section.label,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );

    if (onOffsetReported == null) {
      return headerContent;
    }

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final offset = constraints.precedingScrollExtent;
        onOffsetReported!(offset);
        return headerContent;
      },
    );
  }
}
