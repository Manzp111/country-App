import 'package:flutter/material.dart';

class CountryHeader extends StatelessWidget {
  const CountryHeader({super.key});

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
            child: const Text(
              'Countries', 
              textAlign: TextAlign.center, 
              style: TextStyle(
                fontFamily: 'Plus Jakarta Sans',
                fontWeight: FontWeight.w700, 
                fontSize: 18,
                height: 23 / 18, 
                letterSpacing: 0,
                color: Color(0xFF121417), 
              ),
            ),
          ),
          
          const SizedBox.shrink(),
        ],
      ),
    );
  }
}