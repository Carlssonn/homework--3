import 'package:flutter/material.dart';
import 'package:flutter_application_25/bloc/weather_event.dart';
import 'package:flutter_application_25/sevice/weather_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/weather_bloc.dart';
import 'ui/weather_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          WeatherBloc(WeatherService())..add(GetWeatherEvent('London')),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: WeatherScreen(),
      ),
    );
  }
}
