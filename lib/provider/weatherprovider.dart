import 'package:flutter/material.dart';
import 'package:weather/model/weathermodel.dart';
import 'package:weather/service/weather_service.dart';

class Weatherprovider extends ChangeNotifier {
  final Weather_service _service = Weather_service();
  Weather? _weather;
  bool _isloading = false;
  String? _error;

  Weather? get weather => _weather;
  bool get isloading => _isloading;
  String? get Error => _error;
  Future<void> getweather(String city) async {
    _isloading = true;
    _error = null;
    notifyListeners();
    try {
      _weather = await _service.fetchweather(city);
    } catch (e) {
      _error = e.toString();
    }
    _isloading = false;
    notifyListeners();
  }
}
