import 'package:weather_app/model/current.dart';
import 'package:weather_app/model/location.dart';

class Country {
  final Location location;
  final Current current;
  final int counter;

  Country({required this.location, required this.current,required this.counter});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      location: Location.fromJson(json['location']),
      current: Current.fromJson(json['current']),
      counter: 0
    );
  }
}
