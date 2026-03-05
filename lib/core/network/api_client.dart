import 'package:dio/dio.dart';
import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio, {required CacheStore cacheStore}) {
    // 1. Define Caching Options
    final cacheOptions = CacheOptions(
      store: cacheStore,
      policy: CachePolicy.refreshForceCache, // Tries network, falls back to cache
      hitCacheOnErrorExcept: [401, 403], // Use cache if network fails (Offline mode)
      maxStale: const Duration(days: 7), // Data stays in cache for 7 days
      priority: CachePriority.normal,
      keyBuilder: CacheOptions.defaultCacheKeyBuilder,
      allowPostMethod: false,
    );

    // 2. Configure Dio Base Options
    _dio.options = BaseOptions(
      baseUrl: 'https://restcountries.com/v3.1/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    );

    // 3. Add the Cache Interceptor
    _dio.interceptors.add(DioCacheInterceptor(options: cacheOptions));
    
    // Optional: Add a logger to see cache hits in debug console
    _dio.interceptors.add(LogInterceptor(responseBody: false));
  }

  /// General GET method used by all repositories
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      return await _dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return "Connection timed out. Check your Kigali internet.";
      case DioExceptionType.receiveTimeout:
        return "Server is taking too long to respond.";
      case DioExceptionType.badResponse:
        return "Server error: ${error.response?.statusCode}";
      case DioExceptionType.connectionError:
        return "No internet connection. Showing cached data if available.";
      default:
        return "Something went wrong. Please try again.";
    }
  }
}