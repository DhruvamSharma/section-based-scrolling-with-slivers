import 'package:flutter/material.dart';

/// Shared constants and enums for the scroll mechanics feature.
/// Used by all milestone screens and widgets.
/// Used across milestone screens and widgets.

const double kTabBarHeight = kTextTabBarHeight * 1;
const double kExpandedToolbarHeight = 230;
const double kCollapsedFixedHeight = kTextTabBarHeight * 2 + kToolbarHeight;

/// Section identifiers for the tabbed list.
/// Each section has a label displayed in the tab bar and section header.
enum Sections {
  forYou(label: 'For You'),
  featured(label: 'Featured'),
  scenes(label: 'Scenes'),
  voices(label: 'Voices');

  const Sections({required this.label});
  final String label;
}
