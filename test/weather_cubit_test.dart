import 'package:flutter_test/flutter_test.dart';
import 'package:weather/core/error/server_error.dart';
import 'package:weather/features/weather/data/models/city_suggestion.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/domain/repos/weather_repo.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_cubit.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_state.dart';

class _FakeWeatherRepo implements WeatherRepo {
  WeatherModel? weatherToReturn;
  Object? weatherError;
  List<CitySuggestion> suggestions = const [];
  Object? suggestionsError;

  @override
  Future<WeatherModel> getCurrentWeather(String city) async {
    if (weatherError != null) throw weatherError!;
    return weatherToReturn!;
  }

  @override
  Future<WeatherModel> getLocationWeather(String city) {
    throw UnimplementedError();
  }

  @override
  Future<WeatherModel> getWeatherByCoordinates({
    required double latitude,
    required double longitude,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<List<CitySuggestion>> searchCities(String query) async {
    if (suggestionsError != null) throw suggestionsError!;
    return suggestions;
  }

  @override
  WeatherModel? getCachedLocationWeather({bool ignoreTtl = false}) => null;

  @override
  WeatherModel? getCachedSearchWeather({bool ignoreTtl = false}) => null;

  @override
  String? getLastLocationCity() => null;

  @override
  String? getLastSearchCity() => null;
}

WeatherModel _sampleWeather() {
  return WeatherModel(
    cityName: 'Cairo',
    region: 'Cairo',
    country: 'Egypt',
    tempC: 30,
    feelsLikeC: 32,
    conditionText: 'Sunny',
    conditionIcon: '//cdn.weatherapi.com/weather/64x64/day/113.png',
    conditionCode: 1000,
    isDay: true,
    humidity: 40,
    windKph: 10,
    cloud: 5,
    uv: 6,
    localTime: '2026-07-22 22:00',
  );
}

void main() {
  late _FakeWeatherRepo repo;
  late WeatherCubit cubit;

  setUp(() {
    repo = _FakeWeatherRepo();
    cubit = WeatherCubit(repo);
  });

  tearDown(() async {
    await cubit.close();
  });

  test('searchWeather emits success', () async {
    repo.weatherToReturn = _sampleWeather();

    await cubit.searchWeather('Cairo');

    expect(cubit.state.status, WeatherStatus.success);
    expect(cubit.state.weather?.cityName, 'Cairo');
    expect(cubit.state.errorMessage, isNull);
  });

  test('searchWeather emits failure on empty city', () async {
    await cubit.searchWeather('  ');

    expect(cubit.state.status, WeatherStatus.failure);
    expect(cubit.state.errorMessage, 'Please enter a city name.');
  });

  test('searchWeather maps PrimaryServerException', () async {
    repo.weatherError = PrimaryServerException(
      code: 1006,
      error: 'not_found',
      message: 'No matching location found.',
    );

    await cubit.searchWeather('Xx');

    expect(cubit.state.status, WeatherStatus.failure);
    expect(cubit.state.errorMessage, 'No matching location found.');
  });

  test('suggestions error is surfaced', () async {
    repo.suggestionsError = PrimaryServerException(
      code: 100,
      error: 'offline',
      message: 'No internet connection.',
    );

    cubit.onSearchQueryChanged('ca');
    await Future<void>.delayed(const Duration(milliseconds: 400));

    expect(cubit.state.isSuggesting, isFalse);
    expect(cubit.state.suggestions, isEmpty);
    expect(cubit.state.suggestionsError, 'No internet connection.');
  });
}
