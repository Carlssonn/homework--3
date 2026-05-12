import 'package:flutter_application_25/sevice/weather_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'weather_event.dart';
import 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherService service;

  WeatherBloc(this.service) : super(WeatherInitial()) {
    on<GetWeatherEvent>((event, emit) async {
      emit(WeatherLoading());

      try {
        final data = await service.fetchWeather(event.city);
        emit(WeatherLoaded(data));
      } catch (e) {
        emit(WeatherError(e.toString()));
      }
    });
  }
}
