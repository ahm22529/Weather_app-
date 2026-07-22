import 'package:get_it/get_it.dart';
import 'package:weather/core/network/api_services.dart';
import 'package:weather/core/services/location/location_service.dart';
import 'package:weather/features/weather/data/local/weather_local_data_source.dart';
import 'package:weather/features/weather/data/repos/weather_repo_impl.dart';
import 'package:weather/features/weather/domain/repos/weather_repo.dart';

final GetIt sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  sl.registerLazySingleton<DioImpl>(() => DioImpl());
  sl.registerLazySingleton<WeatherLocalDataSource>(
    () => WeatherLocalDataSource(),
  );
  sl.registerLazySingleton<WeatherRepo>(
    () => WeatherRepoImpl(
      dio: sl<DioImpl>(),
      local: sl<WeatherLocalDataSource>(),
    ),
  );
  sl.registerLazySingleton<LocationService>(() => LocationService());
}
