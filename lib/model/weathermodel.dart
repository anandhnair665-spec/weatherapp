class Weather {
  final String city;
  final double temp;
  final String condition;
  final int humidity;
  final double windspeed;
  Weather({
    required this.city,
    required this.temp,
    required this.condition,
    required this.humidity,
    required this.windspeed,
  });
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['name'],
      temp: (json['main']['temp'] as num).toDouble(),
      condition: json['weather'][0]['main'],
      humidity: json['main']?['humidity'] ?? 0,
      windspeed: (json['wind']['speed'] as num).toDouble(),
    );
  }
}
