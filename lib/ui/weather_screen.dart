import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/weather_bloc.dart';
import '../bloc/weather_state.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is WeatherLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is WeatherError) {
            return Center(child: Text(state.message));
          }

          if (state is WeatherLoaded) {
            final w = state.weather;

            final isDay = w.condition.toLowerCase().contains('sunny');

            return Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    isDay ? 'assets/images/1.png' : 'assets/images/2.png',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // CITY
                      Text(
                        w.city,
                        style: const TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      Text(
                        w.country,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 40),

                 
                      Center(
                        child: Column(
                          children: [
                            Text(
                              '${w.temp.toInt()}°',
                              style: const TextStyle(
                                fontSize: 90,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              w.condition,
                              style: const TextStyle(
                                fontSize: 22,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Spacer(),

                  
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _infoCard(Icons.water_drop, 'Humidity', '65%'),
                          _infoCard(Icons.air, 'Wind', '12 km/h'),
                          _infoCard(Icons.speed, 'Pressure', '1012 hPa'),
                        ],
                      ),

                      const SizedBox(height: 20),


                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _forecastCard('Mon', 'assets/images/1.png', '31°'),
                          _forecastCard('Tue', 'assets/images/1.png', '28°'),
                          _forecastCard('Wed', 'assets/images/2.png', '25°'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  // CARD INFO
  Widget _infoCard(IconData icon, String label, String value) {
    return Container(
      width: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

 
  Widget _forecastCard(String day, String img, String temp) {
    return Container(
      width: 90,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(day, style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 6),
          Image.asset(img, height: 30),
          const SizedBox(height: 6),
          Text(
            temp,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
