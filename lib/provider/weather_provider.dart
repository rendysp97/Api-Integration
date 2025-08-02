import 'package:flutter/material.dart';
import 'package:weather_app/model/weather_model.dart';
import 'package:weather_app/service/api_service.dart';

class WeatherProvider extends ChangeNotifier {
  bool _isLoading = false;

  String? _error;

  Weather? _weather;

  bool get loading => _isLoading;

  String? get error => _error;

  Weather? get weather => _weather;

  Future fetchWeather(String city) async {
    _isLoading = true;
    _error = null;

    notifyListeners();

    try {
      var geo = await ApiService().fetchGeo(city);

      if (geo.isEmpty) {
        _error = "Something Happen Maybe Try Again";
      } else {
        _weather = await ApiService().fetchWeather(geo[0].lat, geo[0].lon);
      }
    } catch (err) {
      _error = err.toString();
    }

    _isLoading = false;
    notifyListeners();
  }
}
