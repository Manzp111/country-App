import 'dart:io';
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_file_store/dio_cache_interceptor_file_store.dart';
import 'package:path_provider/path_provider.dart';

// Repositories
import '../../features/home/data/repository/home_repository.dart';
import '../../features/country_detail/data/repository/country_detail_repository.dart';
import '../../features/favorites/data/repository/favorites_repository.dart';

// Cubits
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/country_detail/presentation/cubit/country_detail_cubit.dart';
import '../../features/favorites/presentation/cubit/favorites_cubit.dart';

// Network
import '../network/api_client.dart';

final sl = GetIt.instance;

Future<void> init() async {
  
  
  // Local Storage for Favorites
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  
  // Cache Store for Network 
  final Directory tempDir = await getTemporaryDirectory();
  final cacheStore = FileCacheStore(tempDir.path);
  
  sl.registerLazySingleton(() => Dio());
  
  // Register ApiClient with the injected Dio and CacheStore
  sl.registerLazySingleton(() => ApiClient(
    sl<Dio>(), 
    cacheStore: cacheStore,
  ));

  /// REPOSITORIES
  sl.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepository(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepository(sl<ApiClient>()),
  );

  sl.registerLazySingleton<CountryDetailRepository>(
    () => CountryDetailRepository(sl<ApiClient>()),
  );

  ///  CUBITS
  sl.registerFactory(() => HomeCubit(sl<HomeRepository>()));
  sl.registerFactory(() => CountryDetailCubit(sl<CountryDetailRepository>()));
  sl.registerFactory(() => FavoritesCubit(sl<FavoritesRepository>()));
}