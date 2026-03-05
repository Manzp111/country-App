import 'package:flutter/material.dart';
import '../../../../core/utils/debounce.dart';

class CountrySearchWidget extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const CountrySearchWidget({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  @override
  State<CountrySearchWidget> createState() => _CountrySearchWidgetState();
}

class _CountrySearchWidgetState extends State<CountrySearchWidget> {
  // We define the debouncer here so it survives widget rebuilds
  final Debouncer _debouncer = Debouncer(milliseconds: 500);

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
            /// 1. SEARCH ICON CONTAINER
            Container(
              width: 40,
              height: 48,
              padding: const EdgeInsets.only(left: 12),
              decoration: const BoxDecoration(
                color: Color(0xFFF2F2F5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
              child: const Icon(
                Icons.search,
                size: 20,
                color: Color(0xFF6B7582),
              ),
            ),

            /// 2. INPUT CONTAINER
            Expanded(
              child: Container(
                height: 48,
                decoration: const BoxDecoration(
                  color: Color(0xFFF2F2F5),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: TextField(
                  controller: widget.controller,
                  onChanged: (value) {
                    // Logic: Wait 500ms before triggering the API call
                    _debouncer.run(() => widget.onChanged(value));
                    // Rebuild to show/hide the clear icon immediately
                    setState(() {});
                  },
                  style: const TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontSize: 16,
                    color: Color(0xFF121417),
                  ),
                  decoration: InputDecoration(
                    // Requirement: Hint must be exactly "Search for a country"
                    hintText: 'Search for a country',
                    hintStyle: const TextStyle(
                      fontFamily: 'Plus Jakarta Sans',
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Color(0xFF6B7582),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
                    
                    /// THE CLEAR ICON
                    suffixIcon: widget.controller.text.isNotEmpty 
                      ? IconButton(
                          icon: const Icon(
                            Icons.cancel_outlined,
                            size: 20,
                            color: Color(0xFF6B7582),
                          ),
                          onPressed: () {
                            widget.controller.clear();
                            widget.onChanged(""); 
                            setState(() {});
                          },
                        )
                      : null,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}