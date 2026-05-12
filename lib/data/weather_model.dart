class WeatherModel {
  final String city;
  final String country;
  final double temp;
  final String condition;
  final int humidity;
  final double wind;

  WeatherModel({
    required this.city,
    required this.country,
    required this.temp,
    required this.condition,
    required this.humidity,
    required this.wind,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['location']['name'],
      country: json['location']['country'],
      temp: json['current']['temp_c'],
      condition: json['current']['condition']['text'],
      humidity: json['current']['humidity'],
      wind: json['current']['wind_kph'],
    );
  }
}