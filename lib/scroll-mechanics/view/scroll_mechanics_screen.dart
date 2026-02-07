import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/artist_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/music_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/scroll_mechanics.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/artist_tile_card.dart';

import 'package:tabbed_list_scroll/scroll-mechanics/widgets/lyno_title_bar.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/music_grid_card.dart';

const double kTabBarHeight = kTextTabBarHeight * 1;

enum Sections {
  forYou(label: 'For You'),
  featured(label: 'Featured'),
  scenes(label: 'Scenes'),
  voices(label: 'Voices');

  const Sections({required this.label});
  final String label;
}

class ScrollMechanicsScreen extends StatefulWidget {
  const ScrollMechanicsScreen({super.key});

  @override
  State<ScrollMechanicsScreen> createState() => _ScrollMechanicsScreenState();
}

class _ScrollMechanicsScreenState extends State<ScrollMechanicsScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final ScrollController scrollController = ScrollController();
  int currentTab = 0;
  static const double expandedToolbarHeight = 230;
  static const double kCollapsedFixedHeight =
      kTextTabBarHeight * 2 + kToolbarHeight;
  static const double kExpandedFixedHeight =
      kTextTabBarHeight * 2 + kToolbarHeight + expandedToolbarHeight;

  bool isOnScrollLocked = false;

  /// section index → scroll offset
  final Map<int, double> sectionOffsets = {};
  final tabs = [
    Tab(text: Sections.forYou.label),
    Tab(text: Sections.featured.label),
    Tab(text: Sections.scenes.label),
    Tab(text: Sections.voices.label),
  ];

  @override
  void initState() {
    tabController = TabController(length: tabs.length, vsync: this);
    scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    if (isOnScrollLocked) return;
    final currentOffset = scrollController.offset;

    var newTab = currentTab;

    final isScrollingDown =
        scrollController.position.userScrollDirection ==
        ScrollDirection.reverse;

    final addedHeight = !isScrollingDown
        ? kExpandedFixedHeight
        : kCollapsedFixedHeight;

    if (sectionOffsets[3] != null &&
        currentOffset + addedHeight >= sectionOffsets[3]!) {
      newTab = 3;
    } else if (sectionOffsets[2] != null &&
        currentOffset + addedHeight >= sectionOffsets[2]!) {
      newTab = 2;
    } else if (sectionOffsets[1] != null &&
        currentOffset + addedHeight >= sectionOffsets[1]!) {
      newTab = 1;
    } else {
      newTab = 0;
    }

    if (newTab != currentTab) {
      currentTab = newTab;
      tabController.animateTo(newTab);
    }
  }

  @override
  void dispose() {
    tabController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: PopupMenuButton(
        color: Theme.of(context).scaffoldBackgroundColor,
        onSelected: (Sections section) async {
          isOnScrollLocked = true;
          final newTab = section.index;
          final targetOffset = sectionOffsets[newTab];

          if (newTab != currentTab && targetOffset != null) {
            currentTab = newTab;
            tabController.animateTo(newTab);
            await scrollController.animateTo(
              targetOffset - kCollapsedFixedHeight,
              duration: const Duration(milliseconds: 300),
              curve: Curves.bounceIn,
            );
          }
          isOnScrollLocked = false;
        },
        itemBuilder: (context) => Sections.values
            .map(
              (tab) => PopupMenuItem(
                value: tab,
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: tab.index == currentTab
                          ? Colors.white
                          : Colors.white.withOpacity(0.4),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      tab.label,
                      style: TextStyle(
                        color: tab.index == currentTab
                            ? Colors.white
                            : Colors.white.withOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
        icon: const CircleAvatar(
          radius: 20,
          child: Icon(Icons.music_note_sharp),
        ),
      ),
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverMainAxisGroup(
            slivers: [
              SliverAppBar(
                pinned: true,
                // floating: true,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
                elevation: 0,
                title: const LynoTitleBar(),
                expandedHeight: expandedToolbarHeight,
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(
                    'https://variety.com/wp-content/uploads/2025/05/Alex_Warren-PC_-Jimmy-Fontaine-e1747781408856.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: TabBarHeader(
                  onTap: (int index) async {
                    isOnScrollLocked = true;
                    final newTab = index;
                    final targetOffset = sectionOffsets[index];

                    if (newTab != currentTab && targetOffset != null) {
                      currentTab = newTab;
                      await scrollController.animateTo(
                        targetOffset - kCollapsedFixedHeight,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.bounceIn,
                      );
                    }
                    isOnScrollLocked = false;
                  },
                  tabController: tabController,
                  tabs: tabs,
                ),
              ),
              _buildSectionMarker(Sections.forYou),
              _buildList(Sections.forYou),
              _buildDivider(),
              _buildSectionMarker(Sections.featured),
              _buildList(Sections.featured),
              _buildDivider(),
              _buildSectionMarker(Sections.scenes),
              _buildList(Sections.scenes),
              _buildDivider(),
              _buildSectionMarker(Sections.voices),
              _buildList(Sections.voices),
            ],
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 400,
              child: Image.network(
                'https://static.vecteezy.com/system/resources/thumbnails/026/987/083/small/continuous-one-line-drawing-abstract-music-note-background-notes-illustration-outline-sketch-of-sound-scribble-hand-drawn-doodle-sketch-minimalism-style-single-line-draw-design-graphic-png.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Center(
              child: Text(
                'Music is Life',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 400,
              child: Image.network(
                'https://static.vecteezy.com/system/resources/thumbnails/026/987/083/small/continuous-one-line-drawing-abstract-music-note-background-notes-illustration-outline-sketch-of-sound-scribble-hand-drawn-doodle-sketch-minimalism-style-single-line-draw-design-graphic-png.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverToBoxAdapter _buildDivider() {
    return const SliverToBoxAdapter(
      child: SizedBox(height: 24), // Airy spacing
    );
  }

  SliverLayoutBuilder _buildSectionMarker(Sections section) {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final startOffset = constraints.precedingScrollExtent;
        if (sectionOffsets[section.index] != startOffset) {
          sectionOffsets[section.index] = startOffset;
        }
        return SliverPadding(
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
      },
    );
  }

  SliverPadding _buildList(Sections section) {
    // Generate dummy content based on index
    // In a real app, this would come from a model

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      sliver: switch (section) {
        Sections.forYou => SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.8,
          ),
          itemCount: kMusicObjects.length,
          itemBuilder: (context, index) {
            final musicObject = kMusicObjects[index];
            return MusicGridCard(musicObject: musicObject);
          },
        ),
        Sections.featured => SliverToBoxAdapter(
          child: SizedBox(
            height: 300,
            child: PageView.builder(
              itemCount: kMusicObjects.length,
              itemBuilder: (context, index) {
                final musicObject = kMusicObjects[index];
                return MusicGridCard(musicObject: musicObject);
              },
            ),
          ),
        ),
        Sections.scenes => SliverList.separated(
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemCount: kArtistObjects.length,
          itemBuilder: (context, index) {
            final artistObject = kArtistObjects[index];
            return ArtistTileCard(artistObject: artistObject);
          },
        ),
        Sections.voices => SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.8,
          ),
          itemCount: kMusicObjects.length,
          itemBuilder: (context, index) {
            final musicObject = kMusicObjects[index];
            return MusicGridCard(musicObject: musicObject);
          },
        ),
      },
    );
  }
}
