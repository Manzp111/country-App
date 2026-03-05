import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../home/data/models/country_summary.dart';

class FavoritesRepository {
  final SharedPreferences _prefs;
  static const String _storageKey = 'favorite_countries_list';

  FavoritesRepository(this._prefs);

  /// Saves the entire list of favorite countries to local storage
  /// Requirement: Local Storage Persistence (User Story 4)
  Future<void> saveFavorites(List<CountrySummary> favorites) async {
    try {
      // Convert the list of objects into a list of JSON strings
      final List<String> encodedList = favorites.map((country) {
        return jsonEncode(country.toJson());
      }).toList();

      await _prefs.setStringList(_storageKey, encodedList);
    } catch (e) {
      // Clean Architecture: Repositories handle data exceptions
      throw Exception("Failed to persist favorites locally: $e");
    }
  }

  /// Loads favorites from local storage
  /// Returns an empty list if no favorites exist or if an error occurs
  List<CountrySummary> loadFavorites() {
    try {
      final List<String>? encodedList = _prefs.getStringList(_storageKey);

      if (encodedList == null || encodedList.isEmpty) {
        return [];
      }

      // Decode strings back into CountrySummary objects
      return encodedList.map((item) {
        return CountrySummary.fromJson(jsonDecode(item));
      }).toList();
    } catch (e) {
      // If data is corrupted, return empty list to prevent app crash
      return []; 
    }
  }

  /// Helper to check if a specific country is already in the favorites list
  bool isFavorite(String cca2) {
    final favorites = loadFavorites();
    return favorites.any((element) => element.cca2 == cca2);
  }
}