import 'package:equatable/equatable.dart';
import 'package:weather/features/weather/data/models/city_suggestion.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';

enum WeatherStatus { initial, loading, success, failure }

class WeatherState extends Equatable {
  const WeatherState({
    this.status = WeatherStatus.initial,
    this.weather,
    this.errorMessage,
    this.isFromCache = false,
    this.suggestions = const [],
    this.isSuggesting = false,
    this.suggestionsError,
  });

  final WeatherStatus status;
  final WeatherModel? weather;
  final String? errorMessage;
  final bool isFromCache;
  final List<CitySuggestion> suggestions;
  final bool isSuggesting;
  final String? suggestionsError;

  WeatherState copyWith({
    WeatherStatus? status,
    WeatherModel? weather,
    String? errorMessage,
    bool? isFromCache,
    List<CitySuggestion>? suggestions,
    bool? isSuggesting,
    String? suggestionsError,
    bool clearError = false,
    bool clearSuggestions = false,
    bool clearSuggestionsError = false,
  }) {
    return WeatherState(
      status: status ?? this.status,
      weather: weather ?? this.weather,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isFromCache: isFromCache ?? this.isFromCache,
      suggestions:
          clearSuggestions ? const [] : (suggestions ?? this.suggestions),
      isSuggesting: isSuggesting ?? this.isSuggesting,
      suggestionsError: clearSuggestionsError
          ? null
          : (suggestionsError ?? this.suggestionsError),
    );
  }

  @override
  List<Object?> get props => [
        status,
        weather,
        errorMessage,
        isFromCache,
        suggestions,
        isSuggesting,
        suggestionsError,
      ];
}
