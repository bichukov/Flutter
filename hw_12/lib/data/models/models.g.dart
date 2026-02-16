// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Weather _$WeatherFromJson(Map<String, dynamic> json) => _Weather(
  main: MainInfo.fromJson(json['main'] as Map<String, dynamic>),
  weather: (json['weather'] as List<dynamic>)
      .map((e) => WeatherInfo.fromJson(e as Map<String, dynamic>))
      .toList(),
  name: json['name'] as String,
);

Map<String, dynamic> _$WeatherToJson(_Weather instance) => <String, dynamic>{
  'main': instance.main,
  'weather': instance.weather,
  'name': instance.name,
};

_MainInfo _$MainInfoFromJson(Map<String, dynamic> json) => _MainInfo(
  temp: (json['temp'] as num).toDouble(),
  feels_like: (json['feels_like'] as num).toDouble(),
);

Map<String, dynamic> _$MainInfoToJson(_MainInfo instance) => <String, dynamic>{
  'temp': instance.temp,
  'feels_like': instance.feels_like,
};

_WeatherInfo _$WeatherInfoFromJson(Map<String, dynamic> json) => _WeatherInfo(
  description: json['description'] as String,
  icon: json['icon'] as String,
);

Map<String, dynamic> _$WeatherInfoToJson(_WeatherInfo instance) =>
    <String, dynamic>{
      'description': instance.description,
      'icon': instance.icon,
    };
