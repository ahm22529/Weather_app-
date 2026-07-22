import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/utils/app_colors.dart';

class SplashFloatingOrbs extends StatelessWidget {
  const SplashFloatingOrbs({
    super.key,
    required this.animation,
  });

  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final t = animation.value;
        return Stack(
          children: [
            _orb(
              left: 24.w + 10 * math.sin(t * 2 * math.pi),
              top: 80.h + 8 * math.cos(t * 2 * math.pi),
              size: 14.w,
              opacity: 0.35,
            ),
            _orb(
              right: 40.w + 12 * math.cos(t * 2 * math.pi),
              top: 140.h + 10 * math.sin(t * 2 * math.pi + 1),
              size: 22.w,
              opacity: 0.22,
            ),
            _orb(
              left: 60.w,
              bottom: 220.h + 14 * math.sin(t * 2 * math.pi + 2),
              size: 10.w,
              opacity: 0.40,
            ),
          ],
        );
      },
    );
  }

  Widget _orb({
    double? left,
    double? right,
    double? top,
    double? bottom,
    required double size,
    required double opacity,
  }) {
    return Positioned(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.whiteColor.withValues(alpha: opacity),
          boxShadow: [
            BoxShadow(
              color: AppColors.whiteColor.withValues(alpha: opacity * 0.6),
              blurRadius: 12,
            ),
          ],
        ),
      ),
    );
  }
}
