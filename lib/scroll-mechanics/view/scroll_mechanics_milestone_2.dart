// Milestone 2: Section offset tracking.
// File: lib/scroll-mechanics/view/scroll_mechanics_milestone_2.dart
//
// Stores scroll offset per section via
// SliverLayoutBuilder.precedingScrollExtent.
// Data collected but not yet used (no scroll listener or jumping).

import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/music_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/scroll_mechanics_constants.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/bottom_artwork_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/lyno_title_bar.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_divider_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_grid_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_header_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/tab_bar_header.dart';

class ScrollMechanicsMilestone2Screen extends StatefulWidget {
  const ScrollMechanicsMilestone2Screen({super.key});

  @override
  State<ScrollMechanicsMilestone2Screen> createState() =>
      _ScrollMechanicsMilestone2ScreenState();
}

class _ScrollMechanicsMilestone2ScreenState
    extends State<ScrollMechanicsMilestone2Screen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final ScrollController scrollController = ScrollController();

  /// Maps section index → scroll offset at which that section header appears.
  /// precedingScrollExtent gives us the total scroll extent before this sliver,
  /// which is exactly the offset we need to
  /// scroll to when jumping to a section.
  final Map<int, double> sectionOffsets = {};

  final tabs = [
    Tab(text: Sections.forYou.label),
    Tab(text: Sections.featured.label),
    Tab(text: Sections.scenes.label),
    Tab(text: Sections.voices.label),
  ];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: tabs.length, vsync: this);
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
                  onTap: (_) {},
                  tabController: tabController,
                  tabs: tabs,
                ),
              ),
              // Section headers now report their offsets via onOffsetReported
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
