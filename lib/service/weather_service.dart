import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:weather/model/weathermodel.dart';

class Weather_service {
  static const String apikey = "b9d3d966ac4f82120e40a151f8abc5a0";

  Future<Weather> fetchweather(String city) async {
    final trimmedCity = city.trim();
    final uri =
        "https://api.openweathermap.org/data/2.5/weather?q=$trimmedCity&appid=$apikey&units=metric";
    final response = await http.get(Uri.parse(uri));
    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      print("STATUS CODE ${response.body}");
      print("BODY${response.body}");
      throw Exception(response.body);
    }
  }
}
