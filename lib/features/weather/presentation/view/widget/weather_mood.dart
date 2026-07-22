import 'package:flutter/material.dart';

enum WeatherMoodType {
  clear,
  hot,
  cloudy,
  mist,
  rain,
  storm,
  snow,
  night,
}

class WeatherMood {
  const WeatherMood({
    required this.type,
    required this.gradient,
    required this.accent,
    required this.surface,
    required this.onSurface,
    required this.muted,
    required this.glow,
  });

  final WeatherMoodType type;
  final LinearGradient gradient;
  final Color accent;
  final Color surface;
  final Color onSurface;
  final Color muted;
  final Color glow;

  static WeatherMood fromWeather({
    required int conditionCode,
    required String conditionText,
    required double tempC,
    required bool isDay,
  }) {
    if (!isDay) return _night;

    final text = conditionText.toLowerCase();

    if (_isStorm(conditionCode, text)) return _storm;
    if (_isSnow(conditionCode, text)) return _snow;
    if (_isRain(conditionCode, text)) return _rain;
    if (_isMist(conditionCode, text)) {
      return tempC >= 28 ? _warmMist : _mist;
    }
    if (_isCloudy(conditionCode, text)) return _cloudy;
    if (tempC >= 32) return _hot;
    if (tempC >= 28) return _warmClear;
    return _clear;
  }

  static bool _isStorm(int code, String text) {
    return text.contains('thunder') ||
        text.contains('storm') ||
        const {1087, 1273, 1276, 1279, 1282}.contains(code);
  }

  static bool _isSnow(int code, String text) {
    return text.contains('snow') ||
        text.contains('blizzard') ||
        text.contains('ice') ||
        text.contains('sleet') ||
        (code >= 1210 && code <= 1225) ||
        (code >= 1255 && code <= 1264);
  }

  static bool _isRain(int code, String text) {
    return text.contains('rain') ||
        text.contains('drizzle') ||
        text.contains('shower') ||
        (code >= 1150 && code <= 1201) ||
        (code >= 1240 && code <= 1246);
  }

  static bool _isMist(int code, String text) {
    return text.contains('mist') ||
        text.contains('fog') ||
        text.contains('haze') ||
        const {1030, 1135, 1147}.contains(code);
  }

  static bool _isCloudy(int code, String text) {
    return text.contains('cloud') ||
        text.contains('overcast') ||
        const {1003, 1006, 1009}.contains(code);
  }

  static const WeatherMood _clear = WeatherMood(
    type: WeatherMoodType.clear,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF0B4F8C), Color(0xFF2E8BC9), Color(0xFF7EC8F0), Color(0xFFD6F0FF)],
      stops: [0.0, 0.35, 0.7, 1.0],
    ),
    accent: Color(0xFFFFE082),
    surface: Color(0x28FFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFFFFD54F),
  );

  static const WeatherMood _warmClear = WeatherMood(
    type: WeatherMoodType.hot,
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF1565C0), Color(0xFF42A5F5), Color(0xFFFFCC80)],
    ),
    accent: Color(0xFFFFE082),
    surface: Color(0x28FFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFFFFB74D),
  );

  static const WeatherMood _hot = WeatherMood(
    type: WeatherMoodType.hot,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF8B1E00), Color(0xFFE65100), Color(0xFFFF8F00), Color(0xFFFFD54F)],
      stops: [0.0, 0.35, 0.7, 1.0],
    ),
    accent: Color(0xFFFFF59D),
    surface: Color(0x2EFFFFFF),
    onSurface: Colors.white,
    muted: Color(0xE6FFFFFF),
    glow: Color(0xFFFF6D00),
  );

  static const WeatherMood _cloudy = WeatherMood(
    type: WeatherMoodType.cloudy,
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF37474F), Color(0xFF607D8B), Color(0xFF90A4AE), Color(0xFFCFD8DC)],
    ),
    accent: Color(0xFFE3F2FD),
    surface: Color(0x2EFFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFFB0BEC5),
  );

  static const WeatherMood _mist = WeatherMood(
    type: WeatherMoodType.mist,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF1C2B3A), Color(0xFF3E5870), Color(0xFF7A9BB5), Color(0xFFB8C9D9)],
      stops: [0.0, 0.35, 0.7, 1.0],
    ),
    accent: Color(0xFFE8F4FC),
    surface: Color(0x33FFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFF90CAF9),
  );

  static const WeatherMood _warmMist = WeatherMood(
    type: WeatherMoodType.mist,
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF4A3728), Color(0xFF8D6E63), Color(0xFFBCAAA4), Color(0xFFEFEBE9)],
    ),
    accent: Color(0xFFFFE0B2),
    surface: Color(0x33FFFFFF),
    onSurface: Colors.white,
    muted: Color(0xE6FFFFFF),
    glow: Color(0xFFFFCC80),
  );

  static const WeatherMood _rain = WeatherMood(
    type: WeatherMoodType.rain,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF0D1B4C), Color(0xFF1A237E), Color(0xFF3949AB), Color(0xFF5C6BC0)],
    ),
    accent: Color(0xFF82B1FF),
    surface: Color(0x2EFFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFF448AFF),
  );

  static const WeatherMood _storm = WeatherMood(
    type: WeatherMoodType.storm,
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF050510), Color(0xFF12082A), Color(0xFF2A1659), Color(0xFF4527A0)],
    ),
    accent: Color(0xFFFFEE58),
    surface: Color(0x2EFFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFFFFD600),
  );

  static const WeatherMood _snow = WeatherMood(
    type: WeatherMoodType.snow,
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF1A237E), Color(0xFF5C6BC0), Color(0xFF9FA8DA), Color(0xFFE8EAF6)],
    ),
    accent: Colors.white,
    surface: Color(0x38FFFFFF),
    onSurface: Colors.white,
    muted: Color(0xE6FFFFFF),
    glow: Color(0xFFB3E5FC),
  );

  static const WeatherMood _night = WeatherMood(
    type: WeatherMoodType.night,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF050814), Color(0xFF121A3A), Color(0xFF1A237E), Color(0xFF303F9F)],
    ),
    accent: Color(0xFFFFF59D),
    surface: Color(0x2EFFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFF9FA8DA),
  );

  static const WeatherMood idle = WeatherMood(
    type: WeatherMoodType.clear,
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF061428), Color(0xFF0D3B66), Color(0xFF1B6CA8), Color(0xFF4FC3F7)],
    ),
    accent: Color(0xFFFFE082),
    surface: Color(0x28FFFFFF),
    onSurface: Colors.white,
    muted: Color(0xD9FFFFFF),
    glow: Color(0xFF29B6F6),
  );
}
