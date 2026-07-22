import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_floating_orbs.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_loading_indicator.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_logo.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_title.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_wave_background.dart';

class SplashMobileLayout extends StatelessWidget {
  const SplashMobileLayout({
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
    return Stack(
      fit: StackFit.expand,
      children: [
        SplashWaveBackground(animation: waveAnimation),
        SplashFloatingOrbs(animation: waveAnimation),
        SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              SplashLogo(
                scale: logoScale,
                opacity: logoOpacity,
                size: 120.w,
              ),
              SizedBox(height: 28.h),
              SplashTitle(
                opacity: titleOpacity,
                slide: titleSlide,
              ),
              const Spacer(flex: 4),
              SplashLoadingIndicator(opacity: loaderOpacity),
              SizedBox(height: 48.h),
            ],
          ),
        ),
      ],
    );
  }
}
