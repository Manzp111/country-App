import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/country_summary.dart';
import '../../data/repository/home_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepository repository;

  List<CountrySummary> _allCountries = [];
  List<CountrySummary> _favorites = [];
  int _currentLimit = 50;
  String _currentQuery = "";

  HomeCubit(this.repository) : super(HomeInitial());

  /// 1. Initial Fetch (Fills the first 50 of the 923px content area)
  Future<void> fetchCountries() async {
    emit(HomeLoading());
    try {
      // In your repository, ensure your JWT is added to the header
      _allCountries = await repository.fetchCountries();
      
      final displayed = _allCountries.take(_currentLimit).toList();
      
      emit(HomeLoaded(
        countries: displayed,
        favorites: _favorites,
      ));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  /// 2. Search Logic (Connected to your 76px Search Widget)
  void searchCountries(String query) {
    _currentQuery = query.toLowerCase();
    
    // If we are already in Loaded state, show searching status
    if (state is HomeLoaded) {
      emit((state as HomeLoaded).copyWith(isSearching: true));
    }

    final filtered = _allCountries.where((c) {
      return c.name.toLowerCase().contains(_currentQuery);
    }).toList();

    // Reset limit on search to show relevant results first
    final displayed = filtered.take(50).toList();

    emit(HomeLoaded(
      countries: displayed,
      favorites: _favorites,
      isSearching: false,
    ));
  }

  /// 3. Load More Logic (Triggered at the end of the 80px row list)
  void loadMore() async {
    if (state is! HomeLoaded) return;
    
    final currentState = state as HomeLoaded;
    
    // Show loading indicator at the bottom of the list
    emit(currentState.copyWith(isLoadingMore: true));

    // Simulate a small delay for smoother UX if needed, or just increment
    await Future.delayed(const Duration(milliseconds: 300));
    
    _currentLimit += 50;

    // Re-apply current search filter if one exists
    final sourceList = _currentQuery.isEmpty 
        ? _allCountries 
        : _allCountries.where((c) => c.name.toLowerCase().contains(_currentQuery)).toList();

    final displayed = sourceList.take(_currentLimit).toList();

    emit(HomeLoaded(
      countries: displayed,
      favorites: _favorites,
      isLoadingMore: false,
    ));
  }

  /// 4. Favorite Logic (Connected to the Right-side Icon in the 80px row)
  void toggleFavorite(CountrySummary country) {
    if (state is! HomeLoaded) return;

    if (_favorites.any((element) => element.cca2 == country.cca2)) {
      _favorites.removeWhere((element) => element.cca2 == country.cca2);
    } else {
      _favorites.add(country);
    }

    emit((state as HomeLoaded).copyWith(favorites: List.from(_favorites)));
  }
}