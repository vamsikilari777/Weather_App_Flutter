import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  final String apiKey = "d8a6b8cdd3e7fbc575d41d94fb2cde93";

  Future<Weather> fetchWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=${city.trim()},IN&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    print(response.body); // debug

    if (response.statusCode == 200) {
      return Weather.fromJson(json.decode(response.body));
    } else {
      throw Exception("City not found");
    }
  }
}
