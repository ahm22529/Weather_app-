import 'package:weather/core/error/server_error.dart';
import 'package:weather/core/network/api_services.dart';
import 'package:weather/core/network/end_point.dart';
import 'package:weather/features/weather/data/local/weather_local_data_source.dart';
import 'package:weather/features/weather/data/models/city_suggestion.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/domain/repos/weather_repo.dart';

class WeatherRepoImpl implements WeatherRepo {
  WeatherRepoImpl({
    required DioImpl dio,
    required WeatherLocalDataSource local,
  })  : _dio = dio,
        _local = local;

  final DioImpl _dio;
  final WeatherLocalDataSource _local;

  Future<WeatherModel> _fetch(
    String query, {
    required bool saveAsLocation,
  }) async {
    final response = await _dio.get(
      endPoint: EndPoints.currentWeather,
      query: {'q': query},
    );

    final data = response.data;
    if (data is! Map) {
      throw PrimaryServerException(
        code: 100,
        error: 'invalid_response',
        message: 'Unexpected response from server.',
      );
    }

    final weather = WeatherModel.fromJson(data);
    if (saveAsLocation) {
      await _local.cacheLocationWeather(weather);
    } else {
      await _local.cacheSearchWeather(weather);
    }
    return weather;
  }

  @override
  Future<WeatherModel> getCurrentWeather(String city) {
    return _fetch(city, saveAsLocation: false);
  }

  @override
  Future<WeatherModel> getLocationWeather(String city) {
    return _fetch(city, saveAsLocation: true);
  }

  @override
  Future<WeatherModel> getWeatherByCoordinates({
    required double latitude,
    required double longitude,
  }) {
    return _fetch('$latitude,$longitude', saveAsLocation: true);
  }

  @override
  Future<List<CitySuggestion>> searchCities(String query) async {
    final response = await _dio.get(
      endPoint: EndPoints.searchCities,
      query: {'q': query},
    );

    final data = response.data;
    if (data is! List) return [];

    return data
        .whereType<Map>()
        .map((e) => CitySuggestion.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  WeatherModel? getCachedLocationWeather({bool ignoreTtl = false}) =>
      _local.getCachedLocationWeather(ignoreTtl: ignoreTtl);

  @override
  WeatherModel? getCachedSearchWeather({bool ignoreTtl = false}) =>
      _local.getCachedSearchWeather(ignoreTtl: ignoreTtl);

  @override
  String? getLastLocationCity() => _local.getLastLocationCity();

  @override
  String? getLastSearchCity() => _local.getLastSearchCity();
}
