import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationData {
  final double latitude;
  final double longitude;
  final String locationName;

  LocationData({
    required this.latitude,
    required this.longitude,
    required this.locationName,
  });
}

class LocationService {
  // Default Jakarta coordinates as fallback
  static const double defaultLatitude = -6.2088;
  static const double defaultLongitude = 106.8456;
  static const String defaultLocationName = 'Jakarta';

  /// Get location from IP address using IP Adhan API (No permission required)
  static Future<LocationData> getLocationFromIP() async {
    try {
      final response = await http
          .get(Uri.parse('https://api.aladhan.com/v1/timingsByCity'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final coords = data['data']['meta'];

        double latitude = coords['latitude'] ?? defaultLatitude;
        double longitude = coords['longitude'] ?? defaultLongitude;

        // Get location name from coordinates
        String locationName = defaultLocationName;
        try {
          List<Placemark> placemarks =
              await placemarkFromCoordinates(latitude, longitude)
                  .timeout(const Duration(seconds: 5));

          if (placemarks.isNotEmpty) {
            Placemark place = placemarks.first;
            locationName = '${place.locality}, ${place.administrativeArea}';
          }
        } catch (e) {
          locationName = 'IP Location';
        }

        return LocationData(
          latitude: latitude,
          longitude: longitude,
          locationName: locationName,
        );
      }

      return LocationData(
        latitude: defaultLatitude,
        longitude: defaultLongitude,
        locationName: defaultLocationName,
      );
    } catch (e) {
      return LocationData(
        latitude: defaultLatitude,
        longitude: defaultLongitude,
        locationName: defaultLocationName,
      );
    }
  }

  /// Get precise location using GPS (Requires permission)
  /// Only used when configuring prayer times and kiblat
  static Future<LocationData?> getPreciseLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('⚠ Layanan lokasi tidak diaktifkan di perangkat');
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        print('ℹ Meminta akses lokasi...');
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        print('✗ Akses lokasi ditolak');
        if (permission == LocationPermission.deniedForever) {
          print('⚠ Akses lokasi ditolak selamanya. Buka pengaturan aplikasi untuk mengaktifkannya.');
        }
        return null;
      }

      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
          timeLimit: const Duration(seconds: 15),
        );
      } catch (e) {
        print('✗ Gagal mendapatkan posisi GPS: $e');
        return null;
      }

      // Get location name from coordinates
      String locationName = 'Lokasi Saat Ini';
      try {
        List<Placemark> placemarks =
            await placemarkFromCoordinates(position.latitude, position.longitude)
                .timeout(const Duration(seconds: 5));

        if (placemarks.isNotEmpty) {
          Placemark place = placemarks.first;
          locationName = '${place.locality}, ${place.administrativeArea}';
        }
      } catch (e) {
        locationName = 'Lokasi Saat Ini';
      }

      print('✓ Lokasi GPS ditemukan: $locationName (${position.latitude}, ${position.longitude})');
      
      return LocationData(
        latitude: position.latitude,
        longitude: position.longitude,
        locationName: locationName,
      );
    } catch (e) {
      print('✗ Error mendapatkan lokasi presisi: $e');
      return null;
    }
  }

  /// Get location from Google Maps Places (Manual selection)
  static Future<LocationData?> getLocationFromGooglePlaces({
    required double latitude,
    required double longitude,
  }) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(latitude, longitude)
              .timeout(const Duration(seconds: 5));

      String locationName = 'Selected Location';
      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        locationName = '${place.locality}, ${place.administrativeArea}';
      }

      return LocationData(
        latitude: latitude,
        longitude: longitude,
        locationName: locationName,
      );
    } catch (e) {
      return null;
    }
  }
}
