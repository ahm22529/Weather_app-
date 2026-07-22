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

class HomeTabletLayout extends StatelessWidget {
  const HomeTabletLayout({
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
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 20.h),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Weather',
                          style: TextStyle(
                            color: mood.onSurface,
                            fontSize: 32,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      HomeMyLocationButton(
                        mood: mood,
                        isLoading: state.isBusy,
                        onTap: () =>
                            context.read<HomeCubit>().loadLocalWeather(),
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
                                padding: EdgeInsets.symmetric(vertical: 16.h),
                                child: HomeLocalWeatherCard(
                                  weather: state.weather!,
                                  mood: mood,
                                  large: true,
                                  isFromLocation: state.isFromLocation,
                                ),
                              )
                            : Center(
                                child:
                                    HomeStatusView(state: state, mood: mood),
                              ),
                  ),
                  HomeSearchCta(mood: mood),
                  SizedBox(height: 12.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
