import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class WeatherBackButton extends StatelessWidget {
  const WeatherBackButton({
    super.key,
    required this.mood,
  });

  final WeatherMood mood;

  @override
  Widget build(BuildContext context) {
    if (!context.canPop()) return const SizedBox.shrink();

    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton(
        onPressed: () => context.pop(),
        style: IconButton.styleFrom(
          backgroundColor: mood.surface,
          foregroundColor: mood.onSurface,
        ),
        icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18.sp),
      ),
    );
  }
}
