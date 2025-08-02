import 'dart:convert';

import 'package:weather_app/model/geocoding_model.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/model/weather_model.dart';
import '../constants/constants.dart';

class ApiService {
  Future<List<Geocoding>> fetchGeo(String city) async {
    final url =
        "http://api.openweathermap.org/geo/1.0/direct?q=$city&limit=1&appid=${Constants.apiKey}";

    final uri = Uri.parse(url);

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        return data.map((item) => Geocoding.fromJson(item)).toList();
      } else {
        throw Exception("Geocoding error: ${response.statusCode}");
      }
    } catch (err) {
      throw Exception("Error fetching geocoding: $err");
    }
  }

  Future<Weather> fetchWeather(double lat, double lon) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=${Constants.apiKey}&units=metric";

    final uri = Uri.parse(url);

    try {
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else {
        throw Exception("Weather API error: ${response.statusCode}");
      }
    } catch (err) {
      throw Exception("Error fetching weather: $err");
    }
  }
}
