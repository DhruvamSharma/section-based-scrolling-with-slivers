// Full scroll mechanics (reference). All milestones: UI, offsets,
// tabs, tap, FAB.
import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/music_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/scroll_mechanics_constants.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/bottom_artwork_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/lyno_title_bar.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_divider_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_grid_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_header_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/tab_bar_header.dart';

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

  /// Prevents the scroll listener from fighting programmatic scroll animations.
  /// When true, _onScroll ignores scroll events
  /// (e.g. during tab tap or FAB jump).
  bool isOnScrollLocked = false;

  /// Maps section index → scroll offset at which that section header appears.
  /// Populated by SectionHeaderSliver via
  /// SliverLayoutBuilder.precedingScrollExtent.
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

  /// Updates the selected tab based on scroll position.
  /// Compares currentOffset + kCollapsedFixedHeight against sectionOffsets
  /// to determine which section is currently visible under the pinned header.
  void _onScroll() {
    if (isOnScrollLocked) return;
    final currentOffset = scrollController.offset;
    var newTab = currentTab;

    if (sectionOffsets[3] != null &&
        currentOffset + kCollapsedFixedHeight >= sectionOffsets[3]!) {
      newTab = 3;
    } else if (sectionOffsets[2] != null &&
        currentOffset + kCollapsedFixedHeight >= sectionOffsets[2]!) {
      newTab = 2;
    } else if (sectionOffsets[1] != null &&
        currentOffset + kCollapsedFixedHeight >= sectionOffsets[1]!) {
      newTab = 1;
    } else {
      newTab = 0;
    }

    if (newTab != currentTab) {
      currentTab = newTab;
      tabController.animateTo(newTab);
    }
  }

  /// Scrolls to the given section and updates the tab bar.
  /// Used by both tab tap and FAB menu selection.
  Future<void> _scrollToSection(
    int index, {
    Curve curve = Curves.easeInOut,
  }) async {
    final targetOffset = sectionOffsets[index];
    if (targetOffset == null) return;

    isOnScrollLocked = true;
    if (index != currentTab) {
      currentTab = index;
      tabController.animateTo(index);
    }
    await scrollController.animateTo(
      targetOffset - kCollapsedFixedHeight,
      duration: const Duration(milliseconds: 300),
      curve: curve,
    );
    isOnScrollLocked = false;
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
      floatingActionButton: PopupMenuButton<Sections>(
        color: Theme.of(context).scaffoldBackgroundColor,
        onSelected: (Sections section) async {
          final newTab = section.index;
          if (newTab != currentTab && sectionOffsets[newTab] != null) {
            await _scrollToSection(newTab, curve: Curves.bounceIn);
          }
        },
        itemBuilder: (context) => Sections.values
            .map(
              (tab) => PopupMenuItem<Sections>(
                value: tab,
                child: Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: tab.index == currentTab
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.4),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      tab.label,
                      style: TextStyle(
                        color: tab.index == currentTab
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.4),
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
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                surfaceTintColor: Theme.of(context).scaffoldBackgroundColor,
                elevation: 0,
                title: const LynoTitleBar(),
                expandedHeight: kExpandedToolbarHeight,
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
                    if (sectionOffsets[index] != null) {
                      await _scrollToSection(index);
                    }
                  },
                  tabController: tabController,
                  tabs: tabs,
                ),
              ),
              SectionHeaderSliver(
                section: Sections.forYou,
                onOffsetReported: (offset) {
                  if (sectionOffsets[Sections.forYou.index] != offset) {
                    sectionOffsets[Sections.forYou.index] = offset;
                  }
                },
              ),
              const SectionGridSliver(
                items: kMusicObjects,
                mainAxisExtent: 200,
              ),
              const SectionDividerSliver(),
              SectionHeaderSliver(
                section: Sections.featured,
                onOffsetReported: (offset) {
                  if (sectionOffsets[Sections.featured.index] != offset) {
                    sectionOffsets[Sections.featured.index] = offset;
                  }
                },
              ),
              const SectionGridSliver(items: kMusicObjects),
              const SectionDividerSliver(),
              SectionHeaderSliver(
                section: Sections.scenes,
                onOffsetReported: (offset) {
                  if (sectionOffsets[Sections.scenes.index] != offset) {
                    sectionOffsets[Sections.scenes.index] = offset;
                  }
                },
              ),
              const SectionGridSliver(items: kMusicObjects),
              const SectionDividerSliver(),
              SectionHeaderSliver(
                section: Sections.voices,
                onOffsetReported: (offset) {
                  if (sectionOffsets[Sections.voices.index] != offset) {
                    sectionOffsets[Sections.voices.index] = offset;
                  }
                },
              ),
              const SectionGridSliver(items: kMusicObjects),
            ],
          ),
          const BottomArtworkSliver(),
        ],
      ),
    );
  }
}
