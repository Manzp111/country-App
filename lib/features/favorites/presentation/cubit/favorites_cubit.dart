import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../home/data/models/country_summary.dart';
import '../../data/repository/favorites_repository.dart';

abstract class FavoritesState extends Equatable {
  const FavoritesState();
  @override
  List<Object> get props => [];
}

class FavoritesInitial extends FavoritesState {}
class FavoritesLoading extends FavoritesState {}
class FavoritesLoaded extends FavoritesState {
  final List<CountrySummary> favoriteCountries;
  const FavoritesLoaded(this.favoriteCountries);
  @override
  List<Object> get props => [favoriteCountries];
}

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository _repository;
  FavoritesCubit(this._repository) : super(FavoritesInitial());

  Future<void> loadFavorites() async {
    emit(FavoritesLoading());
    final favorites = await _repository.loadFavorites();
    emit(FavoritesLoaded(favorites));
  }

  /// New Toggle Logic
  Future<void> toggleFavorite(CountrySummary country) async {
    // Ensure we have a loaded state to work with
    if (state is! FavoritesLoaded) {
      await loadFavorites();
    }
    
    if (state is FavoritesLoaded) {
      final currentList = List<CountrySummary>.from((state as FavoritesLoaded).favoriteCountries);
      final isExist = currentList.any((c) => c.cca2 == country.cca2);

      if (isExist) {
        currentList.removeWhere((c) => c.cca2 == country.cca2);
      } else {
        currentList.add(country);
      }

      await _repository.saveFavorites(currentList);
      emit(FavoritesLoaded(currentList));
    }
  }

  Future<void> removeFavorite(CountrySummary country) async {
    if (state is FavoritesLoaded) {
      final currentList = (state as FavoritesLoaded).favoriteCountries;
      final updatedList = currentList.where((c) => c.cca2 != country.cca2).toList();
      await _repository.saveFavorites(updatedList);
      emit(FavoritesLoaded(updatedList));
    }
  }
}