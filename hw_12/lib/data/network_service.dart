import 'package:hw_12/data/models/models.dart';
import 'package:dio/dio.dart';

abstract interface class WeatherService {
  Future<Weather> getWeather(String city);
}

class WeatherServiceImpl implements WeatherService {
  final Dio dio;

  WeatherServiceImpl({Dio? dio})
      : dio = dio ?? Dio(BaseOptions(
    baseUrl: 'https://api.openweathermap.org/data/2.5/',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));


  static const _apiKey = 'c2c88ddafff492966745e098176adfb4';

  @override
  Future<Weather> getWeather(String city) async {
    try {
      final response = await dio.get(
        'weather',
        queryParameters: {
          'q': city,
          'appid': _apiKey,
          'units': 'metric',
          'lang': 'ru',
        },
      );


      return Weather.fromJson(response.data);
    } on DioException catch (e) {
      print('Dio Error: ${e.message}');
      if (e.response != null) {
        print('Response data: ${e.response?.data}');
        print('Response status: ${e.response?.statusCode}');
      }
      rethrow;
    }
  }
}