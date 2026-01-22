import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/location_service.dart';

class LocationProvider extends ChangeNotifier {
  late SharedPreferences _prefs;
  LocationData? _currentLocation;
  bool _isLoading = true;
  String? _error;

  LocationProvider() {
    _initialize();
  }

  LocationData? get currentLocation => _currentLocation;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> _initialize() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      // Load saved location from preferences if it exists
      await _loadSavedLocation();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadSavedLocation() async {
    try {
      final latitude = _prefs.getDouble('latitude');
      final longitude = _prefs.getDouble('longitude');
      final locationName = _prefs.getString('location_name');

      if (latitude != null && longitude != null && locationName != null) {
        _currentLocation = LocationData(
          latitude: latitude,
          longitude: longitude,
          locationName: locationName,
        );
        print(
            '✓ Saved location loaded: $locationName ($latitude, $longitude)');
      }
    } catch (e) {
      print('⚠ Error loading saved location: $e');
    }
  }

  Future<void> loadLocation() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // HANYA request GPS location langsung (tanpa fallback IP)
      LocationData? preciseLocation =
          await LocationService.getPreciseLocation();

      if (preciseLocation != null) {
        _currentLocation = preciseLocation;
        // Save to preferences
        await _prefs.setDouble('latitude', preciseLocation.latitude);
        await _prefs.setDouble('longitude', preciseLocation.longitude);
        await _prefs.setString(
            'location_name', preciseLocation.locationName);
        print(
            '✓ Lokasi GPS ditemukan: ${preciseLocation.locationName} (${preciseLocation.latitude}, ${preciseLocation.longitude})');
      } else {
        // Tidak ada fallback - beri tahu user bahwa GPS gagal
        _error = 'Gagal mendapatkan lokasi GPS. Cek izin lokasi atau aktifkan GPS.';
        print('✗ GPS location tidak tersedia: $_error');
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      print('✗ Error loading location: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshLocation() async {
    await loadLocation();
  }

  // Set current location directly
  Future<void> setCurrentLocation(LocationData location) async {
    try {
      _currentLocation = location;
      await _prefs.setDouble('latitude', location.latitude);
      await _prefs.setDouble('longitude', location.longitude);
      await _prefs.setString('location_name', location.locationName);
      notifyListeners();
    } catch (e) {
      print('Error setting location: $e');
    }
  }

  // Get saved location from preferences
  LocationData? getSavedLocation() {
    try {
      final lat = _prefs.getDouble('latitude');
      final lon = _prefs.getDouble('longitude');
      final name = _prefs.getString('location_name');

      if (lat != null && lon != null && name != null) {
        return LocationData(
          latitude: lat,
          longitude: lon,
          locationName: name,
        );
      }
    } catch (e) {
      print('Error getting saved location: $e');
    }
    return null;
  }
}
