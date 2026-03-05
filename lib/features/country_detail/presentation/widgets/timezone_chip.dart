import 'package:flutter/material.dart';

class TimezoneChip extends StatelessWidget {
  final String timezone;

  const TimezoneChip({super.key, required this.timezone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFDBE0E5),
        ),
      ),

      child: Text(
        timezone,
        style: const TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 14,
          color: Color(0xFF61758A),
        ),
      ),
    );
  }
}