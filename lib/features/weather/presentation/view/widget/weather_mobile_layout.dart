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

class WeatherMobileLayout extends StatelessWidget {
  const WeatherMobileLayout({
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),
              WeatherBackButton(mood: mood),
              SizedBox(height: 28.h),
              Text(
                'Find a city',
                style: TextStyle(
                  color: mood.onSurface,
                  fontSize: 34.sp,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Type 2+ letters — suggestions appear instantly',
                style: TextStyle(
                  color: mood.muted,
                  fontSize: 14.sp,
                  height: 1.4,
                ),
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
                  isLoading: state.isSuggesting && state.suggestions.isEmpty,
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
              if (!showSuggestions)
                _SuggestedCities(
                  mood: mood,
                  enabled: !isLoading,
                  onTap: cubit.searchWeather,
                ),
              SizedBox(height: 28.h),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuggestedCities extends StatelessWidget {
  const _SuggestedCities({
    required this.mood,
    required this.onTap,
    required this.enabled,
  });

  final WeatherMood mood;
  final ValueChanged<String> onTap;
  final bool enabled;

  static const cities = ['Cairo', 'Dubai', 'London', 'Paris', 'Riyadh'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Popular',
          style: TextStyle(
            color: mood.muted,
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: cities
              .map(
                (city) => GestureDetector(
                  onTap: enabled ? () => onTap(city) : null,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: Text(
                      city,
                      style: TextStyle(
                        color: mood.onSurface,
                        fontWeight: FontWeight.w600,
                        fontSize: 13.sp,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
