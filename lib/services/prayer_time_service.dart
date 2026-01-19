import 'dart:convert';
import 'location_service.dart';
import 'notification_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class PrayerTimeService {
  static final NotificationService _notificationService =
      NotificationService();

  // Map untuk menyimpan notifikasi ID untuk setiap sholat
  static const Map<String, int> _prayerNotificationIds = {
    'Fajr': 1,
    'Dhuhr': 2,
    'Asr': 3,
    'Maghrib': 4,
    'Isha': 5,
  };

  // Map metode hisab Aladhan API
  static const Map<int, String> _prayerMethods = {
    1: 'Karachi (University of Islamic Sciences)',
    2: 'ISNA (Islamic Society of North America)',
    3: 'MWL (Muslim World League)',
    4: 'Makkah (Umm Al-Qura University)',
    5: 'Egypt (General Authority of Islamic Affairs)',
    7: 'Kuwait',
    8: 'Qatar',
    9: 'Singapore (MUIS)',
    10: 'Tunisia',
    11: 'Turkey',
    12: 'Afghanistan',
    13: 'Oman',
    14: 'Morocco',
    15: 'Palestine',
    16: 'Indonesia (Dubai Experimental) ⭐',
  };

  // Method default untuk Indonesia - Using Method 11 (Turkey) yang paling sesuai perhitungan Kemenag Indonesia
  static const int _defaultPrayerMethod = 11; // Turkey - paling akurat sesuai jadwalsholat.org (Kemenag Indonesia resmi)

  // Extract city name from location name (e.g., "Kecamatan Sidareja, Jawa Tengah" -> "Sidareja")
  static String extractCityFromLocationName(String locationName) {
    // locationName format: "Kecamatan/Kabupaten XYZ, Jawa Tengah"
    // Extract the main city name (part before first comma)
    List<String> parts = locationName.split(',');
    if (parts.isNotEmpty) {
      String firstPart = parts[0].trim();
      // Remove "Kecamatan" or "Kabupaten" prefix
      firstPart = firstPart.replaceAll(RegExp(r'Kecamatan\s+'), '');
      firstPart = firstPart.replaceAll(RegExp(r'Kabupaten\s+'), '');
      return firstPart.trim();
    }
    return locationName;
  }

  // Fetch prayer times from Aladhan City-based API
  static Future<Map<String, String>> getPrayerTimesFromCityAPI(
    String cityName, {
    String country = 'ID',
    int? method,
  }) async {
    try {
      final now = DateTime.now();
      final dateString =
          '${now.day}-${now.month}-${now.year}'; // Format: day-month-year

      // Gunakan method dari parameter, atau ambil dari SharedPreferences, atau default
      int prayerMethod = method ?? _defaultPrayerMethod;
      
      try {
        final prefs = await SharedPreferences.getInstance();
        final savedMethod = prefs.getInt('prayer_method');
        if (savedMethod != null) {
          prayerMethod = savedMethod;
          print('📍 Using saved prayer method: $prayerMethod');
        }
      } catch (e) {
        print('⚠ Error reading prayer_method from prefs: $e');
      }

      // City-based API endpoint (more reliable for Indonesia)
      final url =
          'https://api.aladhan.com/v1/timingsByCity/$dateString?city=$cityName&country=$country&method=$prayerMethod';

      print('🔗 API Request (City): $url');

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      print('📡 API Response Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final timings = data['data']['timings'];

        print('📊 Raw API Timings: $timings');

        final result = <String, String>{
          'Subuh': (timings['Fajr'] as String?) ?? '05:24',
          'Dzuhur': (timings['Dhuhr'] as String?) ?? '12:18',
          'Ashar': (timings['Asr'] as String?) ?? '15:42',
          'Maghrib': (timings['Maghrib'] as String?) ?? '18:15',
          'Isya': (timings['Isha'] as String?) ?? '19:30',
        };

        print('✅ Prayer Times Extracted (City): $result');
        return result;
      }

      print('⚠ Failed to fetch prayer times from city API: ${response.statusCode}');
      print('📝 Response Body: ${response.body}');
      return _getDefaultPrayerTimes();
    } catch (e) {
      print('⚠ Error fetching prayer times from city API: $e');
      return _getDefaultPrayerTimes();
    }
  }

  // Legacy: Fetch prayer times from Adhan API based on coordinates
  static Future<Map<String, String>> getPrayerTimesFromAPI(
    double latitude,
    double longitude, {
    int? method,
  }) async {
    try {
      final now = DateTime.now();
      final dateString =
          '${now.day}-${now.month}-${now.year}'; // Format: day-month-year

      // Gunakan method dari parameter, atau ambil dari SharedPreferences, atau default
      int prayerMethod = method ?? _defaultPrayerMethod;
      
      try {
        final prefs = await SharedPreferences.getInstance();
        final savedMethod = prefs.getInt('prayer_method');
        if (savedMethod != null) {
          prayerMethod = savedMethod;
          print('📍 Using saved prayer method: $prayerMethod');
        }
      } catch (e) {
        print('⚠ Error reading prayer_method from prefs: $e');
      }

      // Coordinate-based API endpoint
      final url =
          'https://api.aladhan.com/v1/timings/$dateString?latitude=$latitude&longitude=$longitude&method=$prayerMethod';

      print('🔗 API Request (Coords): $url');

      final response = await http
          .get(Uri.parse(url))
          .timeout(const Duration(seconds: 10));

      print('📡 API Response Status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final timings = data['data']['timings'];

        print('📊 Raw API Timings: $timings');

        final result = <String, String>{
          'Subuh': (timings['Fajr'] as String?) ?? '05:24',
          'Dzuhur': (timings['Dhuhr'] as String?) ?? '12:18',
          'Ashar': (timings['Asr'] as String?) ?? '15:42',
          'Maghrib': (timings['Maghrib'] as String?) ?? '18:15',
          'Isya': (timings['Isha'] as String?) ?? '19:30',
        };

        print('✅ Prayer Times Extracted (Coords): $result');
        return result;
      }

      print('⚠ Failed to fetch prayer times: ${response.statusCode}');
      print('📝 Response Body: ${response.body}');
      return _getDefaultPrayerTimes();
    } catch (e) {
      print('⚠ Error fetching prayer times: $e');
      return _getDefaultPrayerTimes();
    }
  }

  // Default prayer times (fallback)
  static Map<String, String> _getDefaultPrayerTimes() {
    return {
      'Subuh': '05:24',
      'Dzuhur': '12:18',
      'Ashar': '15:42',
      'Maghrib': '18:15',
      'Isya': '19:30',
    };
  }

  // Get precise GPS location for dashboard request
  static Future<LocationData?> getPreciseLocation() async {
    return await LocationService.getPreciseLocation();
  }

  // Get current location for prayer time calculation
  static Future<LocationData> getLocationForPrayerTime({
    bool requestPrecise = false,
  }) async {
    if (requestPrecise) {
      // Request precise GPS location
      final preciseLocation = await LocationService.getPreciseLocation();
      if (preciseLocation != null) {
        return preciseLocation;
      }
    }

    // Fallback to IP-based location
    return await LocationService.getLocationFromIP();
  }

  // Get prayer times - prioritizes coordinate-based API untuk akurasi maksimal
  static Future<Map<String, String>> getPrayerTimesForCurrentLocation() async {
    try {
      // PERTAMA: Coba get lokasi GPS presisi
      final preciseLocation = await LocationService.getPreciseLocation();
      
      if (preciseLocation != null) {
        print('📍 Menggunakan lokasi GPS presisi: ${preciseLocation.locationName}');
        print('   Koordinat: ${preciseLocation.latitude}, ${preciseLocation.longitude}');
        
        // Gunakan coordinate-based API dengan lokasi presisi
        return await getPrayerTimesFromAPI(
          preciseLocation.latitude,
          preciseLocation.longitude,
        );
      }

      // KEDUA: Jika GPS gagal, fallback ke IP location
      print('⚠ GPS tidak tersedia, menggunakan lokasi IP...');
      final ipLocation = await LocationService.getLocationFromIP();
      print('📍 Menggunakan lokasi IP: ${ipLocation.locationName}');
      print('   Koordinat: ${ipLocation.latitude}, ${ipLocation.longitude}');
      
      return await getPrayerTimesFromAPI(
        ipLocation.latitude,
        ipLocation.longitude,
      );
    } catch (e) {
      print('✗ Error mendapatkan prayer times: $e');
      return _getDefaultPrayerTimes();
    }
  }

  // Menjadwalkan semua pengingat sholat dengan error handling lengkap
  static Future<void> scheduleDailyReminders() async {
    try {
      // Check if reminders should be scheduled
      final prefs = await SharedPreferences.getInstance();
      final notificationsEnabled = prefs.getBool('notifications_enabled') ?? true;
      final prayerRemindersEnabled =
          prefs.getBool('prayer_reminders_enabled') ?? true;

      if (!notificationsEnabled || !prayerRemindersEnabled) {
        print('⚠ Prayer reminders disabled - skipping schedule');
        return;
      }

      print('📅 Starting to schedule daily prayer reminders...');

      // HANYA gunakan GPS location - tanpa fallback ke IP
      final preciseLocation = await LocationService.getPreciseLocation();
      
      if (preciseLocation == null) {
        print('⚠ Tidak ada lokasi GPS - menunggu user meminta akses lokasi');
        return; // Jangan jadwalkan sampai user memberikan lokasi GPS
      }

      print('📍 Menggunakan lokasi: ${preciseLocation.locationName}');

      // Get prayer times for current location
      final prayerTimes = await getPrayerTimesFromAPI(
        preciseLocation.latitude,
        preciseLocation.longitude,
      );

      final now = DateTime.now();
      int scheduledCount = 0;

      for (final entry in prayerTimes.entries) {
        final prayerName = entry.key;
        final timeString = entry.value; // Format: "HH:mm"

        try {
          // Parse waktu sholat
          final timeParts = timeString.split(':');
          final hour = int.parse(timeParts[0]);
          final minute = int.parse(timeParts[1]);

          // Buat DateTime untuk jadwal sholat hari ini
          DateTime prayerTime =
              DateTime(now.year, now.month, now.day, hour, minute);

          // Jika waktu sholat sudah lewat hari ini, jadwalkan untuk besok
          if (prayerTime.isBefore(now)) {
            prayerTime = prayerTime.add(const Duration(days: 1));
          }

          // Jadwalkan pengingat 10 menit sebelum waktu sholat
          await _notificationService.schedulePrayerReminder(
            prayerName: prayerName,
            scheduledTime: prayerTime,
            notificationId: _prayerNotificationIds[prayerName] ?? 0,
          );
          scheduledCount++;
        } catch (e) {
          print('✗ Error scheduling $prayerName: $e');
        }
      }
      
      print('✓ Successfully scheduled $scheduledCount prayer reminders');
    } catch (e) {
      print('✗ Error in scheduleDailyReminders: $e');
      rethrow;
    }
  }

  // Menampilkan notifikasi langsung untuk testing
  static Future<void> showTestNotification(String prayerName) async {
    try {
      await _notificationService.showNotification(
        title: 'Pengingat Sholat $prayerName',
        body: 'Waktu sholat $prayerName akan dimulai dalam 10 menit',
        payload: prayerName,
      );
      print('✓ Test notification shown for $prayerName');
    } catch (e) {
      print('✗ Error showing test notification: $e');
    }
  }

  // Membatalkan semua pengingat
  static Future<void> cancelAllReminders() async {
    try {
      for (int i = 1; i <= 5; i++) {
        await _notificationService.cancelNotification(i);
      }
      print('✓ All prayer reminders cancelled');
    } catch (e) {
      print('✗ Error cancelling reminders: $e');
    }
  }

  // Dapatkan daftar metode hisab yang tersedia
  static Map<int, String> getAvailableMethods() {
    return _prayerMethods;
  }

  // Simpan pilihan metode hisab dari user
  static Future<void> setPrayerMethod(int methodId) async {
    try {
      if (!_prayerMethods.containsKey(methodId)) {
        throw ArgumentError('Invalid prayer method ID: $methodId');
      }
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('prayer_method', methodId);
      print('✓ Prayer method changed to: ${_prayerMethods[methodId]} (Method $methodId)');
    } catch (e) {
      print('✗ Error setting prayer method: $e');
      rethrow;
    }
  }

  // Dapatkan metode hisab yang sedang digunakan
  static Future<int> getCurrentPrayerMethod() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedMethod = prefs.getInt('prayer_method');
      return savedMethod ?? _defaultPrayerMethod;
    } catch (e) {
      print('⚠ Error getting current prayer method: $e');
      return _defaultPrayerMethod;
    }
  }
}