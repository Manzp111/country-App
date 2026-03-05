import 'package:flutter/material.dart';

class ContentHeader extends StatelessWidget {
  const ContentHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      height: 47,
      padding: const EdgeInsets.only(
        top: 16,
        right: 16,
        bottom: 8,
        left: 16,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// COUNTRY TITLE (Width: 349, Height: 23)
          SizedBox(
            width: 349,
            height: 23,
            child: Text(
              'Countries', // Based on your previous context
              textAlign: TextAlign.center, // As per your Figma spec
              style: const TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontWeight: FontWeight.w700, // Bold
                fontSize: 18,
                height: 23 / 18, // line-height: 23px
                letterSpacing: 0,
                color: Color(0xFF121417), // Using the background hex as text color
              ),
            ),
          ),
          
          /// Space for "space-between" logic 
          /// (Matches Figma's 390 width minus padding and 349 text width)
          const SizedBox.shrink(),
        ],
      ),
    );
  }
}