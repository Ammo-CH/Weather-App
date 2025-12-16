import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/widgets/card.dart';
import 'package:weather_app/widgets/search.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text("Weather App")),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 41, 128, 185),
              Color.fromARGB(255, 109, 213, 250),
              Color.fromARGB(255, 255, 255, 255),
            ],
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: SizedBox(
            height: double.maxFinite,
            child: Column(
              children: [
                SearchScreen(),
                SizedBox(height: 10),
                DisplayInfoCard(),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
