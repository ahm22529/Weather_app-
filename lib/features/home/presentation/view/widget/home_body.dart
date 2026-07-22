import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather/core/utils/adaptive_ui.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_cubit.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_state.dart';
import 'package:weather/features/home/presentation/view/widget/home_desktop_layout.dart';
import 'package:weather/features/home/presentation/view/widget/home_mobile_layout.dart';
import 'package:weather/features/home/presentation/view/widget/home_tablet_layout.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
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
            key: ValueKey('${mood.type}_${state.status}'),
            child: AdaptiveUi(
              mobileLayout: (_) => HomeMobileLayout(
                mood: mood,
                state: state,
              ),
              tabletLayout: (_) => HomeTabletLayout(
                mood: mood,
                state: state,
              ),
              desktopLayout: (_) => HomeDesktopLayout(
                mood: mood,
                state: state,
              ),
            ),
          ),
        );
      },
    );
  }
}
