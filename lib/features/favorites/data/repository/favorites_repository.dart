import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../home/data/models/country_summary.dart';

class FavoritesRepository {
  static const String _storageKey = 'favorite_countries_list';

  /// Saves the entire list of favorite countries to local storage
  Future<void> saveFavorites(List<CountrySummary> favorites) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      
      // Convert the list of objects into a list of Map strings
      final List<String> encodedList = favorites.map((country) {
        return jsonEncode(country.toJson());
      }).toList();

      await prefs.setStringList(_storageKey, encodedList);
    } catch (e) {
      throw Exception("Failed to persist favorites locally.");
    }
  }

  /// Loads favorites from local storage
  Future<List<CountrySummary>> loadFavorites() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final List<String>? encodedList = prefs.getStringList(_storageKey);

      if (encodedList == null || encodedList.isEmpty) {
        return [];
      }

      // Decode strings back into CountrySummary objects
      return encodedList.map((item) {
        return CountrySummary.fromJson(jsonDecode(item));
      }).toList();
    } catch (e) {
      return []; // Return empty list if there's a corruption error
    }
  }

  /// Helper to check if a specific country is favorited
  /// Useful for the toggle logic in your View
  Future<bool> isFavorite(String cca2) async {
    final favorites = await loadFavorites();
    return favorites.any((element) => element.cca2 == cca2);
  }
}