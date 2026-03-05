import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/search_widget.dart'; 
import '../widgets/country_widget.dart'; 
import '../widgets/countries_list_widget.dart'; 
import '../widgets/home_shimmer.dart'; 
import '../cubit/home_cubit.dart';
import '../widgets/search_empty_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            return Column(
              children: [
                //  HEADER 
                const CountryHeader(),

                //  SEARCH BAR 
                CountrySearchWidget(
                  controller: _searchController,
                  onChanged: (value) {
                    context.read<HomeCubit>().searchCountries(value);
                  },
                ),

                // CONTENT AREA
                Expanded(
                  child: _buildBody(state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(HomeState state) {
    // LOADING STATE
    if (state is HomeLoading) {
      return const HomeShimmer();
    }

    // ERROR STATE
    if (state is HomeError) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, color: Colors.red, size: 48),
              const SizedBox(height: 16),
              Text(
                state.message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Color(0xFF61758A)),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => context.read<HomeCubit>().fetchCountries(),
                icon: const Icon(Icons.refresh),
                label: const Text("Retry"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF121417),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // LOAD STATE
    if (state is HomeLoaded) {
      // if (state.countries.isEmpty) {
      //   return const Center(child: Text("No countries found."));
      // }
    if (state.countries.isEmpty) {
    return const SearchEmptyState();
  }

      return CountryListView(
        countries: state.countries,
        isLoadingMore: state.isLoadingMore,
        onLoadMore: () {
          context.read<HomeCubit>().loadMore();
        },
      );
    }

    return const SizedBox.shrink();
  }
}