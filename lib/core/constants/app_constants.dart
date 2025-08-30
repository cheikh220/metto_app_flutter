class AppConstants {
  static const String appName = 'Météo Afrique';
  static const List<String> africanCities = [
    'Dakar', 'Abidjan', 'Lagos', 'Accra', 'Nairobi',
    'Kinshasa', 'Addis Ababa', 'Cairo', 'Tunis', 'Algiers'
  ];

  static const Map<String, List<double>> cityCoordinates = {
    'Dakar': [14.7167, -17.4677],
    'Abidjan': [5.3600, -4.0083],
    'Lagos': [6.5244, 3.3792],
    'Accra': [5.6037, -0.1870],
    'Nairobi': [-1.2864, 36.8172],
    'Kinshasa': [-4.4419, 15.2663],
    'Addis Ababa': [9.0054, 38.7636],
    'Cairo': [30.0444, 31.2357],
    'Tunis': [36.8065, 10.1815],
    'Algiers': [36.7538, 3.0588],
  };

  static const String openWeatherApiKey = '38257ed0efb398fbf80b8f31505abb49';
  static const String openWeatherBaseUrl = 'https://api.openweathermap.org/data/2.5';
}