import 'package:flutter/material.dart';
import '../../data/models/country_detail_model.dart';
import 'stat_row.dart';

class KeyStatisticsSection extends StatelessWidget {
  final CountryDetail country;

  const KeyStatisticsSection({super.key, required this.country});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// TITLE
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(
            "Key Statistics",
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontWeight: FontWeight.w700,
              fontSize: 18,
              color: Color(0xFF121417),
            ),
          ),
        ),

        /// STATS CONTAINER
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              StatRow(
                label: "Area",
                value: "${country.area} sq km",
              ),

              StatRow(
                label: "Population",
                value: country.populationInMillions(),
              ),

              StatRow(
                label: "Region",
                value: country.region,
              ),

              StatRow(
                label: "Sub Region",
                value: country.subregion,
              ),

            ],
          ),
        ),
      ],
    );
  }
}