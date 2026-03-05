import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Core & DI
import 'core/di/injection.dart'; 
import 'core/theme/app_theme.dart';
import 'core/widgets/main_navigation_shell.dart'; 

// Cubits
import 'features/home/presentation/cubit/home_cubit.dart';
import 'features/favorites/presentation/cubit/favorites_cubit.dart';

void main() async {
  // initialized  async setup
  WidgetsFlutterBinding.ensureInitialized();

  //  Run the GetIt initialization 
  await init(); 
  
  runApp(const CountriesApp());
}

class CountriesApp extends StatelessWidget {
  const CountriesApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeCubit>(
          // Use sl to get the instance registered in injection.dart
          create: (context) => sl<HomeCubit>()..fetchCountries(),
        ),
        BlocProvider<FavoritesCubit>(
          // Use sl to get the instance registered in injection.dart
          create: (context) => sl<FavoritesCubit>()..loadFavorites(),
        ),
      ],
      child: MaterialApp(
        title: 'Countries App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system, // Dark Mode for device
        home: const MainNavigationShell(), 
      ),
    );
  }
}