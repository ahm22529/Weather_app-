import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_mood.dart';

class HomeMyLocationButton extends StatelessWidget {
  const HomeMyLocationButton({
    super.key,
    required this.mood,
    required this.isLoading,
    required this.onTap,
  });

  final WeatherMood mood;
  final bool isLoading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.14),
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: isLoading ? null : onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isLoading)
                SizedBox(
                  width: 16.w,
                  height: 16.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: mood.onSurface,
                  ),
                )
              else
                Icon(
                  Icons.my_location_rounded,
                  color: mood.accent,
                  size: 18.sp,
                ),
              SizedBox(width: 8.w),
              Text(
                isLoading ? 'Locating…' : 'My location',
                style: TextStyle(
                  color: mood.onSurface,
                  fontWeight: FontWeight.w700,
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
