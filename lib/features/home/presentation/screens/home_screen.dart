import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/search_widget.dart'; // Verified name
import '../widgets/country_widget.dart'; // The 47px Header
import '../widgets/countries_list_widget.dart'; // The 80px row list
import '../cubit/home_cubit.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Figma: background: #FFFFFF; width: 390; height: 1018;
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        bottom: false, // BottomNav handles its own padding/spacer
        child: Column(
          children: [
            /// 1. MAIN CONTENT AREA (Figma Height: 923)
            Expanded(
              child: Container(
                width: 390,
                color: Colors.white,
                child: IndexedStack(
                  index: _currentIndex,
                  children: [
                    _buildHomeContent(),
                    const Center(child: Text("Favorites View")),
                  ],
                ),
              ),
            ),

            
           
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent() {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        // Full screen loading for initial fetch
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        // Error handling
        if (state is HomeError) {
          return Center(child: Text(state.message));
        }

        // Logic for Loaded State
        if (state is HomeLoaded) {
          return Column(
            children: [
              // HEADER WIDGET (Height: 47)
              const ContentHeader(),

              // SEARCH WIDGET (Height: 76)
              CountrySearchWidget(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {});
                  context.read<HomeCubit>().searchCountries(value);
                },
              ),

              // COUNTRY LIST WIDGET (Scrollable)
              // This expands to fill the remainder of the 923px content area
              Expanded(
                child: CountryListView(
                  countries: state.countries,
                  isLoadingMore: state.isLoadingMore,
                  onLoadMore: () {
                    context.read<HomeCubit>().loadMore();
                  },
                ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}