import 'package:dio/dio.dart';
import '../models/country_detail_model.dart';

class CountryDetailRepository {
  final Dio _dio = Dio();
  final String _baseUrl = "https://restcountries.com/v3.1";

  /// Requirement: Step 2 - Get Detailed Country Data
  /// Endpoint: https://restcountries.com/v3.1/alpha/{code}
  Future<CountryDetail> getCountryByCode(String code) async {
    try {
      final response = await _dio.get(
        "$_baseUrl/alpha/$code",
        queryParameters: {
          // Requirement: fetch only the specific fields needed for the detail screen
          'fields': 'name,flags,population,capital,region,subregion,area,timezones',
        },
      );

      // The REST Countries API returns a List for the alpha endpoint
      if (response.data is List && (response.data as List).isNotEmpty) {
        return CountryDetail.fromJson(response.data[0]);
      } else if (response.data is Map<String, dynamic>) {
        return CountryDetail.fromJson(response.data);
      } else {
        throw Exception("Country not found");
      }
    } on DioException catch (e) {
      // User Story 3: Handle API failures
      throw Exception("Failed to fetch country details: ${e.message}");
    } catch (e) {
      throw Exception("An unexpected error occurred");
    }
  }
}