import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/scroll_mechanics_constants.dart';

class TabBarHeader extends SliverPersistentHeaderDelegate {
  const TabBarHeader({
    required this.onTap,
    required this.tabController,
    required this.tabs,
  });
  final void Function(int index) onTap;
  final TabController tabController;
  final List<Tab> tabs;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: _TabBar(
        onTap: onTap,
        tabController: tabController,
        tabs: tabs,
      ),
    );
  }

  @override
  double get maxExtent => kTabBarHeight;

  @override
  double get minExtent => kTabBarHeight;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}

class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.onTap,
    required this.tabController,
    required this.tabs,
  });
  final void Function(int index) onTap;
  final TabController tabController;
  final List<Tab> tabs;

  @override
  Widget build(BuildContext context) {
    return TabBar(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      controller: tabController,
      tabs: tabs,
      tabAlignment: TabAlignment.start,
      isScrollable: true,
      labelColor: Colors.black, // Text color when selected (on white pill)
      unselectedLabelColor: Colors.white, // Text color when unselected
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Colors.white,
      ),
      indicatorSize: TabBarIndicatorSize.tab, // Pill covers the tab
      labelPadding: const EdgeInsets.symmetric(horizontal: 20),
      dividerColor: Colors.transparent,
      onTap: onTap,
    );
  }
}
