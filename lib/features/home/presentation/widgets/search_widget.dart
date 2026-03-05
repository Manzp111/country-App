import 'package:flutter/material.dart';
import '../../../../core/utils/debounce.dart';

class CountrySearchWidget extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  
  final Debouncer _debouncer = Debouncer(milliseconds: 500);

  CountrySearchWidget({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: Colors.white,
      child: SizedBox(
        width: 358,
        height: 48,
        child: Row(
          children: [
            /// 1. SEARCH ICON CONTAINER (Width: 40)
            Container(
              width: 40,
              height: 48,
              padding: const EdgeInsets.only(left: 16),
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.search,
                  size: 24,
                  color: Color(0xFF6B7582),
                ),
              ),
            ),

            /// 2. INPUT CONTAINER (Width: 318)
            Container(
              width: 318,
              height: 48,
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F5),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: TextField(
                controller: controller,
                onChanged: (value) {
                  _debouncer.run(() => onChanged(value));
                },
                style: const TextStyle(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: 16,
                  color: Color(0xFF121417),
                ),
                decoration: InputDecoration(
                  hintText: 'Search countries',
                  hintStyle: const TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                    color: Color(0xFF6B7582),
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                  
                  /// THE CLEAR ICON (24x24 as per Figma)
                  suffixIcon: controller.text.isNotEmpty 
                    ? IconButton(
                        icon: const Icon(
                          Icons.cancel_outlined, // The cross icon
                          size: 24,
                          color: Color(0xFF6B7582),
                        ),
                        onPressed: () {
                          controller.clear();
                          onChanged(""); // Reset the search results in Cubit
                        },
                      )
                    : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}