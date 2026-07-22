import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/utils/app_colors.dart';
import 'package:weather/core/utils/app_styles.dart';

class SplashTitle extends StatelessWidget {
  const SplashTitle({
    super.key,
    required this.opacity,
    required this.slide,
    this.large = false,
  });

  final Animation<double> opacity;
  final Animation<Offset> slide;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: opacity,
      child: SlideTransition(
        position: slide,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Weather',
              style: AppStyles.cityName(context).copyWith(
                color: AppColors.whiteColor,
                fontSize: large
                    ? getResponsiveFontSize(context, fontSize: 42)
                    : getResponsiveFontSize(context, fontSize: 34),
                letterSpacing: 1.2,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Know the sky before you go',
              textAlign: TextAlign.center,
              style: AppStyles.weatherDesc(context).copyWith(
                color: AppColors.whiteColor.withValues(alpha: 0.85),
                fontSize: large
                    ? getResponsiveFontSize(context, fontSize: 16)
                    : getResponsiveFontSize(context, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
