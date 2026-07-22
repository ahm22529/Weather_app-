import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/utils/app_colors.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_loading_indicator.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_logo.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_title.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_wave_background.dart';

class SplashDesktopLayout extends StatelessWidget {
  const SplashDesktopLayout({
    super.key,
    required this.waveAnimation,
    required this.logoScale,
    required this.logoOpacity,
    required this.titleOpacity,
    required this.titleSlide,
    required this.loaderOpacity,
  });

  final Animation<double> waveAnimation;
  final Animation<double> logoScale;
  final Animation<double> logoOpacity;
  final Animation<double> titleOpacity;
  final Animation<Offset> titleSlide;
  final Animation<double> loaderOpacity;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Stack(
            fit: StackFit.expand,
            children: [
              SplashWaveBackground(animation: waveAnimation),
              Center(
                child: SplashLogo(
                  scale: logoScale,
                  opacity: logoOpacity,
                  size: 180,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 4,
          child: ColoredBox(
            color: const Color(0xFF0D2B4A),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 48.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SplashTitle(
                      opacity: titleOpacity,
                      slide: titleSlide,
                      large: true,
                    ),
                    SizedBox(height: 24.h),
                    FadeTransition(
                      opacity: titleOpacity,
                      child: Text(
                        'Live forecasts for any city —\nfast, clear, and offline-ready.',
                        style: TextStyle(
                          color: AppColors.whiteColor.withValues(alpha: 0.75),
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ),
                    SizedBox(height: 48.h),
                    SplashLoadingIndicator(opacity: loaderOpacity),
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
