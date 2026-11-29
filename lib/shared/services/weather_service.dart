import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class CurrentWeather {
  const CurrentWeather({
    required this.temperature,
    required this.windSpeed,
  });

  final double temperature;
  final double windSpeed;
}

class WeatherService {
  Future<CurrentWeather> getCurrentWeather({
    required double latitude,
    required double longitude,
  }) async {
    final apiUrl = dotenv.env['WEATHER_API_URL'];
    if (apiUrl == null || apiUrl.isEmpty) {
      throw Exception('WEATHER_API_URL is missing.');
    }

    final configuredUri = Uri.parse(apiUrl);
    final configuredPath = configuredUri.path.replaceAll(RegExp(r'/+$'), '');
    final forecastPath = configuredPath.endsWith('/forecast')
        ? configuredPath
        : '$configuredPath/forecast';
    final queryParameters = {
      ...configuredUri.queryParameters,
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
    };
    queryParameters.remove('hourly');
    queryParameters.remove('hourly_units');
    queryParameters.remove('daily');
    queryParameters.remove('daily_units');
    queryParameters.putIfAbsent(
      'current',
      () => 'temperature_2m,wind_speed_10m',
    );
    queryParameters.putIfAbsent('timezone', () => 'auto');

    final response = await http.get(
      configuredUri.replace(
        path: forecastPath,
        queryParameters: queryParameters,
      ),
    );
    if (response.statusCode != 200) {
      throw Exception('Unable to load weather (${response.statusCode}).');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic> ||
        decoded['current'] is! Map<String, dynamic>) {
      throw const FormatException('Invalid weather API response.');
    }

    final current = decoded['current'] as Map<String, dynamic>;
    final temperature = current['temperature_2m'];
    final windSpeed = current['wind_speed_10m'];
    if (temperature is! num || windSpeed is! num) {
      throw const FormatException(
        'Weather response is missing current temperature or wind speed.',
      );
    }

    return CurrentWeather(
      temperature: temperature.toDouble(),
      windSpeed: windSpeed.toDouble(),
    );
  }
}
