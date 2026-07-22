import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/component/custom_image_handler.dart';
import 'package:weather/core/utils/app_styles.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class WeatherHeroTemp extends StatelessWidget {
  const WeatherHeroTemp({
    super.key,
    required this.weather,
    required this.mood,
    this.large = false,
  });

  final WeatherModel weather;
  final WeatherMood mood;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final tempSize = large
        ? getResponsiveFontSize(context, fontSize: 96)
        : getResponsiveFontSize(context, fontSize: 84);
    final iconSize = large ? 110.0 : 96.0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: EdgeInsets.all(18.w),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.12),
            boxShadow: [
              BoxShadow(
                color: mood.glow.withValues(alpha: 0.35),
                blurRadius: 40,
                spreadRadius: 4,
              ),
            ],
          ),
          child: CustomImageHandler(
            weather.iconUrl,
            width: iconSize,
            height: iconSize,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          '${weather.tempC.round()}°',
          style: TextStyle(
            fontSize: tempSize,
            fontWeight: FontWeight.w200,
            color: mood.onSurface,
            height: 0.95,
            letterSpacing: -2,
          ),
        ),
        SizedBox(height: 6.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
          ),
          child: Text(
            weather.conditionText,
            style: TextStyle(
              fontSize: getResponsiveFontSize(context, fontSize: 15),
              fontWeight: FontWeight.w600,
              color: mood.onSurface,
            ),
          ),
        ),
        SizedBox(height: 14.h),
        Text(
          weather.cityName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: getResponsiveFontSize(context, fontSize: 30),
            fontWeight: FontWeight.w800,
            color: mood.onSurface,
          ),
        ),
        if (weather.country.isNotEmpty) ...[
          SizedBox(height: 4.h),
          Text(
            weather.country,
            style: TextStyle(
              fontSize: getResponsiveFontSize(context, fontSize: 14),
              color: mood.muted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ],
    );
  }
}
