import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:meteo_app/core/utils/helpers.dart';
import 'package:meteo_app/data/models/weather_model.dart';
import 'package:meteo_app/presentation/widgets/city_detail_card.dart';
import 'package:meteo_app/core/constants/app_strings.dart';

class CityDetailPage extends StatelessWidget {
  final WeatherModel weather;

  const CityDetailPage({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Détails - ${weather.city}"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Text(
                    weather.getWeatherIcon(),
                    style: const TextStyle(fontSize: 80),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "${weather.temperature.toInt()}°C",
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    weather.condition,
                    style: const TextStyle(fontSize: 20, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                CityDetailCard(
                  title: "Humidité",
                  value: "${weather.humidity}%",
                  icon: Icons.water_drop,
                  color: Colors.blue,
                ),
                CityDetailCard(
                  title: "Vent",
                  value: "${weather.windSpeed} km/h",
                  icon: Icons.air,
                  color: Colors.green,
                ),
                CityDetailCard(
                  title: "Pression",
                  value: "${weather.pressure} hPa",
                  icon: Icons.speed,
                  color: Colors.purple,
                ),
                CityDetailCard(
                  title: "Localisation",
                  value: "Voir carte",
                  icon: Icons.location_on,
                  color: Colors.orange,
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Bouton pour ouvrir la carte
            Center(
              child: ElevatedButton.icon(
                onPressed: () => Helpers.launchMap(weather.latitude, weather.longitude),
                icon: const Icon(Icons.map),
                label: const Text(AppStrings.seeOnMap),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                ),
              ).animate().scale(duration: 600.ms),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}