class Weather {
  String? main, description, cityName;
  double? tempMin, tempMax, speed, gust;
  int? pressure, humidity, seaLevel, grndLevel;

  Weather({
    this.main,
    this.description,
    this.cityName,
    this.tempMin,
    this.tempMax,
    this.pressure,
    this.humidity,
    this.seaLevel,
    this.grndLevel,
    this.speed,
    this.gust,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final weatherList = json['weather'] as List;
    final weather = weatherList.first;
    final winds = json["wind"];
    final main = json['main'];

    return Weather(
      main: weather['main'],
      description: weather['description'] ?? "",
      cityName: json['name'] ?? "",
      tempMin: main['temp_min'] ?? 0.0,
      tempMax: main['temp_max'] ?? 0.0,
      pressure: main['pressure'] ?? 0.0,
      humidity: main['humidity'] ?? 0,
      seaLevel: main['sea_level'] ?? 0,
      grndLevel: main['grnd_level'] ?? 0,
      gust: winds['gust'] ?? 0.0,
      speed: winds['speed'] ?? 0.0,
    );
  }
}
