import 'package:flutter/material.dart';
import 'timezone_chip.dart';

class TimezoneSection extends StatelessWidget {
  final List<String> timezones;

  const TimezoneSection({super.key, required this.timezones});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Padding(
          padding: EdgeInsets.fromLTRB(1, 5, 1,1),
          child: Text(
            "Timezone",
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: Color(0xFF121417),
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(3),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: timezones
                .map((tz) => TimezoneChip(timezone: tz))
                .toList(),
          ),
        ),
      ],
    );
  }
}