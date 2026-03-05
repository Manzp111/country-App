import '../models/country_detail_model.dart';
import '../../../../core/network/api_client.dart';

class CountryDetailRepository {
  final ApiClient _apiClient;

  CountryDetailRepository(this._apiClient);

  /// Step 2: Fetch Full Data for Detail Screen
  Future<CountryDetail> getCountryByCode(String code) async {
    final response = await _apiClient.get(
      "alpha/$code",
      queryParameters: {
        'fields': 'name,flags,population,capital,region,subregion,area,timezones',
      },
    );

    // API returns a list or a single object based on the endpoint
    final data = response.data is List ? response.data[0] : response.data;
    return CountryDetail.fromJson(data);
  }
}