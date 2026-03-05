import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/country_detail_model.dart';
import '../../data/repository/country_detail_repository.dart'; // Correct repository
import '../cubit/country_detail_cubit.dart'; // Correct Cubit name
import '../cubit/country_detail_state.dart'; // Correct State import
import '../widgets/detail_app_bar.dart';
import '../widgets/country_image.dart';
import '../widgets/key_statistics_section.dart';
import '../widgets/timezone_section.dart';

class CountryDetailScreen extends StatelessWidget {
  final CountryDetail country;
  final String cca2; 

  const CountryDetailScreen({
    super.key, 
    required this.country, 
    required this.cca2,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      // FIXED: Using CountryDetailCubit and the specific Detail Repository
      create: (context) => CountryDetailCubit(
        context.read<CountryDetailRepository>(),
      )..fetchCountryDetail(cca2),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          // FIXED: Using CountryDetailCubit/State names
          child: BlocBuilder<CountryDetailCubit, CountryDetailState>(
            builder: (context, state) {
              // Use full data if loaded, otherwise use the summary data passed from the list
              final displayCountry = (state is DetailLoaded) ? state.country : country;

              return Column(
                children: [
                  /// APP BAR (Requirement: Back button + Name)
                  DetailAppBar(countryName: displayCountry.name),

                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// COUNTRY IMAGE (Requirement: High-quality flag + Hero)
                          CountryImage(
                            flag: displayCountry.flag,
                            cca2: cca2,
                          ),

                          /// LOADING INDICATOR (User Story 3)
                          if (state is DetailLoading)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 20.0),
                              child: Center(child: CircularProgressIndicator()),
                            ),

                          /// ERROR STATE (User Story 3: Retry option)
                          if (state is DetailError)
                            Center(
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Text(
                                      state.message,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(color: Colors.red),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () => context
                                        .read<CountryDetailCubit>()
                                        .fetchCountryDetail(cca2),
                                    child: const Text("Retry"),
                                  ),
                                ],
                              ),
                            ),

                          /// KEY STATISTICS (Requirement: Area, Pop, Region, Subregion)
                          KeyStatisticsSection(country: displayCountry),

                          /// TIMEZONE (Requirement: US3)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: TimezoneSection(timezones: displayCountry.timezones),
                          ),
                          
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}