import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Repositories
import 'features/home/data/repository/home_repository.dart';
import 'features/country_detail/data/repository/country_detail_repository.dart';
import 'features/favorites/data/repository/favorites_repository.dart';

// Cubits
import 'features/home/presentation/cubit/home_cubit.dart';
import 'features/favorites/presentation/cubit/favorites_cubit.dart';

// import shell to help us to navigate into favarite and home
import 'core/widgets/main_navigation_shell.dart'; 

void main() {
  runApp(const CountriesApp());
}

class CountriesApp extends StatelessWidget {
  const CountriesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<HomeRepository>(
          create: (context) => HomeRepository(),
        ),
        RepositoryProvider<CountryDetailRepository>(
          create: (context) => CountryDetailRepository(),
        ),
        RepositoryProvider<FavoritesRepository>(
          create: (context) => FavoritesRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          // Home Cubit: Loads the initial list of countries
          BlocProvider<HomeCubit>(
            create: (context) => HomeCubit(
              context.read<HomeRepository>(),
            )..fetchCountries(),
          ),
          // here i tried to Keep track of liked countries globally
          BlocProvider<FavoritesCubit>(
            create: (context) => FavoritesCubit(
              context.read<FavoritesRepository>(),
            )..loadFavorites(),
          ),
        ],
        child: MaterialApp(
          title: 'Countries App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: ThemeMode.system,
          
          home: const MainNavigationShell(), 
        ),
      ),
    );
  }
}