import 'package:flutter/material.dart' hide Route;
import 'package:go_router/go_router.dart';
import 'package:weather/features/home/presentation/view/screen/home_screen.dart';
import 'package:weather/features/splash/presentation/view/screen/splash_screen.dart';
import 'package:weather/features/weather/presentation/view/screen/weather_screen.dart';
import 'package:weather/routing/routes.dart';

class CustomRouter {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter _router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.splash.path,
    routes: [
      GoRoute(
        path: Routes.splash.path,
        name: Routes.splash.name,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: Routes.home.path,
        name: Routes.home.name,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: Routes.weather.path,
        name: Routes.weather.name,
        builder: (context, state) => const WeatherScreen(),
      ),
    ],
  );

  static GoRouter get router => _router;
}
