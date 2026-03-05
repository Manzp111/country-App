import '../models/country_summary.dart';
import '../../../../core/network/api_client.dart';

class HomeRepository {
  final ApiClient _apiClient;

  HomeRepository(this._apiClient);

  /// Step 1: Fetch Minimal Data for Lists
  Future<List<CountrySummary>> fetchCountries() async {
    final response = await _apiClient.get(
      'all', 
      queryParameters: {
        'fields': 'name,flags,population,cca2',
      },
    );

    final List data = response.data;
    return data.map((json) => CountrySummary.fromJson(json)).toList();
  }
}