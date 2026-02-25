import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/music_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/music_grid_card.dart';

class FeaturedCarousal extends StatefulWidget {
  const FeaturedCarousal({super.key});

  @override
  State<FeaturedCarousal> createState() => _FeaturedCarousalState();
}

class _FeaturedCarousalState extends State<FeaturedCarousal> {
  final PageController _pageController = PageController(
    initialPage: 0,
    viewportFraction: 0.8,
  );

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: PageView.custom(
        controller: _pageController,
        padEnds: false,
        childrenDelegate: SliverChildBuilderDelegate(
          childCount: kMusicObjects.length,
          (context, index) {
            final musicObject = kMusicObjects[index];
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
