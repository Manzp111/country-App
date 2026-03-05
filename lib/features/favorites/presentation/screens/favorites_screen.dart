import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/favorites_cubit.dart';
import '../widget/favorites_header.dart';
import '../../../home/presentation/widgets/countries_list_widget.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // FIXED: Using Theme colors for Dark Mode support
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const FavoritesHeader(),
            Expanded(
              child: BlocBuilder<FavoritesCubit, FavoritesState>(
                builder: (context, state) {
                  if (state is FavoritesLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  if (state is FavoritesLoaded) {
                    if (state.favoriteCountries.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.favorite_border, size: 64, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            const Text(
                              "No favorites yet!",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const Text("Go explore countries and tap the heart!"),
                          ],
                        ),
                      );
                    }

                    // FIXED: We pass 'isLoadingMore: false' and a null-op for 'onLoadMore'
                    // Ensure your CountryListView internally checks 'isLoadingMore' 
                    // before showing that bottom button/spinner.
                    return CountryListView(
                      countries: state.favoriteCountries,
                      isLoadingMore: false, // This should hide the "More" button
                      onLoadMore: () {},    // Do nothing on favorites
                    );
                  }
                  
                  if (state is FavoritesError) {
                    return Center(child: Text(state.message));
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}