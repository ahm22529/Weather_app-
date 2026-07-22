import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart' as ft;
import 'package:weather/core/utils/app_colors.dart';

class ToastManager {
  ToastManager._();

  static void success(String message) {
    _show(
      message: message,
      backgroundColor: AppColors.successColor,
    );
  }

  static void error(String message) {
    _show(
      message: message,
      backgroundColor: AppColors.errorColor,
      length: ft.Toast.LENGTH_LONG,
    );
  }

  static void info(String message) {
    _show(
      message: message,
      backgroundColor: AppColors.mainColor,
    );
  }

  static void custom(String message, {bool isError = false}) {
    _show(
      message: message,
      backgroundColor: isError ? AppColors.errorColor : AppColors.mainColor,
    );
  }

  static void _show({
    required String message,
    required Color backgroundColor,
    ft.Toast length = ft.Toast.LENGTH_SHORT,
  }) {
    ft.Fluttertoast.showToast(
      msg: message,
      toastLength: length,
      gravity: ft.ToastGravity.TOP,
      timeInSecForIosWeb: length == ft.Toast.LENGTH_LONG ? 3 : 2,
      backgroundColor: backgroundColor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}

class AppToast {
  static void success(String message) => ToastManager.success(message);
  static void error(String message) => ToastManager.error(message);
  static void info(String message) => ToastManager.info(message);
  static void custom(String message, {bool isError = false}) =>
      ToastManager.custom(message, isError: isError);
}
