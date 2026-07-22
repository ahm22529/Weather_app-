import 'package:weather/features/weather/data/models/city_suggestion.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';

abstract class WeatherRepo {
  Future<WeatherModel> getCurrentWeather(String city);
  Future<WeatherModel> getLocationWeather(String city);
  Future<WeatherModel> getWeatherByCoordinates({
    required double latitude,
    required double longitude,
  });
  Future<List<CitySuggestion>> searchCities(String query);
  WeatherModel? getCachedLocationWeather({bool ignoreTtl = false});
  WeatherModel? getCachedSearchWeather({bool ignoreTtl = false});
  String? getLastLocationCity();
  String? getLastSearchCity();
}
