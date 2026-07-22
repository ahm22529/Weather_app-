import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:weather/core/component/app_failure_widget.dart';
import 'package:weather/core/utils/app_styles.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_cubit.dart';
import 'package:weather/features/home/presentation/manager/cubit/home_state.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_details_row.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_hero_temp.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';
import 'package:weather/routing/routes.dart';

class HomeLocalWeatherCard extends StatelessWidget {
  const HomeLocalWeatherCard({
    super.key,
    required this.weather,
    required this.mood,
    this.large = false,
    this.isFromLocation = true,
  });

  final WeatherModel weather;
  final WeatherMood mood;
  final bool large;
  final bool isFromLocation;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 7.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                isFromLocation
                    ? Icons.my_location_rounded
                    : Icons.search_rounded,
                color: mood.accent,
                size: 15.sp,
              ),
              SizedBox(width: 6.w),
              Text(
                isFromLocation ? 'Near you' : 'Searched city',
                style: TextStyle(
                  color: mood.onSurface,
                  fontSize: getResponsiveFontSize(context, fontSize: 12),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 18.h),
        WeatherHeroTemp(
          weather: weather,
          mood: mood,
          large: large,
        ),
        SizedBox(height: 28.h),
        WeatherDetailsRow(
          weather: weather,
          mood: mood,
          asGrid: true,
        ),
      ],
    );
  }
}

class HomeStatusView extends StatelessWidget {
  const HomeStatusView({
    super.key,
    required this.state,
    required this.mood,
  });

  final HomeState state;
  final WeatherMood mood;

  @override
  Widget build(BuildContext context) {
    if (state.isBusy) {
      return Column(
        children: [
          SizedBox(
            width: 30.w,
            height: 30.w,
            child: CircularProgressIndicator(
              strokeWidth: 2.6,
              color: mood.onSurface,
            ),
          ),
          SizedBox(height: 14.h),
          Text(
            state.status == HomeStatus.locating
                ? 'Detecting your location…'
                : 'Fetching local weather…',
            style: TextStyle(color: mood.muted, fontSize: 14.sp),
          ),
        ],
      );
    }

    if (state.showFailure) {
      return AppFailureWidget(
        message: state.errorMessage ??
            'No saved weather and no connection.',
        retryLabel: 'Use my location',
        onRetry: () => context.read<HomeCubit>().loadLocalWeather(),
      );
    }

    return const SizedBox.shrink();
  }
}

class HomeSearchCta extends StatelessWidget {
  const HomeSearchCta({
    super.key,
    required this.mood,
    this.fullWidth = true,
  });

  final WeatherMood mood;
  final bool fullWidth;

  Future<void> _openSearch(BuildContext context) async {
    final updated = await context.pushNamed<bool>(Routes.weather.name);
    if (updated == true && context.mounted) {
      context.read<HomeCubit>().applySearchedWeather();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : 260,
      height: 56.h,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(colors: [mood.accent, mood.glow]),
          boxShadow: [
            BoxShadow(
              color: mood.glow.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            onTap: () => _openSearch(context),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.search_rounded,
                    color: _foreground,
                    size: 20.sp,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    'Search another city',
                    style: TextStyle(
                      color: _foreground,
                      fontWeight: FontWeight.w700,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color get _foreground {
    return mood.type == WeatherMoodType.rain ||
            mood.type == WeatherMoodType.storm ||
            mood.type == WeatherMoodType.night
        ? Colors.white
        : const Color(0xFF1A1A1A);
  }
}
