import 'package:flutter/material.dart';
import 'package:my_app/shared/services/country_service.dart';
import 'package:my_app/shared/services/weather_service.dart';

class Weather extends StatefulWidget {
  const Weather({super.key});

  @override
  State<Weather> createState() => _WeatherState();
}

class _WeatherState extends State<Weather> {
  final CountryService _countryService = CountryService();
  final WeatherService _weatherService = WeatherService();

  City? _selectedCity;
  CurrentWeather? _currentWeather;
  bool _isLoadingWeather = false;
  String? _errorMessage;
  int _weatherRequestId = 0;

  Future<void> _getWeather() async {
    final city = _selectedCity;
    if (city == null) {
      setState(() {
        _errorMessage = 'Select a city from the suggestions first.';
        _currentWeather = null;
      });
      return;
    }

    final requestId = ++_weatherRequestId;
    setState(() {
      _isLoadingWeather = true;
      _errorMessage = null;
      _currentWeather = null;
    });

    try {
      final weather = await _weatherService.getCurrentWeather(
        latitude: city.latitude,
        longitude: city.longitude,
      );
      if (mounted) {
        setState(() {
          if (requestId == _weatherRequestId &&
              identical(_selectedCity, city)) {
            _currentWeather = weather;
            _isLoadingWeather = false;
          }
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() {
          if (requestId == _weatherRequestId) {
            if (identical(_selectedCity, city)) {
              _errorMessage = error.toString();
            }
            _isLoadingWeather = false;
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Autocomplete<City>(
              displayStringForOption: (city) => city.toString(),
              optionsBuilder: (textEditingValue) async {
                final query = textEditingValue.text.trim();
                if (query.length < 2) {
                  return const <City>[];
                }

                try {
                  return await _countryService.searchCities(query);
                } catch (error) {
                  if (mounted) {
                    setState(() {
                      _errorMessage = error.toString();
                    });
                  }
                  return const <City>[];
                }
              },
              onSelected: (city) {
                _weatherRequestId++;
                setState(() {
                  _selectedCity = city;
                  _currentWeather = null;
                  _errorMessage = null;
                  _isLoadingWeather = false;
                });
              },
              fieldViewBuilder:
                  (context, controller, focusNode, onFieldSubmitted) {
                return TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: const InputDecoration(
                    labelText: 'Enter city name',
                    hintText: 'Type at least two characters',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (_) {
                    _weatherRequestId++;
                    setState(() {
                      _selectedCity = null;
                      _currentWeather = null;
                      _errorMessage = null;
                      _isLoadingWeather = false;
                    });
                  },
                  onSubmitted: (_) => onFieldSubmitted(),
                );
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoadingWeather ? null : _getWeather,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 12.0,
                  ),
                ),
                child: Text(
                  _isLoadingWeather ? 'Loading...' : 'Get Weather',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
            if (_errorMessage != null) ...[
              const SizedBox(height: 12),
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            ],
            if (_currentWeather case final weather?) ...[
              const SizedBox(height: 20),
              Text('City: ${_selectedCity!.name}'),
              Text('Temperature: ${weather.temperature} °C'),
              Text('Wind speed: ${weather.windSpeed} km/h'),
            ],
          ],
        ),
      ),
    );
  }
}
