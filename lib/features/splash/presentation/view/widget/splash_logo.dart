import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/utils/app_colors.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({
    super.key,
    required this.scale,
    required this.opacity,
    this.size,
  });

  final Animation<double> scale;
  final Animation<double> opacity;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final logoSize = size ?? 110.w;

    return FadeTransition(
      opacity: opacity,
      child: ScaleTransition(
        scale: scale,
        child: Container(
          width: logoSize,
          height: logoSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: [
              BoxShadow(
                color: AppColors.mainColor.withValues(alpha: 0.45),
                blurRadius: 28,
                spreadRadius: 4,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            Icons.wb_sunny_rounded,
            size: logoSize * 0.48,
            color: AppColors.whiteColor,
          ),
        ),
      ),
    );
  }
}
