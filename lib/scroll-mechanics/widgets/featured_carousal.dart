import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/music_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/music_grid_card.dart';

class FeaturedCarousal extends StatefulWidget {
  const FeaturedCarousal({this.reverse = false, super.key});
  final bool reverse;

  @override
  State<FeaturedCarousal> createState() => _FeaturedCarousalState();
}

class _FeaturedCarousalState extends State<FeaturedCarousal> {
  final PageController _pageController = PageController(
    viewportFraction: 0.8,
  );

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = switch (widget.reverse) {
      true => kMusicObjects.reversed.toList(),
      false => kMusicObjects,
    };
    return SizedBox(
      height: 300,
      child: PageView.custom(
        controller: _pageController,
        padEnds: false,
        childrenDelegate: SliverChildBuilderDelegate(
          childCount: content.length,
          (context, index) {
            final musicObject = content[index];
            return Padding(
              padding: const EdgeInsets.only(right: 16),
              child: MusicGridCard(musicObject: musicObject),
            );
          },
        ),
      ),
    );
  }
}
