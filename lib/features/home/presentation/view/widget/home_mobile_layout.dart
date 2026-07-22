import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/component/app_failure_widget.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_cubit.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_state.dart';
import 'package:weather/features/home/presentation/view/widget/home_local_weather_card.dart';
import 'package:weather/features/home/presentation/view/widget/home_my_location_button.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_atmosphere_background.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_status_banner.dart';

class HomeMobileLayout extends StatelessWidget {
  const HomeMobileLayout({
    super.key,
    required this.mood,
    required this.state,
  });

  final WeatherMood mood;
  final HomeState state;

  @override
  Widget build(BuildContext context) {
    return WeatherAtmosphereBackground(
      mood: mood,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 8.h),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Weather',
                      style: TextStyle(
                        color: mood.onSurface,
                        fontSize: 28.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  HomeMyLocationButton(
                    mood: mood,
                    isLoading: state.isBusy,
                    onTap: () => context.read<HomeCubit>().loadLocalWeather(),
                  ),
                ],
              ),
              if (state.isFromCache && state.weather != null) ...[
                SizedBox(height: 10.h),
                WeatherStatusBanner(
                  message: state.errorMessage ??
                      'Showing last saved weather (offline)',
                  mood: mood,
                ),
              ],
              if (state.errorMessage != null &&
                  state.weather != null &&
                  !state.isFromCache) ...[
                SizedBox(height: 10.h),
                WeatherStatusBanner(
                  message: state.errorMessage!,
                  mood: mood,
                  isError: true,
                ),
              ],
              Expanded(
                child: state.showFailure
                    ? AppFailureWidget(
                        message: state.errorMessage ??
                            'No saved weather and no connection.',
                        retryLabel: 'Use my location',
                        onRetry: () =>
                            context.read<HomeCubit>().loadLocalWeather(),
                      )
                    : state.weather != null
                        ? SingleChildScrollView(
                            padding: EdgeInsets.only(top: 12.h, bottom: 12.h),
                            child: HomeLocalWeatherCard(
                              weather: state.weather!,
                              mood: mood,
                              isFromLocation: state.isFromLocation,
                            ),
                          )
                        : Center(
                            child: HomeStatusView(state: state, mood: mood),
                          ),
              ),
              HomeSearchCta(mood: mood),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
