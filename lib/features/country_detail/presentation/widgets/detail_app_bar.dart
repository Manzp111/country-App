import 'package:flutter/material.dart';

class DetailAppBar extends StatelessWidget {
  final String countryName;

  const DetailAppBar({super.key, required this.countryName});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [

          /// BACK BUTTON
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(
              Icons.arrow_back,
              size: 24,
              color: Color(0xFF121417),
            ),
          ),

          const SizedBox(width: 12),

          /// COUNTRY NAME
          Expanded(
            child: Text(
              countryName,
              style: const TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontWeight: FontWeight.w700,
                fontSize: 18,
                height: 26 / 18,
                color: Color(0xFF121417),
              ),
            ),
          ),
        ],
      ),
    );
  }
}