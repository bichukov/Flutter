import 'package:hw_12/pages/first_pages.dart';
import 'package:hw_12/pages/second_pages.dart';
import 'package:hw_12/pages/third_pages.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';
import 'package:hw_12/data/network_service.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<Dio>(create: (context) => Dio()),
        Provider<WeatherService>(
          create: (context) => WeatherServiceImpl(dio: context.read<Dio>()),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        onGenerateRoute: (settings) {
          return switch (settings.name) {
            '/' => MaterialPageRoute(builder: (context) => const FirstPage()),
            '/second' => MaterialPageRoute(builder: (context) => SecondPage()),
            '/third' => MaterialPageRoute(
              builder: (context) => const WeatherPage(),
            ),
            _ => null,
          };
        },
      ),
    );
  }
}
