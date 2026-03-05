import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/country_summary.dart';
import '../../../country_detail/presentation/screens/country_detail_screen.dart';
import '../../../country_detail/data/models/country_detail_model.dart';
import '../../../favorites/presentation/cubit/favorites_cubit.dart';

class CountryListView extends StatelessWidget {
  final List<CountrySummary> countries;
  final bool isLoadingMore;
  final VoidCallback onLoadMore;

  const CountryListView({
    super.key,
    required this.countries,
    required this.isLoadingMore,
    required this.onLoadMore,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: countries.length + 1,
      itemBuilder: (context, index) {
        if (index == countries.length) {
          return _buildLoadMoreButton();
        }

        final country = countries[index];

        return InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CountryDetailScreen(
                  country: CountryDetail.fromSummary(country),
                  cca2: country.cca2,
                ),
              ),
            );
          },
          child: Container(
            width: 390,
            padding: const EdgeInsets.only(top: 12, right: 16, bottom: 12, left: 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(bottom: BorderSide(color: Color(0xFFF0F2F5), width: 1)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 232,
                  child: Row(
                    children: [
                      Hero(
                        tag: 'flag-${country.cca2}',
                        child: Container(
                          width: 100,
                          height: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              image: NetworkImage(country.flagUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              country.name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontFamily: 'Plus Jakarta Sans',
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Color(0xFF121417),
                              ),
                            ),
                            Text(
                              'Population: ${(country.population / 1000000).toStringAsFixed(1)}M',
                              style: const TextStyle(
                                fontFamily: 'Plus Jakarta Sans',
                                fontSize: 13,
                                color: Color(0xFF61758A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                
                // FIXED HEART BUTTON
                BlocBuilder<FavoritesCubit, FavoritesState>(
                  builder: (context, state) {
                    bool isFavorite = false;
                    if (state is FavoritesLoaded) {
                      isFavorite = state.favoriteCountries.any((c) => c.cca2 == country.cca2);
                    }

                    return IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        size: 24,
                        color: isFavorite ? Colors.red : const Color(0xFF6B7582),
                      ),
                      onPressed: () {
                        context.read<FavoritesCubit>().toggleFavorite(country);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadMoreButton() {
    if (countries.length < 10) return const SizedBox.shrink(); // Adjust threshold as needed

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Center(
        child: isLoadingMore
            ? const CircularProgressIndicator()
            : TextButton(
                onPressed: onLoadMore,
                child: const Text(
                  "Load More",
                  style: TextStyle(
                    fontFamily: 'Plus Jakarta Sans',
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF121417),
                  ),
                ),
              ),
      ),
    );
  }
}