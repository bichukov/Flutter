import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hw_12/data/network_service.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather')),
      body: FutureBuilder(
        future: context.read<WeatherService>().getWeather('Berlin'),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final w = snapshot.data!;

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(w.name, style: const TextStyle(fontSize: 24)),
                Text('${w.main.temp} °C'),
                Text(w.weather.first.description),
              ],
            ),
          );
        },
      ),
    );
  }
}