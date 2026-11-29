import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class City {
  const City({
    required this.name,
    required this.latitude,
    required this.longitude,
    this.country,
    this.admin1,
  });

  final String name;
  final double latitude;
  final double longitude;
  final String? country;
  final String? admin1;

  factory City.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    final latitude = json['latitude'];
    final longitude = json['longitude'];

    if (name is! String || latitude is! num || longitude is! num) {
      throw const FormatException('Invalid city result from geocoding API.');
    }

    return City(
      name: name,
      latitude: latitude.toDouble(),
      longitude: longitude.toDouble(),
      country: json['country'] as String?,
      admin1: json['admin1'] as String?,
    );
  }

  @override
  String toString() {
    final details = [admin1, country].whereType<String>().toSet().join(', ');
    return details.isEmpty ? name : '$name, $details';
  }
}

class CountryService {
  Future<List<City>> searchCities(String query) async {
    final apiBaseUrl = dotenv.env['COUNTRY_API_URL'];
    if (apiBaseUrl == null || apiBaseUrl.isEmpty) {
      throw Exception('COUNTRY_API_URL is missing.');
    }

    final baseUri = Uri.parse(apiBaseUrl);
    final basePath = baseUri.path.replaceAll(RegExp(r'/+$'), '');
    final searchPath =
        basePath.endsWith('/search') ? basePath : '$basePath/search';
    final searchUri = baseUri.replace(
      path: searchPath,
      queryParameters: {
        'name': query,
        'count': '10',
        'language': 'en',
        'format': 'json',
      },
    );

    final response = await http.get(searchUri);
    if (response.statusCode != 200) {
      throw Exception(
        'Unable to search cities (${response.statusCode}).',
      );
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid geocoding API response.');
    }

    final results = decoded['results'];
    if (results == null) {
      return const [];
    }
    if (results is! List) {
      throw const FormatException(
        'Invalid geocoding API response: results must be a list.',
      );
    }

    return results
        .whereType<Map<String, dynamic>>()
        .map(City.fromJson)
        .toList();
  }
}
