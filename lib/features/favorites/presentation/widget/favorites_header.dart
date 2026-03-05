import 'package:flutter/material.dart';

class FavoritesHeader extends StatelessWidget {
  const FavoritesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      height: 72,
      
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        children: [
          // This keeps the text centered relative to the 390 width 
          // while accounting for the icons on the sides
          const SizedBox(width: 24), // Spacer to balance the trailing icon width
          
          Expanded(
            child: SizedBox(
              width: 262, // Your specific text container width
              height: 23,
              child: const Text(
                "Favorites",
                textAlign: TextAlign.center, // Centers the text inside the 262 width
                style: TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  height: 23 / 18, // line-height: 23px
                  color: Color(0xFF121417),
                  letterSpacing: 0,
                ),
              ),
            ),
          ),

          // The "More" icon on the right
          const SizedBox(
            width: 48, // Matches your padding-right: 48px logic
            child: Align(
              alignment: Alignment.centerRight,
              child: Icon(
                Icons.more_horiz, 
                color: Color(0xFF121417),
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}