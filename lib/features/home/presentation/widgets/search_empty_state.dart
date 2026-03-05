import 'package:flutter/material.dart';

class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // A subtle icon to guide the user
          const Icon(
            Icons.search_off_rounded,
            size: 80,
            color: Color(0xFFD1D5DB),
          ),
          const SizedBox(height: 16),
          const Text(
            "No countries found.", // Exact Acceptance Criteria text
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF121417),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Try adjusting your search to find what\nyou are looking for.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 14,
              color: Color(0xFF6B7582),
            ),
          ),
        ],
      ),
    );
  }
}