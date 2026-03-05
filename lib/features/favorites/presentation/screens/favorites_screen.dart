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
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SizedBox(
          width: 390,
          height: 844,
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
                        return const Center(
                          child: Text("No favorites yet! Go explore countries."),
                        );
                      }
                      // Reusing your existing list view for consistency
                      return CountryListView(
                        countries: state.favoriteCountries,
                        isLoadingMore: false,
                        onLoadMore: () {},
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}