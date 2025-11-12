import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather_model.dart';

class WeatherService {
  static const _baseUrl = 'api.openweathermap.org';
  static const _endpoint = '/data/2.5/weather';
  static const _timeout = Duration(seconds: 8);
  static const _maxRetries = 3;
  static final Map<String, ({WeatherModel data, DateTime timestamp})> _cache =
      {};

  Future<WeatherModel?> fetchWeather(String city) async {
    // Validación de entrada (OWASP: evita inyecciones; aquí básica para ciudades)
    if (city.trim().isEmpty ||
        city.length < 2 ||
        RegExp(r'[^\w\s\-]').hasMatch(city)) {
      throw ArgumentError(
        'Ciudad inválida: usa solo letras, números y espacios.',
      );
    }
    city = city.trim();

    // Cache defensiva (expira en 5 min)
    final cached = _cache[city];
    if (cached != null &&
        DateTime.now().difference(cached.timestamp).inMinutes < 5) {
      return cached.data;
    }

    String? apiKey = dotenv.env['API_KEY'];
    if (apiKey == null || apiKey.isEmpty) {
      throw Exception('API Key no configurada en .env');
    }

    final uri = Uri.https(_baseUrl, _endpoint, {
      'q': '$city,MX', // Asumimos México; ajusta si necesitas
      'appid': apiKey,
      'units': 'metric',
    });

    for (int attempt = 0; attempt < _maxRetries; attempt++) {
      try {
        final response = await http.get(uri).timeout(_timeout);
        if (response.statusCode == 200) {
          final data = WeatherModel.fromJson(json.decode(response.body));
          _cache[city] = (data: data, timestamp: DateTime.now()); // Cachea
          return data;
        } else if (response.statusCode == 429) {
          // Rate limit: espera exponencial (2^attempt segundos)
          await Future.delayed(Duration(seconds: 1 << attempt));
          continue;
        } else if (response.statusCode == 404) {
          throw Exception('Ciudad no encontrada: $city');
        } else {
          throw HttpException(
            'Error HTTP ${response.statusCode}: ${response.reasonPhrase}',
          );
        }
      } on SocketException {
        throw Exception('Sin conexión a internet');
      } on TimeoutException {
        throw Exception('Tiempo de espera agotado. Intenta de nuevo.');
      } catch (e) {
        if (attempt == _maxRetries - 1) rethrow;
      }
    }
    throw Exception('Máximo de reintentos alcanzado');
  }
}
