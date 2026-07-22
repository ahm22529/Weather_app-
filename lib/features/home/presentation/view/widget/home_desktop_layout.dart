import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/component/app_failure_widget.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_cubit.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_state.dart';
import 'package:weather/features/home/presentation/view/widget/home_local_weather_card.dart';
import 'package:weather/features/home/presentation/view/widget/home_my_location_button.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_atmosphere_background.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_hero_temp.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_status_banner.dart';

class HomeDesktopLayout extends StatelessWidget {
  const HomeDesktopLayout({
    super.key,
    required this.mood,
    required this.state,
  });

  final WeatherMood mood;
  final HomeState state;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: WeatherAtmosphereBackground(
            mood: mood,
            child: Center(
              child: state.showFailure
                  ? AppFailureWidget(
                      message: state.errorMessage ??
                          'No saved weather and no connection.',
                      retryLabel: 'Use my location',
                      onRetry: () =>
                          context.read<HomeCubit>().loadLocalWeather(),
                    )
                  : state.weather != null
                      ? WeatherHeroTemp(
                          weather: state.weather!,
                          mood: mood,
                          large: true,
                        )
                      : HomeStatusView(state: state, mood: mood),
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: ColoredBox(
            color: const Color(0xFF07111D),
            child: SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            state.isFromLocation
                                ? 'Near you'
                                : 'Searched city',
                            style: TextStyle(
                              color: mood.onSurface,
                              fontSize: 28,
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
                    SizedBox(height: 8.h),
                    Text(
                      'Sky mood adapts with every condition',
                      style: TextStyle(color: mood.muted, fontSize: 14),
                    ),
                    SizedBox(height: 20.h),
                    if (state.isFromCache && state.weather != null) ...[
                      WeatherStatusBanner(
                        message: state.errorMessage ??
                            'Showing last saved weather (offline)',
                        mood: mood,
                      ),
                      SizedBox(height: 14.h),
                    ],
                    if (state.weather != null)
                      Expanded(
                        child: SingleChildScrollView(
                          child: HomeLocalWeatherCard(
                            weather: state.weather!,
                            mood: mood,
                            large: true,
                            isFromLocation: state.isFromLocation,
                          ),
                        ),
                      )
                    else
                      const Spacer(),
                    HomeSearchCta(mood: mood, fullWidth: false),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
