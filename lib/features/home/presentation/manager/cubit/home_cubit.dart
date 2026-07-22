import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/core/error/location_exception.dart';
import 'package:weather/core/error/server_error.dart';
import 'package:weather/core/services/location/location_service.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_state.dart';
import 'package:weather/features/weather/domain/repos/weather_repo.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required WeatherRepo weatherRepo,
    required LocationService locationService,
  })  : _weatherRepo = weatherRepo,
        _locationService = locationService,
        super(const HomeState()) {
    _bootstrap();
  }

  final WeatherRepo _weatherRepo;
  final LocationService _locationService;

  Future<void> _bootstrap() async {
    final cachedLocation = _weatherRepo.getCachedLocationWeather();
    if (cachedLocation != null) {
      emit(
        state.copyWith(
          status: HomeStatus.success,
          weather: cachedLocation,
          isFromCache: true,
          isFromLocation: true,
        ),
      );
    }

    await loadLocalWeather();
  }

  void applySearchedWeather() {
    final cachedSearch = _weatherRepo.getCachedSearchWeather(ignoreTtl: true);
    if (cachedSearch == null) return;

    emit(
      state.copyWith(
        status: HomeStatus.success,
        weather: cachedSearch,
        isFromCache: false,
        isFromLocation: false,
        clearError: true,
      ),
    );
  }

  Future<void> loadLocalWeather() async {
    emit(
      state.copyWith(
        status: HomeStatus.locating,
        clearError: true,
      ),
    );

    try {
      final location = await _locationService.getCurrentLocation();
      emit(state.copyWith(status: HomeStatus.loading));

      if (kDebugMode) {
        debugPrint('Weather query => ${location.weatherQuery}');
      }

      final weather = await _weatherRepo.getLocationWeather(
        location.weatherQuery,
      );

      emit(
        state.copyWith(
          status: HomeStatus.success,
          weather: weather,
          isFromCache: false,
          isFromLocation: true,
          clearError: true,
        ),
      );
    } on LocationException catch (e) {
      _emitLocationFallbackOrFailure(e.message, isOffline: false);
    } on PrimaryServerException catch (e) {
      _emitLocationFallbackOrFailure(
        e.message,
        isOffline: _looksOffline(e.message),
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint('loadLocalWeather error => $e');
      }
      _emitLocationFallbackOrFailure(
        e.toString(),
        isOffline: false,
      );
    }
  }

  bool _looksOffline(String message) {
    final lower = message.toLowerCase();
    return lower.contains('internet') ||
        lower.contains('connection') ||
        lower.contains('offline') ||
        lower.contains('network');
  }

  void _emitLocationFallbackOrFailure(
    String message, {
    required bool isOffline,
  }) {
    final cachedLocation =
        _weatherRepo.getCachedLocationWeather(ignoreTtl: true);

    if (cachedLocation != null) {
      emit(
        state.copyWith(
          status: HomeStatus.success,
          weather: cachedLocation,
          isFromCache: true,
          isFromLocation: true,
          errorMessage: isOffline
              ? 'Offline — showing last location weather'
              : message,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        status: HomeStatus.failure,
        clearWeather: true,
        isFromCache: false,
        isFromLocation: true,
        errorMessage: message,
      ),
    );
  }
}
