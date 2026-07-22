import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/utils/app_colors.dart';
import 'package:weather/core/utils/app_config.dart';

abstract class AppStyles {
  static TextStyle f12500 = TextStyle(
    color: AppColors.textDarkGreyColor,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
  );

  static TextStyle f14W400 = TextStyle(
    fontSize: 14.sp,
    color: AppColors.blackColor,
    fontWeight: FontWeight.w400,
  );

  static TextStyle f16W500 = TextStyle(
    fontSize: 16.sp,
    color: AppColors.blackColor,
    fontWeight: FontWeight.w500,
  );

  static TextStyle f18W600 = TextStyle(
    fontSize: 18.sp,
    color: AppColors.blackColor,
    fontWeight: FontWeight.w600,
  );

  static TextStyle f20W600 = TextStyle(
    fontSize: 20.sp,
    color: AppColors.blackColor,
    fontWeight: FontWeight.w600,
  );

  static TextStyle f24W700 = TextStyle(
    fontSize: 24.sp,
    color: AppColors.blackColor,
    fontWeight: FontWeight.w700,
  );

  static TextStyle f24600(BuildContext context) => TextStyle(
    color: AppColors.blackColor,
    fontSize: getResponsiveFontSize(context, fontSize: 24),
    fontWeight: FontWeight.w600,
  );

  static TextStyle cityName(BuildContext context) => TextStyle(
    color: AppColors.blackColor,
    fontSize: getResponsiveFontSize(context, fontSize: 28),
    fontWeight: FontWeight.w700,
  );

  static TextStyle temperature(BuildContext context) => TextStyle(
    color: AppColors.mainColor,
    fontSize: getResponsiveFontSize(context, fontSize: 48),
    fontWeight: FontWeight.w700,
  );

  static TextStyle weatherDesc(BuildContext context) => TextStyle(
    color: AppColors.textDarkGreyColor,
    fontSize: getResponsiveFontSize(context, fontSize: 16),
    fontWeight: FontWeight.w500,
  );
}

double getResponsiveFontSize(BuildContext context, {required double fontSize}) {
  final scaleFactor = getScaleFactor(context);
  final responsiveFontSize = fontSize * scaleFactor;
  final lowerLimit = fontSize * .8;
  final upperLimit = fontSize * 1.2;
  return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < SizeConfig.tablet) {
    return width / 550;
  } else if (width < SizeConfig.desktop) {
    return width / 1000;
  } else {
    return width / 1920;
  }
}
