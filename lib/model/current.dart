class Current {
  final double temperature;
  final double windSpeed;
  final double clouds;
  final double humidity;

  Current({
    required this.temperature,
    required this.windSpeed,
    required this.clouds,
    required this.humidity,
  });

  factory Current.fromJson(Map<String, dynamic> json) {
    return Current(
      temperature:double.parse( json['temp_c'].toString()),
      windSpeed: double.parse( json['wind_mph'].toString()),
      clouds: double.parse( json['cloud'].toString()),
      humidity:double.parse(  json['humidity'].toString()),
    );
  }
}
