class CitySuggestion {
  const CitySuggestion({
    required this.id,
    required this.name,
    required this.region,
    required this.country,
    required this.lat,
    required this.lon,
  });

  final int id;
  final String name;
  final String region;
  final String country;
  final double lat;
  final double lon;

  String get displayName {
    if (region.isEmpty) return '$name, $country';
    return '$name, $region, $country';
  }

  String get query => '$lat,$lon';

  factory CitySuggestion.fromJson(Map<String, dynamic> json) {
    return CitySuggestion(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name']?.toString() ?? '',
      region: json['region']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
      lat: (json['lat'] as num?)?.toDouble() ?? 0,
      lon: (json['lon'] as num?)?.toDouble() ?? 0,
    );
  }
}
