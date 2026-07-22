import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/core/utils/adaptive_ui.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_cubit.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_state.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_desktop_layout.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mobile_layout.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_tablet_layout.dart';

class WeatherBody extends StatelessWidget {
  const WeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherState>(
      builder: (context, state) {
        final weather = state.weather;
        final mood = weather == null
            ? WeatherMood.idle
            : WeatherMood.fromWeather(
                conditionCode: weather.conditionCode,
                conditionText: weather.conditionText,
                tempC: weather.tempC,
                isDay: weather.isDay,
              );

        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 600),
          child: KeyedSubtree(
            key: ValueKey(mood.type),
            child: AdaptiveUi(
              mobileLayout: (_) => WeatherMobileLayout(
                mood: mood,
                state: state,
                weather: weather,
              ),
              tabletLayout: (_) => WeatherTabletLayout(
                mood: mood,
                state: state,
                weather: weather,
              ),
              desktopLayout: (_) => WeatherDesktopLayout(
                mood: mood,
                state: state,
                weather: weather,
              ),
            ),
          ),
        );
      },
    );
  }
}
