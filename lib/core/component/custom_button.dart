import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/component/custom_image_handler.dart';
import 'package:weather/core/utils/app_colors.dart';
import 'package:weather/core/utils/app_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.borderRadius = 50,
    this.backgroundColors,
    this.color = Colors.white,
    this.bordereColor = Colors.transparent,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w600,
    this.height,
    this.width,
    this.isDisabled = false,
    this.isLoading = false,
    this.icon,
  });

  final String text;
  final VoidCallback? onTap;
  final double? borderRadius;
  final List<Color>? backgroundColors;
  final Color? color;
  final Color? bordereColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final double? height;
  final double? width;
  final bool isDisabled;
  final bool isLoading;
  final String? icon;

  static const List<Color> defaultGradientColors = [AppColors.mainColor];

  @override
  Widget build(BuildContext context) {
    final disabled = isDisabled || isLoading;
    final borderColor =
        disabled ? AppColors.textInputBorderColor : bordereColor ?? AppColors.mainColor;

    final effectiveColors =
        disabled ? null : (backgroundColors ?? defaultGradientColors);

    final gradient = disabled
        ? null
        : (effectiveColors!.length > 1
            ? LinearGradient(colors: effectiveColors)
            : null);

    final backgroundColor = disabled
        ? AppColors.textInputBorderColor
        : (effectiveColors!.length == 1 ? effectiveColors.first : null);

    return GestureDetector(
      onTap: disabled ? null : onTap,
      child: Container(
        height: height ?? 56.h,
        width: width,
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: BoxDecoration(
          color: backgroundColor,
          gradient: gradient,
          borderRadius: BorderRadius.circular(borderRadius!),
          border: Border.all(color: borderColor),
        ),
        child: Center(
          child: isLoading
              ? SizedBox(
                  height: 24.h,
                  width: 24.w,
                  child: const CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white,
                  ),
                )
              : FittedBox(
                  child: icon != null
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomImageHandler(icon, width: 0.05.sw),
                            SizedBox(width: 8.w),
                            Text(
                              text,
                              style: AppStyles.f24600(context).copyWith(
                                color: color!,
                                fontSize: fontSize!,
                                fontWeight: fontWeight!,
                              ),
                            ),
                          ],
                        )
                      : Text(
                          text,
                          style: AppStyles.f24600(context).copyWith(
                            color: color!,
                            fontSize: fontSize!,
                            fontWeight: fontWeight!,
                          ),
                        ),
                ),
        ),
      ),
    );
  }
}
