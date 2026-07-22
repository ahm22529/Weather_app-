import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_floating_orbs.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_loading_indicator.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_logo.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_title.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_wave_background.dart';

class SplashTabletLayout extends StatelessWidget {
  const SplashTabletLayout({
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
        SplashWaveBackground(animation: waveAnimation, compact: true),
        SplashFloatingOrbs(animation: waveAnimation),
        SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SplashLogo(
                    scale: logoScale,
                    opacity: logoOpacity,
                    size: 140,
                  ),
                  SizedBox(height: 32.h),
                  SplashTitle(
                    opacity: titleOpacity,
                    slide: titleSlide,
                    large: true,
                  ),
                  SizedBox(height: 56.h),
                  SplashLoadingIndicator(opacity: loaderOpacity),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
