import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/repository/favorites_repository.dart';
import '../../../home/data/models/country_summary.dart';

// 1. STATES
abstract class FavoritesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesLoaded extends FavoritesState {
  final List<CountrySummary> favoriteCountries;

  FavoritesLoaded(this.favoriteCountries);

  @override
  List<Object?> get props => [favoriteCountries];
}

class FavoritesError extends FavoritesState {
  final String message;
  FavoritesError(this.message);

  @override
  List<Object?> get props => [message];
}

// 2. CUBIT
class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository _repository;

  FavoritesCubit(this._repository) : super(FavoritesInitial());

  /// Renamed from initFavorites to loadFavorites to match main.dart
  /// This loads data from SharedPreferences via the Repository
  void loadFavorites() {
    emit(FavoritesLoading());
    try {
      final savedList = _repository.loadFavorites();
      emit(FavoritesLoaded(savedList));
    } catch (e) {
      emit(FavoritesError("Failed to load your favorites."));
    }
  }

  /// Toggle Favorite Logic
  Future<void> toggleFavorite(CountrySummary country) async {
    List<CountrySummary> currentFavorites = [];

    // If already loaded, grab the list. If not (Initial/Error), start fresh.
    if (state is FavoritesLoaded) {
      currentFavorites = (state as FavoritesLoaded).favoriteCountries;
    }

    // Create new list to trigger Bloc state update (Immutability)
    final updatedFavorites = List<CountrySummary>.from(currentFavorites);
    
    final index = updatedFavorites.indexWhere((c) => c.cca2 == country.cca2);

    if (index >= 0) {
      updatedFavorites.removeAt(index); // Remove if exists
    } else {
      updatedFavorites.add(country); // Add if new
    }

    // Step 1: Optimistic UI Update (Update screen instantly)
    emit(FavoritesLoaded(updatedFavorites));

    // Step 2: Persistence
    try {
      await _repository.saveFavorites(updatedFavorites);
    } catch (e) {
      // Revert if saving fails (Optional)
      emit(FavoritesError("Could not save to local storage."));
    }
  }
}