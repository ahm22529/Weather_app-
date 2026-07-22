import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/core/error/server_error.dart';
import 'package:weather/features/weather/data/models/city_suggestion.dart';
import 'package:weather/features/weather/domain/repos/weather_repo.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(this._repo) : super(const WeatherState());

  final WeatherRepo _repo;
  Timer? _suggestDebounce;
  int _suggestRequestId = 0;

  static const int minQueryLength = 2;

  void onSearchQueryChanged(String value) {
    final query = value.trim();
    _suggestDebounce?.cancel();

    if (query.length < minQueryLength) {
      emit(
        state.copyWith(
          isSuggesting: false,
          clearSuggestions: true,
          clearSuggestionsError: true,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        isSuggesting: true,
        clearSuggestionsError: true,
      ),
    );
    _suggestDebounce = Timer(
      const Duration(milliseconds: 350),
      () => _fetchSuggestions(query),
    );
  }

  Future<void> _fetchSuggestions(String query) async {
    final requestId = ++_suggestRequestId;
    try {
      final suggestions = await _repo.searchCities(query);
      if (isClosed || requestId != _suggestRequestId) return;
      emit(
        state.copyWith(
          suggestions: suggestions,
          isSuggesting: false,
          clearSuggestionsError: true,
        ),
      );
    } on PrimaryServerException catch (e) {
      if (isClosed || requestId != _suggestRequestId) return;
      emit(
        state.copyWith(
          isSuggesting: false,
          clearSuggestions: true,
          suggestionsError: e.message,
        ),
      );
    } catch (_) {
      if (isClosed || requestId != _suggestRequestId) return;
      emit(
        state.copyWith(
          isSuggesting: false,
          clearSuggestions: true,
          suggestionsError: 'Could not load suggestions.',
        ),
      );
    }
  }

  void clearSuggestions() {
    _suggestDebounce?.cancel();
    emit(
      state.copyWith(
        isSuggesting: false,
        clearSuggestions: true,
        clearSuggestionsError: true,
      ),
    );
  }

  Future<void> selectSuggestion(CitySuggestion suggestion) async {
    clearSuggestions();
    await searchWeather(suggestion.query);
  }

  Future<void> searchWeather(String city) async {
    final query = city.trim();
    if (query.isEmpty) {
      emit(
        state.copyWith(
          status: WeatherStatus.failure,
          errorMessage: 'Please enter a city name.',
        ),
      );
      return;
    }

    if (query.length < minQueryLength) {
      emit(
        state.copyWith(
          status: WeatherStatus.failure,
          errorMessage: 'Type at least $minQueryLength characters.',
        ),
      );
      return;
    }

    clearSuggestions();
    emit(state.copyWith(status: WeatherStatus.loading, clearError: true));

    try {
      final weather = await _repo.getCurrentWeather(query);
      emit(
        state.copyWith(
          status: WeatherStatus.success,
          weather: weather,
          isFromCache: false,
          clearError: true,
        ),
      );
    } on PrimaryServerException catch (e) {
      emit(
        state.copyWith(
          status: WeatherStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: WeatherStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _suggestDebounce?.cancel();
    return super.close();
  }
}
