import 'package:flutter_test/flutter_test.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';

void main() {
  test('WeatherModel.fromJson parses nested maps', () {
    final weather = WeatherModel.fromJson({
      'location': {
        'name': 'Cairo',
        'region': 'Cairo',
        'country': 'Egypt',
        'localtime': '2026-07-22 22:00',
      },
      'current': {
        'temp_c': 31,
        'feelslike_c': 34,
        'is_day': 1,
        'humidity': 40,
        'wind_kph': 12.5,
        'cloud': 10,
        'uv': 7,
        'condition': {
          'text': 'Sunny',
          'icon': '//cdn.weatherapi.com/weather/64x64/day/113.png',
          'code': 1000,
        },
      },
    });

    expect(weather.cityName, 'Cairo');
    expect(weather.tempC, 31);
    expect(weather.conditionText, 'Sunny');
    expect(weather.isDay, isTrue);
    expect(weather.iconUrl, startsWith('https:'));
  });

  test('WeatherModel.fromJson tolerates dynamic maps from Hive', () {
    final weather = WeatherModel.fromJson(<dynamic, dynamic>{
      'location': <dynamic, dynamic>{
        'name': 'Alexandria',
        'region': 'Alexandria',
        'country': 'Egypt',
        'localtime': '2026-07-22 22:00',
      },
      'current': <dynamic, dynamic>{
        'temp_c': 28,
        'feelslike_c': 30,
        'is_day': 0,
        'humidity': 55,
        'wind_kph': 8,
        'cloud': 40,
        'uv': 1,
        'condition': <dynamic, dynamic>{
          'text': 'Clear',
          'icon': '//cdn.weatherapi.com/weather/64x64/night/113.png',
          'code': 1000,
        },
      },
    });

    expect(weather.cityName, 'Alexandria');
    expect(weather.isDay, isFalse);
  });
}
