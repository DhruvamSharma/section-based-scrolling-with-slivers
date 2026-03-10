// Milestone 1: UI-only layout.
// File: lib/scroll-mechanics/view/scroll_mechanics_milestone_1.dart
//
// Visual structure only: app bar, title bar, tab bar, section headers, content.
// No scroll logic, offset tracking, or FAB. Tab bar is cosmetic only.

import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/music_object.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/scroll_mechanics_constants.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/bottom_artwork_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/lyno_title_bar.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_divider_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_grid_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/section_header_sliver.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/tab_bar_header.dart';

class ScrollMechanicsMilestone1Screen extends StatefulWidget {
  const ScrollMechanicsMilestone1Screen({super.key});

  @override
  State<ScrollMechanicsMilestone1Screen> createState() =>
      _ScrollMechanicsMilestone1ScreenState();
}

class _ScrollMechanicsMilestone1ScreenState
    extends State<ScrollMechanicsMilestone1Screen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverMainAxisGroup(
            slivers: [
              // Collapsible app bar with background image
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
              // Tab bar (no onTap logic yet—purely visual)
              SliverPersistentHeader(
                pinned: true,
                delegate: TabBarHeader(
                  onTap: (_) {}, // No-op: tabs don't scroll to sections yet
                  tabController: tabController,
                  tabs: tabs,
                ),
              ),
              // Section headers (no offset reporting yet)
              const SectionHeaderSliver(section: Sections.forYou),
              const SectionGridSliver(
                items: kMusicObjects,
                mainAxisExtent: 200,
              ),
              const SectionDividerSliver(),
              const SectionHeaderSliver(section: Sections.featured),
              const SectionGridSliver(items: kMusicObjects),
              const SectionDividerSliver(),
              const SectionHeaderSliver(section: Sections.scenes),
              const SectionGridSliver(items: kMusicObjects),
              const SectionDividerSliver(),
              const SectionHeaderSliver(section: Sections.voices),
              const SectionGridSliver(items: kMusicObjects),
            ],
          ),
          const BottomArtworkSliver(),
        ],
      ),
    );
  }
}
