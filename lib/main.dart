import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:meteo_app/core/themes/app_theme.dart';
import 'package:meteo_app/presentation/pages/home_page.dart';
import 'package:meteo_app/presentation/providers/theme_provider.dart';
import 'package:meteo_app/presentation/providers/weather_provider.dart';
import 'package:meteo_app/data/repositories/weather_repository.dart';
import 'package:meteo_app/services/weather_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherRepository = WeatherRepository();
    final weatherService = WeatherService(weatherRepository: weatherRepository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
          create: (_) => WeatherProvider(weatherService: weatherService),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Météo Afrique',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            home: const HomePage(),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}