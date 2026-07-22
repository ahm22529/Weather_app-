import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:weather/core/di/service_locator.dart';
import 'package:weather/features/weather/domain/repos/weather_repo.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_cubit.dart';
import 'package:weather/features/weather/presentation/manager/cubit/weather_state.dart';
import 'package:weather/features/weather/presentation/view/widget/weather_body.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WeatherCubit(sl<WeatherRepo>()),
      child: BlocListener<WeatherCubit, WeatherState>(
        listenWhen: (previous, current) {
          return previous.status == WeatherStatus.loading &&
              current.status == WeatherStatus.success &&
              current.weather != null &&
              !current.isFromCache;
        },
        listener: (context, state) {
          context.pop(true);
        },
        child: const AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          child: Scaffold(
            body: WeatherBody(),
          ),
        ),
      ),
    );
  }
}
