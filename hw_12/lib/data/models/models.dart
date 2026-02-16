import 'package:freezed_annotation/freezed_annotation.dart';

part 'models.freezed.dart';
part 'models.g.dart';

@freezed
abstract class Weather with _$Weather {
  const factory Weather({
    required MainInfo main,
    required List<WeatherInfo> weather,
    required String name,
  }) = _Weather;

  factory Weather.fromJson(Map<String, dynamic> json) =>
      _$WeatherFromJson(json);
}

@freezed
abstract class MainInfo with _$MainInfo {
  const factory MainInfo({
    required double temp,
    required double feels_like,
  }) = _MainInfo;

  factory MainInfo.fromJson(Map<String, dynamic> json) =>
      _$MainInfoFromJson(json);
}

@freezed
abstract class WeatherInfo with _$WeatherInfo {
  const factory WeatherInfo({
    required String description,
    required String icon,
  }) = _WeatherInfo;

  factory WeatherInfo.fromJson(Map<String, dynamic> json) =>
      _$WeatherInfoFromJson(json);
}
