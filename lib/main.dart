import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Core
import 'core/network/api_client.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/main_navigation_shell.dart'; 

// Repositories
import 'features/home/data/repository/home_repository.dart';
import 'features/country_detail/data/repository/country_detail_repository.dart';
import 'features/favorites/data/repository/favorites_repository.dart';

// Cubits
import 'features/home/presentation/cubit/home_cubit.dart';
import 'features/favorites/presentation/cubit/favorites_cubit.dart';

void main() {
  // 1. Initialize the ApiClient once
  final apiClient = ApiClient();
  
  runApp(CountriesApp(apiClient: apiClient));
}

class CountriesApp extends StatelessWidget {
  final ApiClient apiClient;

  const CountriesApp({
    super.key, 
    required this.apiClient,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        // 2. Pass the apiClient instance into the Repositories
        RepositoryProvider<HomeRepository>(
          create: (context) => HomeRepository(apiClient),
        ),
        RepositoryProvider<CountryDetailRepository>(
          create: (context) => CountryDetailRepository(apiClient),
        ),
        // Favorites uses SharedPreferences, so it doesn't need the network client
        RepositoryProvider<FavoritesRepository>(
          create: (context) => FavoritesRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<HomeCubit>(
            create: (context) => HomeCubit(
              context.read<HomeRepository>(),
            )..fetchCountries(),
          ),
          BlocProvider<FavoritesCubit>(
            create: (context) => FavoritesCubit(
              context.read<FavoritesRepository>(),
            )..loadFavorites(),
          ),
        ],
        child: MaterialApp(
          title: 'Countries App',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,   // Using your new core theme
          darkTheme: AppTheme.darkTheme, // Using your new core theme
          themeMode: ThemeMode.system,
          home: const MainNavigationShell(), 
        ),
      ),
    );
  }
}