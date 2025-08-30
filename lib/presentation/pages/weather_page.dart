import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meteo_app/presentation/providers/weather_provider.dart';
import 'package:meteo_app/presentation/widgets/weather_card.dart';
import '../widgets/custom_error_widget.dart';
import 'package:meteo_app/core/constants/app_strings.dart';
import 'city_detail_page.dart';
import 'loading_page.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);

    if (weatherProvider.error.isNotEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text("Erreur")),
        body: CustomErrorWidget(
          message: AppStrings.errorMessage,
          onRetry: () => weatherProvider.loadWeatherData(),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Météo Africaine"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoadingPage()),
              );
            },
          ),
        ],
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, child) {
          if (provider.weatherData.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            children: [
              const SizedBox(height: 16),
              ...provider.weatherData.map((weather) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: WeatherCard(
                  city: weather.city,
                  temperature: weather.temperature,
                  condition: weather.condition,
                  weatherIcon: weather.getWeatherIcon(),
                  onTap: () {
                    print('${weather.city}: ${weather.getWeatherIcon()}');
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CityDetailPage(weather: weather),
                      ),
                    );
                  },
                ),
              )),
              const SizedBox(height: 80),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoadingPage()),
          );
        },
        icon: const Icon(Icons.refresh),
        label: const Text("Recommencer"),
      ),
    );
  }
}