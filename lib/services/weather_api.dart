import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../models/weather_model.dart';

class WeatherApi {
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<WeatherModel> getWeather(String cityName) async {
    final apiKey = dotenv.env['OPENWEATHER_API_KEY'];
    
    if (apiKey == null || apiKey.isEmpty || apiKey == 'votre_cle_api_ici') {
      throw Exception('Clé API non configurée.');
    }

    final url = Uri.parse('$baseUrl?q=$cityName&appid=$apiKey&units=metric&lang=fr');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else if (response.statusCode == 404) {
      throw Exception('Ville introuvable.');
    } else {
      throw Exception('Erreur de connexion.');
    }
  }
}
