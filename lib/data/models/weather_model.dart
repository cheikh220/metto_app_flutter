import 'package:json_annotation/json_annotation.dart';

part 'weather_model.g.dart';

@JsonSerializable()
class WeatherModel {
  final String city;
  final double temperature;
  final String condition;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final double latitude;
  final double longitude;
  final String iconCode;

  WeatherModel({
    required this.city,
    required this.temperature,
    required this.condition,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.latitude,
    required this.longitude,
    required this.iconCode,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) =>
      _$WeatherModelFromJson(json);

  Map<String, dynamic> toJson() => _$WeatherModelToJson(this);
  factory WeatherModel.fromOpenWeatherMap(Map<String, dynamic> json, String cityName) {
    final main = json['main'];
    final weather = json['weather'][0];
    final wind = json['wind'];
    final coord = json['coord'];

    return WeatherModel(
      city: cityName,
      temperature: main['temp']?.toDouble() ?? 20.0,
      condition: _translateCondition(weather['description'] ?? ''),
      humidity: main['humidity'] ?? 65,
      windSpeed: (wind['speed'] ?? 0) * 3.6,
      pressure: main['pressure'] ?? 1013,
      latitude: coord['lat'] ?? 0.0,
      longitude: coord['lon'] ?? 0.0,
      iconCode: weather['icon'] ?? '01d',
    );
  }

  static String _translateCondition(String englishCondition) {
    final translations = {
      'clear sky': 'Ciel dégagé',
      'few clouds': 'Quelques nuages',
      'scattered clouds': 'Nuages épars',
      'broken clouds': 'Nuages fragmentés',
      'overcast clouds': 'Ciel couvert',
      'light rain': 'Légère pluie',
      'moderate rain': 'Pluie modérée',
      'heavy intensity rain': 'Forte pluie',
      'very heavy rain': 'Très forte pluie',
      'extreme rain': 'Pluie extrême',
      'freezing rain': 'Pluie verglaçante',
      'light intensity shower rain': 'Averses légères',
      'shower rain': 'Averses',
      'heavy intensity shower rain': 'Fortes averses',
      'ragged shower rain': 'Averses irrégulières',
      'thunderstorm with light rain': 'Orage avec pluie légère',
      'thunderstorm with rain': 'Orage avec pluie',
      'thunderstorm with heavy rain': 'Orage avec forte pluie',
      'light thunderstorm': 'Orage léger',
      'thunderstorm': 'Orage',
      'heavy thunderstorm': 'Fort orage',
      'ragged thunderstorm': 'Orage irrégulier',
      'thunderstorm with light drizzle': 'Orage avec bruine',
      'thunderstorm with drizzle': 'Orage avec bruine',
      'thunderstorm with heavy drizzle': 'Orage avec forte bruine',
      'light intensity drizzle': 'Bruine légère',
      'drizzle': 'Bruine',
      'heavy intensity drizzle': 'Forte bruine',
      'light snow': 'Légère neige',
      'snow': 'Neige',
      'heavy snow': 'Forte neige',
      'sleet': 'Neige fondue',
      'light shower sleet': 'Averses de neige fondue',
      'shower sleet': 'Averses de neige fondue',
      'light rain and snow': 'Pluie et neige légères',
      'rain and snow': 'Pluie et neige',
      'light shower snow': 'Averses de neige légères',
      'shower snow': 'Averses de neige',
      'heavy shower snow': 'Fortes averses de neige',
      'mist': 'Brume',
      'smoke': 'Fumée',
      'haze': 'Brume sèche',
      'sand/dust whirls': 'Tourbillons de sable/poussière',
      'fog': 'Brouillard',
      'sand': 'Sable',
      'dust': 'Poussière',
      'volcanic ash': 'Cendres volcaniques',
      'squalls': 'Rafales',
      'tornado': 'Tornade',
    };

    return translations[englishCondition.toLowerCase()] ?? englishCondition;
  }

  String getWeatherIcon() {
    print('Icon code: $iconCode');
    switch (iconCode) {
      case '01d': return '☀️';
      case '01n': return '🌙';
      case '02d': return '⛅';
      case '02n': return '🌙☁️';
      case '03d': return '☁️';
      case '03n': return '☁️';
      case '04d': return '☁️☁️';
      case '04n': return '☁️☁️';
      default: return '🌡️';
    }
  }
}