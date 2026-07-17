import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  static const _baseUrl = 'https://api.openweathermap.org/data/2.5';

  Future<WeatherResult?> getWeather({
    required double lat,
    required double lng,
  }) async {
    final apiKey = const String.fromEnvironment('WEATHER_API_KEY');
    if (apiKey.isEmpty) return null;

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/weather?lat=$lat&lon=$lng&units=metric&appid=$apiKey'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return WeatherResult(
          temp: (data['main']['temp'] as num).toDouble(),
          condition: data['weather'][0]['main'] as String,
          description: data['weather'][0]['description'] as String,
          city: data['name'] as String,
        );
      }
    } catch (_) {}

    return null;
  }
}

class WeatherResult {
  final double temp;
  final String condition;
  final String description;
  final String city;

  const WeatherResult({
    required this.temp,
    required this.condition,
    required this.description,
    required this.city,
  });
}
