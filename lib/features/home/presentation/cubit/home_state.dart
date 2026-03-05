part of 'home_cubit.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

// Initial full-screen loading
class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<CountrySummary> countries;
  final List<CountrySummary> favorites;
  final bool isLoadingMore; // For the "Load More" button state
  final bool isSearching;   // To show a spinner in the search bar if needed
  final String? errorMessage;

  const HomeLoaded({
    required this.countries,
    required this.favorites,
    this.isLoadingMore = false,
    this.isSearching = false,
    this.errorMessage,
  });

  // Helper method to update state without losing existing data
  HomeLoaded copyWith({
    List<CountrySummary>? countries,
    List<CountrySummary>? favorites,
    bool? isLoadingMore,
    bool? isSearching,
    String? errorMessage,
  }) {
    return HomeLoaded(
      countries: countries ?? this.countries,
      favorites: favorites ?? this.favorites,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isSearching: isSearching ?? this.isSearching,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [countries, favorites, isLoadingMore, isSearching, errorMessage];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}