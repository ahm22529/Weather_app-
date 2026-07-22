class WeatherModel {
  WeatherModel({
    required this.cityName,
    required this.region,
    required this.country,
    required this.tempC,
    required this.feelsLikeC,
    required this.conditionText,
    required this.conditionIcon,
    required this.conditionCode,
    required this.isDay,
    required this.humidity,
    required this.windKph,
    required this.cloud,
    required this.uv,
    required this.localTime,
  });

  final String cityName;
  final String region;
  final String country;
  final double tempC;
  final double feelsLikeC;
  final String conditionText;
  final String conditionIcon;
  final int conditionCode;
  final bool isDay;
  final int humidity;
  final double windKph;
  final int cloud;
  final double uv;
  final String localTime;

  String get iconUrl {
    if (conditionIcon.startsWith('http')) return conditionIcon;
    return 'https:$conditionIcon';
  }

  static Map<String, dynamic> _asStringKeyedMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) {
      return value.map((key, val) => MapEntry(key.toString(), val));
    }
    return <String, dynamic>{};
  }

  factory WeatherModel.fromJson(Map json) {
    final location = _asStringKeyedMap(json['location']);
    final current = _asStringKeyedMap(json['current']);
    final condition = _asStringKeyedMap(current['condition']);

    return WeatherModel(
      cityName: location['name']?.toString() ?? '',
      region: location['region']?.toString() ?? '',
      country: location['country']?.toString() ?? '',
      tempC: (current['temp_c'] as num?)?.toDouble() ?? 0,
      feelsLikeC: (current['feelslike_c'] as num?)?.toDouble() ?? 0,
      conditionText: condition['text']?.toString() ?? '',
      conditionIcon: condition['icon']?.toString() ?? '',
      conditionCode: (condition['code'] as num?)?.toInt() ?? 1000,
      isDay: current['is_day'] == 1,
      humidity: (current['humidity'] as num?)?.toInt() ?? 0,
      windKph: (current['wind_kph'] as num?)?.toDouble() ?? 0,
      cloud: (current['cloud'] as num?)?.toInt() ?? 0,
      uv: (current['uv'] as num?)?.toDouble() ?? 0,
      localTime: location['localtime']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'location': {
        'name': cityName,
        'region': region,
        'country': country,
        'localtime': localTime,
      },
      'current': {
        'temp_c': tempC,
        'feelslike_c': feelsLikeC,
        'is_day': isDay ? 1 : 0,
        'humidity': humidity,
        'wind_kph': windKph,
        'cloud': cloud,
        'uv': uv,
        'condition': {
          'text': conditionText,
          'icon': conditionIcon,
          'code': conditionCode,
        },
      },
    };
  }
}
