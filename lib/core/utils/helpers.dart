import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // AJOUTEZ CET IMPORT
import '../themes/app_colors.dart';

class Helpers {
  static Future<void> launchMap(double latitude, double longitude) async {
    final url = 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Impossible d\'ouvrir la carte';
    }
  }

  static Color getTemperatureColor(double temperature) {
    if (temperature < 15) return AppColors.cold;
    if (temperature < 25) return AppColors.cool;
    if (temperature < 30) return AppColors.warm;
    return AppColors.hot;
  }

  static String getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'ensoleillé':
        return '☀️';
      case 'nuit claire':
        return '🌙';
      case 'nuit étoilée':
        return '✨';
      case 'partiellement nuageux':
        return '⛅';
      case 'nuageux':
        return '☁️';
      case 'nuit humide':
        return '🌧️';
      case 'nuit fraîche':
        return '❄️';
      case 'chaud et humide':
        return '🔥';
      case 'agréable':
        return '😊';
      case 'pluvieux':
        return '🌧️';
      case 'orageux':
        return '⛈️';
      default:
        return '🌡️';
    }
  }
}