import 'package:hive_flutter/hive_flutter.dart';

class HiveHelper {
  HiveHelper._();

  static const String appBox = 'app_box';
  static const String weatherBox = 'weather_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Future.wait([
      Hive.openBox(appBox),
      Hive.openBox(weatherBox),
    ]);
  }

  static Box get app => Hive.box(appBox);

  static Box get weather => Hive.box(weatherBox);

  static Future<void> put(String boxName, String key, dynamic value) async {
    await Hive.box(boxName).put(key, value);
  }

  static dynamic get(String boxName, String key, {dynamic defaultValue}) {
    return Hive.box(boxName).get(key, defaultValue: defaultValue);
  }

  static Future<void> delete(String boxName, String key) async {
    await Hive.box(boxName).delete(key);
  }

  static Future<void> clear(String boxName) async {
    await Hive.box(boxName).clear();
  }
}
