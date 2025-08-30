import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:meteo_app/core/constants/app_strings.dart';
import 'package:meteo_app/core/themes/app_colors.dart';
import 'loading_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.secondary],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: size.height * 0.1,
              right: size.width * 0.1,
              child: Icon(Icons.wb_sunny, size: 100, color: Colors.white.withOpacity(0.1)),
            ),
            Positioned(
              bottom: size.height * 0.2,
              left: size.width * 0.05,
              child: Icon(Icons.cloud, size: 80, color: Colors.white.withOpacity(0.1)),
            ),

            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 2),

                  Icon(Icons.thunderstorm, size: 100, color: Colors.white)
                      .animate()
                      .scale(duration: 800.ms)
                      .then(delay: 300.ms)
                      .shake(duration: 600.ms),

                  const SizedBox(height: 30),

                  Text(
                    AppStrings.appTitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.5),

                  const SizedBox(height: 20),

                  Text(
                    AppStrings.appSubtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ).animate().fadeIn(delay: 300.ms, duration: 600.ms),

                  const Spacer(),

                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const LoadingPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 8,
                    ),
                    child: const Text(
                      "Commencer l'expérience",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ).animate().scale(delay: 600.ms, duration: 400.ms),

                  const Spacer(flex: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}