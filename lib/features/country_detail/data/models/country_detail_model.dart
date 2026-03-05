import '../../../home/data/models/country_summary.dart';

class CountryDetail {
  final String name;
  final String officialName;
  final String flag;
  final String capital;
  final String region;
  final String subregion;
  final double area;
  final int population;
  final List<String> timezones;

  CountryDetail({
    required this.name,
    required this.officialName,
    required this.flag,
    required this.capital,
    required this.region,
    required this.subregion,
    required this.area,
    required this.population,
    required this.timezones,
  });

  /// ADD THIS: Factory to convert Summary to Detail for immediate navigation
  factory CountryDetail.fromSummary(CountrySummary summary) {
    return CountryDetail(
      name: summary.name,
      officialName: "", // Will be updated by full API call
      flag: summary.flagUrl,
      capital: "Loading...", 
      region: "Loading...",
      subregion: "Loading...",
      area: 0.0,
      population: summary.population,
      timezones: [],
    );
  }

  factory CountryDetail.fromJson(Map<String, dynamic> json) {
    return CountryDetail(
      name: json["name"]["common"] ?? "",
      officialName: json["name"]["official"] ?? "",
      flag: json["flags"]["png"] ?? "",
      // User Story 3: display the first element of capital array
      capital: (json["capital"] != null && json["capital"].isNotEmpty)
          ? json["capital"][0]
          : "Unknown",
      region: json["region"] ?? "",
      subregion: json["subregion"] ?? "",
      area: (json["area"] ?? 0).toDouble(),
      population: json["population"] ?? 0,
      timezones: List<String>.from(json['timezones'] ?? []),
    );
  }

  String populationInMillions() {
    double million = population / 1000000;
    return "${million.toStringAsFixed(1)} M"; // Matches "47.1M" requirement
  }
}