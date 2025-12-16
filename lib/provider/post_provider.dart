import 'dart:convert';

// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/model/country.dart';

final searchCityProvider = StateNotifierProvider<WeatherList, List<Country>>(
  (ref) => WeatherList(),
);

class WeatherList extends StateNotifier<List<Country>> {
  WeatherList() : super([]);
  Future<Country> weatherSearch(String city) async {
    try {
      final response = await http.get(
        Uri.parse(
          'http://api.weatherapi.com/v1/current.json?key=eb8924f278174c8c873123229250511&q=$city&aqi=no',
        ),
      );
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final value = Country.fromJson(data);
        final check = state.indexWhere(
          (item) => item.location.name == value.location.name,
        );
        if (check == -1) {
          state = [...state, value];
        } else {
          final list = state;
          final newCount = list
              .firstWhere((item) => item.location.name == value.location.name)
              .counter;
          list.removeWhere((item) => item.location.name == value.location.name);
          state = [
            ...list,
            Country(
              location: value.location,
              current: value.current,
              counter: newCount + 1,
            ),
          ];

        }
        return value;
      } else {
        throw 'Failed to find weather for $city';
      }
    } catch (e) {
      rethrow;
    }
  }
}

// final postProvider = FutureProvider.family<Country, String>((ref, city) async {
//   try {
//     final response = await http.get(
//       Uri.parse(
//         'http://api.weatherapi.com/v1/current.json?key=eb8924f278174c8c873123229250511&q=$city&aqi=no',
//       ),
//     );
//     if (response.statusCode == 200) {
//       final Map<String, dynamic> data = jsonDecode(response.body);
//       final value = Country.fromJson(data);
//       ref.read(searchCityProvider.notifier).state.add(value);
//       return value;
//     } else {
//       throw 'Failed to find weather for $city';
//     }
//   } catch (e) {
//     rethrow;
//   }
// });
