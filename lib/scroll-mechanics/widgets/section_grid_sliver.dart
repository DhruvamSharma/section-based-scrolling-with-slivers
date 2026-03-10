import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/music_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/music_grid_card.dart';

/// A sliver that displays a grid of [MusicGridCard] items.
///
/// Replaces the repeated [SliverGrid.builder] logic that was duplicated
/// for each section. Use [mainAxisExtent] when you need fixed row height
/// (e.g. "For You" section); otherwise [childAspectRatio] controls sizing.
class SectionGridSliver extends StatelessWidget {
  const SectionGridSliver({
    required this.items,
    this.mainAxisExtent,
    this.childAspectRatio = 0.8,
    this.crossAxisCount = 2,
    this.crossAxisSpacing = 16,
    this.mainAxisSpacing = 16,
    super.key,
  });

  final List<MusicObject> items;

  /// Fixed height per grid item. If set, overrides [childAspectRatio].
  final double? mainAxisExtent;

  final double childAspectRatio;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;

  @override
  Widget build(BuildContext context) {
    final gridDelegate = mainAxisExtent != null
        ? SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: crossAxisSpacing,
            mainAxisSpacing: mainAxisSpacing,
            childAspectRatio: childAspectRatio,
            mainAxisExtent: mainAxisExtent,
          )
        : SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: crossAxisSpacing,
            mainAxisSpacing: mainAxisSpacing,
            childAspectRatio: childAspectRatio,
          );

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      sliver: SliverGrid.builder(
        gridDelegate: gridDelegate,
        itemCount: items.length,
        itemBuilder: (context, index) {
          final musicObject = items[index];
          return MusicGridCard(musicObject: musicObject);
        },
      ),
    );
  }
}
