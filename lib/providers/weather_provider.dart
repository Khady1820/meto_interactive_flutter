import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/mock_weather_api.dart';

class WeatherProvider with ChangeNotifier {
  final MockWeatherApi _api = MockWeatherApi();
  WeatherModel? currentWeather;
  bool isLoading = true;
  String error = '';
  
  String currentCity = 'Paris'; // Ville par défaut
  bool _isDarkMode = true;

  bool get isDarkMode => _isDarkMode;

  WeatherProvider() {
    fetchWeather(currentCity);
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }

  Future<void> fetchWeather(String city) async {
    isLoading = true;
    error = '';
    notifyListeners();

    try {
      currentWeather = await _api.getWeather(city);
      currentCity = city;
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
