import 'package:equatable/equatable.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';

enum HomeStatus { initial, locating, loading, success, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.weather,
    this.errorMessage,
    this.isFromCache = false,
    this.isFromLocation = true,
  });

  final HomeStatus status;
  final WeatherModel? weather;
  final String? errorMessage;
  final bool isFromCache;
  final bool isFromLocation;

  bool get isBusy =>
      status == HomeStatus.locating || status == HomeStatus.loading;

  bool get showFailure => status == HomeStatus.failure && weather == null;

  HomeState copyWith({
    HomeStatus? status,
    WeatherModel? weather,
    String? errorMessage,
    bool? isFromCache,
    bool? isFromLocation,
    bool clearError = false,
    bool clearWeather = false,
  }) {
    return HomeState(
      status: status ?? this.status,
      weather: clearWeather ? null : (weather ?? this.weather),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isFromCache: isFromCache ?? this.isFromCache,
      isFromLocation: isFromLocation ?? this.isFromLocation,
    );
  }

  @override
  List<Object?> get props => [
        status,
        weather,
        errorMessage,
        isFromCache,
        isFromLocation,
      ];
}
