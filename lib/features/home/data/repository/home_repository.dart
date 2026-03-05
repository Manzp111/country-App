import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/country_summary.dart';
import '../../../country_detail/data/models/country_detail_model.dart';

class HomeRepository {
  final String apiUrl =
      'https://restcountries.com/v3.1/all?fields=name,flags,population,cca2';

  Future<List<CountrySummary>> fetchCountries() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((json) => CountrySummary.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load countries');
    }
  }

  Future<CountryDetail> fetchCountryDetail(String code) async {
    final url = 'https://restcountries.com/v3.1/alpha/$code';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)[0]; // API returns a list
      return CountryDetail.fromJson(data);
    } else {
      throw Exception('Failed to load country details');
    }
  }
}