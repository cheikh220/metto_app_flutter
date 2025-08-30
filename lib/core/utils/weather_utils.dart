class WeatherUtils {
  static String getWeatherCondition(double temperature, int humidity) {
    if (temperature > 30) return 'Chaud et sec';
    if (temperature > 25 && humidity > 70) return 'Chaud et humide';
    if (temperature > 20) return 'Agréable';
    if (temperature > 15) return 'Fraîche';
    return 'Froide';
  }

  static String getWindDirection(double degree) {
    if (degree >= 337.5 || degree < 22.5) return 'N';
    if (degree >= 22.5 && degree < 67.5) return 'NE';
    if (degree >= 67.5 && degree < 112.5) return 'E';
    if (degree >= 112.5 && degree < 157.5) return 'SE';
    if (degree >= 157.5 && degree < 202.5) return 'S';
    if (degree >= 202.5 && degree < 247.5) return 'SO';
    if (degree >= 247.5 && degree < 292.5) return 'O';
    return 'NO';
  }
}