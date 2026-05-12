import 'package:dio/dio.dart';

import '../data/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();

  final String apiKey = '656ec4cb3ba84404b3d83959261205';
  final String baseUrl = 'https://api.weatherapi.com/v1';

  Future<WeatherModel> fetchWeather(String city) async {
    try {
      final response = await dio.get(
        '$baseUrl/current.json',
        queryParameters: {'key': apiKey, 'q': city, 'aqi': 'no'},
      );

      return WeatherModel.fromJson(response.data);
    } catch (e) {
      throw Exception('API Error: $e');
    }
  }
}
