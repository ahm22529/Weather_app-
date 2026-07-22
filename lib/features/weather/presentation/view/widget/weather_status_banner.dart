import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class WeatherStatusBanner extends StatelessWidget {
  const WeatherStatusBanner({
    super.key,
    required this.message,
    required this.mood,
    this.isError = false,
  });

  final String message;
  final WeatherMood mood;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isError
            ? Colors.redAccent.withValues(alpha: 0.25)
            : mood.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isError
              ? Colors.redAccent.withValues(alpha: 0.5)
              : Colors.white.withValues(alpha: 0.2),
        ),
      ),
      child: Text(
        message,
        style: TextStyle(
          color: mood.onSurface,
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
