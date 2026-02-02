import 'dart:async';

import 'package:flutter/material.dart';

import 'package:tabbed_list_scroll/scroll-mechanics/widgets/account_card.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/insight_card.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/investment_ticker.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/widgets/transaction_tile.dart';

const double kTabBarHeight = kTextTabBarHeight * 2;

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

  /// section index → scroll offset
  final Map<int, double> sectionOffsets = {};
  final tabs = const [
    Tab(
      child: Text('ACCOUNTS'),
    ),
    Tab(
      child: Text('TRANSACTIONS'),
    ),
    Tab(
      child: Text('INSIGHTS'),
    ),
    Tab(
      child: Text('INVESTMENTS'),
    ),
  ];

  @override
  void initState() {
    tabController = TabController(length: tabs.length, vsync: this);
    scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final currentOffset = scrollController.offset;

    var newTab = currentTab;

    if (sectionOffsets[3] != null &&
        currentOffset + kTabBarHeight >= sectionOffsets[3]!) {
      newTab = 3;
    } else if (sectionOffsets[2] != null &&
        currentOffset + kTabBarHeight >= sectionOffsets[2]!) {
      newTab = 2;
    } else if (sectionOffsets[1] != null &&
        currentOffset + kTabBarHeight >= sectionOffsets[1]!) {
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
      backgroundColor: const Color(0xFF050510), // Deep space blue/black
      body: CustomScrollView(
        controller: scrollController,
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabBarHeader(
              TabBar(
                controller: tabController,
                tabs: tabs,
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                labelColor: const Color(0xFF00E5FF), // Cyan accent
                unselectedLabelColor: Colors.white60,
                indicatorColor: const Color(0xFF00E5FF),
                indicatorSize: TabBarIndicatorSize.label,
                dividerColor: Colors.transparent,
                onTap: (int index) {
                  // ... existing logic ...
                  final newTab = index;
                  final targetOffset = sectionOffsets[index];

                  if (newTab != currentTab && targetOffset != null) {
                    currentTab = newTab;
                    unawaited(
                      scrollController.animateTo(
                        targetOffset - kTabBarHeight,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.bounceIn,
                      ),
                    );
                  }
                },
              ),
            ),
          ),
          _buildSectionMarker(0),
          _buildList(0),
          _buildDivider(),
          _buildSectionMarker(1),
          _buildList(1),
          _buildDivider(),
          _buildSectionMarker(2),
          _buildList(2),
          _buildDivider(),
          _buildSectionMarker(3),
          _buildList(3),
        ],
      ),
    );
  }

  SliverToBoxAdapter _buildDivider() {
    return const SliverToBoxAdapter(
      child: SizedBox(height: 20), // Spacer instead of line
    );
  }

  SliverLayoutBuilder _buildSectionMarker(int index) {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final startOffset = constraints.precedingScrollExtent;
        if (sectionOffsets[index] != startOffset) {
          sectionOffsets[index] = startOffset;
        }
        return const SliverToBoxAdapter(
          child: SizedBox.shrink(),
        );
      },
    );
  }

  SliverList _buildList(int sectionIndex) {
    final count = sectionIndex == 3? 10: 6; // More transactions

    return SliverList.builder(
      itemCount: count,
      itemBuilder: (context, index) {
        if (sectionIndex == 0) {
          // ACCOUNTS: Credit Card Style
          return AccountCard(index: index);
        } else if (sectionIndex == 1) {
          // TRANSACTIONS: Minimal List Tile Style
          return TransactionTile(index: index);
        } else if (sectionIndex == 2) {
          // INSIGHTS: Grid/Box Style with glowing edges
          return InsightCard(index: index);
        } else {
          // INVESTMENTS: Futuristic Stock/Crypto Tickers
          return InvestmentTicker(index: index);
        }
      },
    );
  }
}

class _TabBarHeader extends SliverPersistentHeaderDelegate {
  const _TabBarHeader(this.tabBar);
  final TabBar tabBar;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return AppBar(
      backgroundColor: const Color(0xFF050510).withOpacity(0.95), // Glassy dark
      elevation: 0,
      shadowColor: Colors.black,
      surfaceTintColor: Colors.transparent,
      bottom: tabBar,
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
