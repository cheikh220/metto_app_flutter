import '../data/repositories/weather_repository.dart';
import '../data/models/weather_model.dart';

class WeatherService {
  final WeatherRepository weatherRepository;

  WeatherService({required this.weatherRepository});

  Future<List<WeatherModel>> fetchWeatherForCities(List<String> cities) async {
    try {
      return await weatherRepository.getMultipleWeather(cities);
    } catch (e) {
      throw Exception('Erreur API: $e');
    }
  }
}