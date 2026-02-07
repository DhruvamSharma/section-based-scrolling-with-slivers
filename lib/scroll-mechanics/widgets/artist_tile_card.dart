import 'package:flutter/material.dart';
import 'package:tabbed_list_scroll/scroll-mechanics/data/artist_object.dart';

class ArtistTileCard extends StatelessWidget {
  const ArtistTileCard({super.key, required this.artistObject});
  final ArtistObject artistObject;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E), // Dark background for card
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: Image/Avatar Placeholder
          SizedBox(
            width: 100,
            height: 100,
            child: Image.network(
              artistObject.image,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 8),
          // Right: Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  artistObject.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // White text
                  ),
                ),
                const SizedBox(height: 4),
                
                // Metadata (Likes/Plays)
                Row(
                  children: [
                    Text(
                      'Now streaming: ${artistObject.followers}+',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withOpacity(0.4),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );  
  }
}