import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:weather/core/error/location_exception.dart';

class LocationResult {
  const LocationResult({
    required this.latitude,
    required this.longitude,
    this.cityName,
  });

  final double latitude;
  final double longitude;
  final String? cityName;

  String get weatherQuery {
    final city = cityName?.trim();
    if (city != null && city.isNotEmpty) return city;
    return '$latitude,$longitude';
  }
}

class LocationService {
  Future<bool> ensurePermission() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  Future<LocationResult> getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationException(
        code: 'location_disabled',
        message: 'Please enable location services.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw LocationException(
          code: 'location_denied',
          message: 'Location permission denied.',
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw LocationException(
        code: 'location_denied_forever',
        message:
            'Location permission permanently denied. Enable it from settings.',
      );
    }

    Position position;
    try {
      position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 20),
        ),
      );
    } catch (e) {
      final last = await Geolocator.getLastKnownPosition();
      if (last != null) {
        position = last;
      } else {
        throw LocationException(
          code: 'location_timeout',
          message: 'Could not get your current location. Try again.',
        );
      }
    }

    final cityName = await _resolveCityName(
      latitude: position.latitude,
      longitude: position.longitude,
    );

    if (kDebugMode) {
      debugPrint(
        'Location => ${position.latitude}, ${position.longitude}, city=$cityName',
      );
    }

    return LocationResult(
      latitude: position.latitude,
      longitude: position.longitude,
      cityName: cityName,
    );
  }

  Future<String?> _resolveCityName({
    required double latitude,
    required double longitude,
  }) async {
    try {
      final placemarks = await Geocoding().placemarkFromCoordinates(
        latitude,
        longitude,
      );
      if (placemarks.isEmpty) return null;

      final place = placemarks.first;
      final city = [
        place.locality,
        place.subAdministrativeArea,
        place.administrativeArea,
      ]
          .whereType<String>()
          .map((e) => e.trim())
          .firstWhere((e) => e.isNotEmpty, orElse: () => '');

      return city.isEmpty ? null : city;
    } catch (e) {
      if (kDebugMode) {
        debugPrint('Geocoding failed => $e');
      }
      return null;
    }
  }
}
