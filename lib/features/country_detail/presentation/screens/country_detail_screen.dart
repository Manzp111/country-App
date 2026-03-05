import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart'; // Import sl
import '../../data/models/country_detail_model.dart';
import '../cubit/country_detail_cubit.dart';
import '../cubit/country_detail_state.dart';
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
      // FIXED: Using Service Locator (sl) to create the Cubit.
      // The Repository is automatically injected by GetIt.
      create: (context) => sl<CountryDetailCubit>()..fetchCountryDetail(cca2),
      child: Scaffold(
        // Supporting Dark Mode via Theme.of
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: BlocBuilder<CountryDetailCubit, CountryDetailState>(
            builder: (context, state) {
              // Use full data if loaded, otherwise fallback to the summary data
              final displayCountry = (state is DetailLoaded) ? state.country : country;

              return Column(
                children: [
                  /// APP BAR (Back button + Name)
                  DetailAppBar(countryName: displayCountry.name),

                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// COUNTRY IMAGE (High-quality flag + Hero animation)
                          CountryImage(
                            flag: displayCountry.flag,
                            cca2: cca2,
                          ),

                          /// LOADING INDICATOR
                          if (state is DetailLoading)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 30.0),
                              child: Center(child: CircularProgressIndicator()),
                            ),

                          /// ERROR STATE with Retry option
                          if (state is DetailError)
                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Center(
                                child: Column(
                                  children: [
                                    Text(
                                      state.message,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(color: Colors.red),
                                    ),
                                    const SizedBox(height: 10),
                                    ElevatedButton.icon(
                                      onPressed: () => context
                                          .read<CountryDetailCubit>()
                                          .fetchCountryDetail(cca2),
                                      icon: const Icon(Icons.refresh),
                                      label: const Text("Retry"),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          /// KEY STATISTICS (Area, Population, Region, Subregion)
                          KeyStatisticsSection(country: displayCountry),

                          /// TIMEZONE (Requirement: User Story 3)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: TimezoneSection(timezones: displayCountry.timezones),
                          ),
                          
                          const SizedBox(height: 32),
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