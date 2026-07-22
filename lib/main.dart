import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/core/di/service_locator.dart';
import 'package:weather/core/services/cache/hive_helper.dart';
import 'package:weather/core/utils/app_colors.dart';
import 'package:weather/routing/router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveHelper.init();
  await setupServiceLocator();

  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const WeatherApp(),
    ),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Weather App',
          debugShowCheckedModeBanner: false,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
            scaffoldBackgroundColor: AppColors.scaffoldBg,
            useMaterial3: true,
          ),
          routerConfig: CustomRouter.router,
        );
      },
    );
  }
}
