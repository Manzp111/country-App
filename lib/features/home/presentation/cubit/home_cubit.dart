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

  /// Initial Fetch
  Future<void> fetchCountries() async {
    emit(HomeLoading());
    try {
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

  ///  Search 
  void searchCountries(String query) {
    _currentQuery = query.toLowerCase();
    
    if (state is HomeLoaded) {
      emit((state as HomeLoaded).copyWith(isSearching: true));
    }

    final filtered = _allCountries.where((c) {
      return c.name.toLowerCase().contains(_currentQuery);
    }).toList();

    //  show relevant results first
    final displayed = filtered.take(50).toList();

    emit(HomeLoaded(
      countries: displayed,
      favorites: _favorites,
      isSearching: false,
    ));
  }

  ///  Load More Logic 
  void loadMore() async {
    if (state is! HomeLoaded) return;
    
    final currentState = state as HomeLoaded;
    
    emit(currentState.copyWith(isLoadingMore: true));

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

  ///  Favorite Logic 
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