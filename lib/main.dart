import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/screens/home_screen.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromRGBO(144, 202, 249, 1),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Color.fromARGB(255, 41, 128, 185),
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: InputDecorationTheme(floatingLabelStyle: TextStyle(color: Colors.white),)
      
      ),
      home: HomeScreen(),
    );
  }
}
