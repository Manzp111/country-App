import 'package:flutter/material.dart';

class CountryImage extends StatelessWidget {
  final String flag;
  final String cca2; // Bonus: unique ID for Hero animation tag

  const CountryImage({
    super.key,
    required this.flag,
    required this.cca2, // Bonus: unique identifier passed from list
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 320,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      // Bonus Challenge: Implement Hero Animation
      // Ensure the tag matches exactly with the tag in your CountryListView
      child: Hero(
        tag: 'flag-$cca2', // Unique identifier used as the Hero tag
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            flag,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.error, color: Colors.red);
            },
            // Requirement: Implement clear loading states
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}