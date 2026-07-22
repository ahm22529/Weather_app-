import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_cubit.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_state.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_atmosphere_background.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_back_button.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_search_bar.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_status_banner.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_suggestions_list.dart';

class WeatherTabletLayout extends StatelessWidget {
  const WeatherTabletLayout({
    super.key,
    required this.mood,
    required this.state,
    this.weather,
  });

  final WeatherMood mood;
  final WeatherState state;
  final WeatherModel? weather;

  @override
  Widget build(BuildContext context) {
    final isLoading = state.status == WeatherStatus.loading;
    final cubit = context.read<WeatherCubit>();
    final showSuggestions = state.isSuggesting ||
        state.suggestions.isNotEmpty ||
        (state.suggestionsError?.isNotEmpty ?? false);

    return WeatherAtmosphereBackground(
      mood: mood,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WeatherBackButton(mood: mood),
                  SizedBox(height: 36.h),
                  Text(
                    'Find a city',
                    style: TextStyle(
                      color: mood.onSurface,
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Autocomplete with live city bounds from WeatherAPI',
                    style: TextStyle(color: mood.muted, fontSize: 15),
                  ),
                  SizedBox(height: 28.h),
                  WeatherSearchBar(
                    mood: mood,
                    isLoading: isLoading,
                    onQueryChanged: cubit.onSearchQueryChanged,
                    onSearch: cubit.searchWeather,
                  ),
                  if (showSuggestions)
                    WeatherSuggestionsList(
                      mood: mood,
                      suggestions: state.suggestions,
                      isLoading:
                          state.isSuggesting && state.suggestions.isEmpty,
                      errorMessage: state.suggestionsError,
                      onSelect: cubit.selectSuggestion,
                    ),
                  if (state.errorMessage != null) ...[
                    SizedBox(height: 14.h),
                    WeatherStatusBanner(
                      message: state.errorMessage!,
                      mood: mood,
                      isError: true,
                    ),
                  ],
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
