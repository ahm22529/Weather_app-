import 'package:flutter_test/flutter_test.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';

void main() {
  test('WeatherModel round-trip keeps city and temp', () {
    final original = WeatherModel(
      cityName: 'Giza',
      region: 'Giza',
      country: 'Egypt',
      tempC: 29,
      feelsLikeC: 31,
      conditionText: 'Clear',
      conditionIcon: '//cdn.weatherapi.com/weather/64x64/night/113.png',
      conditionCode: 1000,
      isDay: false,
      humidity: 50,
      windKph: 9,
      cloud: 0,
      uv: 0,
      localTime: '2026-07-22 23:00',
    );

    final restored = WeatherModel.fromJson(original.toJson());
    expect(restored.cityName, original.cityName);
    expect(restored.tempC, original.tempC);
    expect(restored.isDay, original.isDay);
  });
}
