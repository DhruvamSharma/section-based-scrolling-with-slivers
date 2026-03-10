import 'package:flutter/material.dart';

/// Decorative bottom content: artwork images and "Music is Life" text.
///
/// Extracted to avoid duplicating
/// the same [SliverToBoxAdapter] + [Image.network]
/// blocks across the screen. Used in all milestone screens
/// for consistent layout.
class BottomArtworkSliver extends StatelessWidget {
  const BottomArtworkSliver({super.key});

  static const String _artworkUrl =
      'https://static.vecteezy.com/system/resources/thumbnails/026/987/083/small/continuous-one-line-drawing-abstract-music-note-background-notes-illustration-outline-sketch-of-sound-scribble-hand-drawn-doodle-sketch-minimalism-style-single-line-draw-design-graphic-png.png';

  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: SizedBox(
            height: 500,
            child: Image.network(
              _artworkUrl,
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
            height: 500,
            child: Image.network(
              _artworkUrl,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
