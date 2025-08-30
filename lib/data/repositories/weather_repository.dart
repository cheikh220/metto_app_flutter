import '../models/weather_model.dart';
import '../api/weather_api.dart';
import '../../core/constants/app_constants.dart';
import 'package:dio/dio.dart';

class WeatherRepository {
  final WeatherApi weatherApi;

  WeatherRepository() : weatherApi = WeatherApi(Dio());

  Future<WeatherModel> getWeather(String city) async {
    try {
      final response = await weatherApi.getWeather(
        city,
        AppConstants.openWeatherApiKey,
        'metric',
        'fr',
      );

      print('API Response for $city: $response');

      return WeatherModel.fromOpenWeatherMap(response, city);
    } catch (e) {
      print('API Error for $city: $e');

      return _getSimulatedWeather(city);
    }
  }

  WeatherModel _getSimulatedWeather(String city) {
    final isDaytime = DateTime.now().hour >= 6 && DateTime.now().hour < 18;

    final simulatedData = {
      'Dakar': WeatherModel(
        city: 'Dakar',
        temperature: isDaytime ? 30.0 : 22.0,
        condition: isDaytime ? 'Partiellement nuageux' : 'Nuit partiellement nuageuse',
        humidity: isDaytime ? 65 : 75,
        windSpeed: isDaytime ? 12.0 : 8.0,
        pressure: 1012,
        latitude: 14.7167,
        longitude: -17.4677,
        iconCode: isDaytime ? '02d' : '02n',
      ),
      'Abidjan': WeatherModel(
        city: 'Abidjan',
        temperature: isDaytime ? 24.0 : 20.0,
        condition: isDaytime ? 'Nuageux' : 'Nuit nuageuse',
        humidity: isDaytime ? 75 : 85,
        windSpeed: isDaytime ? 10.0 : 6.0,
        pressure: 1010,
        latitude: 5.3600,
        longitude: -4.0083,
        iconCode: isDaytime ? '03d' : '03n',
      ),
      'Lagos': WeatherModel(
        city: 'Lagos',
        temperature: isDaytime ? 26.0 : 22.0,
        condition: isDaytime ? 'Couvert' : 'Nuit couverte',
        humidity: isDaytime ? 80 : 90,
        windSpeed: isDaytime ? 8.0 : 5.0,
        pressure: 1009,
        latitude: 6.5244,
        longitude: 3.3792,
        iconCode: isDaytime ? '04d' : '04n',
      ),
      'Accra': WeatherModel(
        city: 'Accra',
        temperature: isDaytime ? 25.0 : 21.0,
        condition: isDaytime ? 'Nuageux' : 'Nuit nuageuse',
        humidity: isDaytime ? 70 : 80,
        windSpeed: isDaytime ? 11.0 : 7.0,
        pressure: 1011,
        latitude: 5.6037,
        longitude: -0.1870,
        iconCode: isDaytime ? '03d' : '03n',
      ),
      'Nairobi': WeatherModel(
        city: 'Nairobi',
        temperature: isDaytime ? 24.0 : 18.0,
        condition: isDaytime ? 'Partiellement nuageux' : 'Nuit partiellement nuageuse',
        humidity: isDaytime ? 60 : 70,
        windSpeed: isDaytime ? 15.0 : 10.0,
        pressure: 1015,
        latitude: -1.2864,
        longitude: 36.8172,
        iconCode: isDaytime ? '02d' : '02n',
      ),
    };

    return simulatedData[city] ?? _createDefaultWeather(city, isDaytime);
  }

  WeatherModel _createDefaultWeather(String city, bool isDaytime) {
    final coords = AppConstants.cityCoordinates[city] ?? [0.0, 0.0];
    return WeatherModel(
      city: city,
      temperature: isDaytime ? 25.0 : 20.0,
      condition: isDaytime ? 'Standard' : 'Nuit standard',
      humidity: isDaytime ? 65 : 75,
      windSpeed: isDaytime ? 10.0 : 6.0,
      pressure: 1013,
      latitude: coords[0],
      longitude: coords[1],
      iconCode: isDaytime ? '01d' : '01n',
    );
  }

  Future<List<WeatherModel>> getMultipleWeather(List<String> cities) async {
    final List<WeatherModel> results = [];
    for (final city in cities) {
      final weather = await getWeather(city);
      results.add(weather);
    }
    return results;
  }
}