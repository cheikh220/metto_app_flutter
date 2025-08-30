import 'package:flutter/material.dart';
import '../../data/models/weather_model.dart';
import '../../services/weather_service.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherService weatherService;
  List<WeatherModel> _weatherData = [];
  bool _isLoading = false;
  String _error = '';

  WeatherProvider({required this.weatherService});

  List<WeatherModel> get weatherData => _weatherData;
  bool get isLoading => _isLoading;
  String get error => _error;

  Future<void> loadWeatherData() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final cities = ['Dakar', 'Abidjan', 'Lagos', 'Accra', 'Nairobi'];
      _weatherData = await weatherService.fetchWeatherForCities(cities);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = '';
    notifyListeners();
  }
}