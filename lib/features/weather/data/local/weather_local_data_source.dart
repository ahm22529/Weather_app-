import 'package:weather/core/services/cache/hive_helper.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';

class WeatherLocalDataSource {
  static const String _locationWeatherKey = 'location_weather';
  static const String _locationCityKey = 'location_city';
  static const String _locationCachedAtKey = 'location_cached_at';
  static const String _searchWeatherKey = 'search_weather';
  static const String _searchCityKey = 'search_city';
  static const String _searchCachedAtKey = 'search_cached_at';

  static const Duration cacheTtl = Duration(hours: 1);

  Future<void> cacheLocationWeather(WeatherModel weather) async {
    await HiveHelper.weather.put(_locationWeatherKey, weather.toJson());
    await HiveHelper.weather.put(_locationCityKey, weather.cityName);
    await HiveHelper.weather.put(
      _locationCachedAtKey,
      DateTime.now().toIso8601String(),
    );
  }

  Future<void> cacheSearchWeather(WeatherModel weather) async {
    await HiveHelper.weather.put(_searchWeatherKey, weather.toJson());
    await HiveHelper.weather.put(_searchCityKey, weather.cityName);
    await HiveHelper.weather.put(
      _searchCachedAtKey,
      DateTime.now().toIso8601String(),
    );
  }

  WeatherModel? getCachedLocationWeather({bool ignoreTtl = false}) {
    return _readWeather(
      _locationWeatherKey,
      _locationCachedAtKey,
      ignoreTtl: ignoreTtl,
    );
  }

  WeatherModel? getCachedSearchWeather({bool ignoreTtl = false}) {
    return _readWeather(
      _searchWeatherKey,
      _searchCachedAtKey,
      ignoreTtl: ignoreTtl,
    );
  }

  String? getLastLocationCity() {
    return HiveHelper.weather.get(_locationCityKey) as String?;
  }

  String? getLastSearchCity() {
    return HiveHelper.weather.get(_searchCityKey) as String?;
  }

  WeatherModel? _readWeather(
    String weatherKey,
    String cachedAtKey, {
    required bool ignoreTtl,
  }) {
    final data = HiveHelper.weather.get(weatherKey);
    if (data is! Map) return null;

    if (!ignoreTtl) {
      final cachedAtRaw = HiveHelper.weather.get(cachedAtKey);
      final cachedAt = DateTime.tryParse(cachedAtRaw?.toString() ?? '');
      if (cachedAt == null) return null;
      if (DateTime.now().difference(cachedAt) > cacheTtl) return null;
    }

    try {
      return WeatherModel.fromJson(data);
    } catch (_) {
      return null;
    }
  }
}
