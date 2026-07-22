import 'package:flutter/material.dart';
import 'package:weather/core/utils/adaptive_ui.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_desktop_layout.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_mobile_layout.dart';
import 'package:weather/features/splash/presentation/view/widget/splash_tablet_layout.dart';

class SplashBody extends StatelessWidget {
  const SplashBody({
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
    return AdaptiveUi(
      mobileLayout: (context) => SplashMobileLayout(
        waveAnimation: waveAnimation,
        logoScale: logoScale,
        logoOpacity: logoOpacity,
        titleOpacity: titleOpacity,
        titleSlide: titleSlide,
        loaderOpacity: loaderOpacity,
      ),
      tabletLayout: (context) => SplashTabletLayout(
        waveAnimation: waveAnimation,
        logoScale: logoScale,
        logoOpacity: logoOpacity,
        titleOpacity: titleOpacity,
        titleSlide: titleSlide,
        loaderOpacity: loaderOpacity,
      ),
      desktopLayout: (context) => SplashDesktopLayout(
        waveAnimation: waveAnimation,
        logoScale: logoScale,
        logoOpacity: logoOpacity,
        titleOpacity: titleOpacity,
        titleSlide: titleSlide,
        loaderOpacity: loaderOpacity,
      ),
    );
  }
}
