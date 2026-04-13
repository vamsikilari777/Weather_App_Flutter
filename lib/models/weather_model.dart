class Weather {
  final String cityName;
  final double temperature;
  final String condition;
  final int humidity;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.humidity,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      temperature: json['main']['temp'],
      condition: json['weather'][0]['main'],
      humidity: json['main']['humidity'],
    );
  }
}
