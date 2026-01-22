import 'package:flutter/material.dart';
import 'dart:async';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/simple_nav.dart';
import '../widgets/sholat_card.dart';
import '../providers/settings_provider.dart';
import '../providers/location_provider.dart';
import '../services/prayer_time_service.dart';
import '../extensions/localization_extension.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late String _currentTime;
  late String _currentDate;
  late String _hijriDate;
  late Timer _timer;
  String _currentLocation = '';
  Map<String, String> _prayerTimes = {};
  bool _isLoadingPrayerTimes = true;
  bool _initStateCompleted = false;
  // ====== DEBUG FLAG ======

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Force rebuild ketika locale berubah (saat user ganti bahasa)
    // Hanya lakukan setState setelah initState() selesai
    if (_initStateCompleted) {
      setState(() {
        // Recalculate Hijri date when language changes
        final now = DateTime.now();
        _hijriDate = _calculateHijriDate(now);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _currentLocation = 'Loading...';
    _currentTime = 'Loading...';
    _currentDate = 'Loading...';
    _hijriDate = 'Loading...';
    _initStateCompleted = true; // Set SETELAH super.initState() selesai
    
    // Schedule first update after frame to ensure context is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateTime();
      _loadSavedPrayerTimes();
    });
    
    // Update time every second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) _updateTime();
    });
  }

  // Load prayer times from saved location
  Future<void> _loadSavedPrayerTimes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final latitude = prefs.getDouble('latitude');
      final longitude = prefs.getDouble('longitude');
      final locationName = prefs.getString('location_name');

      if (latitude != null && longitude != null && locationName != null && mounted) {
        // Found saved location
        setState(() => _currentLocation = locationName);
        
        print('📍 Loading prayer times for saved location: $locationName ($latitude, $longitude)');
        
        // Fetch prayer times using saved coordinates
        final times = await PrayerTimeService.getPrayerTimesFromAPI(
          latitude,
          longitude,
        );

        if (mounted) {
          setState(() {
            _prayerTimes = times;
            _isLoadingPrayerTimes = false;
          });
          print('✅ Prayer times loaded from saved location: $_prayerTimes');
        }
      } else {
        // No saved location found
        if (mounted) {
          setState(() {
            _currentLocation = context.l10n.noLocationSet;
            _isLoadingPrayerTimes = false;
          });
        }
      }
    } catch (e) {
      print('⚠ Error loading saved prayer times: $e');
      if (mounted) {
        setState(() => _isLoadingPrayerTimes = false);
      }
    }
  }

  void _updateTime() {
    if (!mounted) return;
    final now = DateTime.now();
    setState(() {
      _currentTime =
          '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
      
      // Format tanggal Gregorian dengan localization
      try {
        final dayName = context.l10n.getDayName(now.weekday);
        final monthName = context.l10n.getMonthName(now.month);
        _currentDate = '$dayName, ${now.day} $monthName ${now.year}';
      } catch (e) {
        // Fallback jika context tidak ready
        _currentDate = '${now.day}/${now.month}/${now.year}';
      }
      
      // Hitung tanggal Hijriah
      _hijriDate = _calculateHijriDate(now);
    });
  }

  String _calculateHijriDate(DateTime gregorian) {
    // Algoritma konversi Gregorian ke Hijriah
    int g = gregorian.year;
    int m = gregorian.month;
    int d = gregorian.day;

    double jd = (1461 * (g + 4800 + (m - 14) ~/ 12)) ~/ 4 +
        (367 * (m - 2 - 12 * ((m - 14) ~/ 12))) ~/ 12 -
        (3 * ((g + 4900 + (m - 14) ~/ 12) ~/ 100)) ~/ 4 +
        d -
        32045;

    double l = jd + 1948440 + 0.5;
    double n = (l / 10631).floor().toDouble();
    double j = l % 10631;
    double k = (j / 354.36667).floor().toDouble();
    if (k > 11) {
      k = 11;
    }
    int hijriYear = (30 * n + k + 1).toInt();
    int hijriMonth = (((j % 354.36667) / 29.5306).floor() + 1).toInt();
    int hijriDay = (j % 29.5306).floor().toInt() + 1;

    final hijriMonthNames = [
      context.l10n.hijriMonthMuharram,
      context.l10n.hijriMonthSafar,
      context.l10n.hijriMonthRabiul,
      context.l10n.hijriMonthRabiulAkhir,
      context.l10n.hijriMonthJumadilAwwal,
      context.l10n.hijriMonthJumadilAkhir,
      context.l10n.hijriMonthRajab,
      context.l10n.hijriMonthSyaban,
      context.l10n.hijriMonthRamadhan,
      context.l10n.hijriMonthSyawal,
      context.l10n.hijriMonthDzulQaidah,
      context.l10n.hijriMonthDzulHijjah
    ];

    return '$hijriDay ${hijriMonthNames[hijriMonth - 1]} $hijriYear H';
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Future<void> _requestLocationAndRefresh() async {
    try {
      // Show loading
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.requestingGPSAccess),
          duration: const Duration(seconds: 2),
        ),
      );

      // Request precise GPS location ONLY (tidak ada fallback ke IP)
      final preciseLocation = await PrayerTimeService.getPreciseLocation();

      if (preciseLocation != null && mounted) {
        // Lokasi berhasil didapat
        setState(() => _currentLocation = preciseLocation.locationName);
        
        print('🎯 Getting prayer times for location: ${preciseLocation.locationName} (${preciseLocation.latitude}, ${preciseLocation.longitude})');
        
        // Fetch prayer times menggunakan coordinate-based API (lebih akurat dari city-based)
        // Method 16 (Indonesia Dubai Experimental) dipilih untuk akurasi maksimal
        final times = await PrayerTimeService.getPrayerTimesFromAPI(
          preciseLocation.latitude,
          preciseLocation.longitude,
        );

        print('📋 Prayer times received: $times');

        if (mounted) {
          setState(() {
            _prayerTimes = times;
            _isLoadingPrayerTimes = false;
          });

          print('🔄 UI Updated with prayer times: $_prayerTimes');

          // Save to location provider
          final locationProvider = context.read<LocationProvider>();
          locationProvider.setCurrentLocation(preciseLocation);

          // Reschedule prayer reminders dengan lokasi baru
          await PrayerTimeService.scheduleDailyReminders();

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${context.l10n.locationUpdatedSuccessfully}: ${preciseLocation.locationName}\n${context.l10n.prayerTimeUpdated}'),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 3),
            ),
          );

          print('✓ Jadwal sholat diperbarui untuk ${preciseLocation.locationName} (${preciseLocation.latitude}, ${preciseLocation.longitude})');
        }
      } else {
        // GPS gagal - tunjukkan error
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${context.l10n.failedToGetLocation}\n\n${context.l10n.gpsErrorDetails}'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✗ ${context.l10n.errorMessage}: $e'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
      print('✗ Error requesting location: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        title: Text(
          context.l10n.appTitle,
          style: TextStyle(
            color: Theme.of(context).appBarTheme.titleTextStyle?.color,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Consumer<SettingsProvider>(
            builder: (context, settingsProvider, _) {
              final isDark = settingsProvider.themeMode == 'Gelap';
              return IconButton(
                icon: Icon(
                  isDark ? Icons.brightness_7 : Icons.brightness_4,
                  color: Colors.deepPurple,
                ),
                onPressed: () async {
                  final nextMode = isDark ? 'Terang' : 'Gelap';
                  await settingsProvider.setThemeMode(nextMode);
                },
              );
            },
          ),
          Consumer<SettingsProvider>(
            builder: (context, settingsProvider, _) {
              return PopupMenuButton<String>(
                icon: const Icon(Icons.settings, color: Colors.deepPurple),
                onSelected: (String result) {
                  if (result == 'profile') {
                    Navigator.pushNamed(context, '/profile');
                  } else if (result == 'settings') {
                    Navigator.pushNamed(context, '/settings');
                  } else if (result == 'about') {
                    Navigator.pushNamed(context, '/about');
                  } else if (result == 'logout') {
                    Navigator.pushReplacementNamed(context, '/login');
                  }
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: 'profile',
                    child: Row(
                      children: [
                        const Icon(Icons.person, color: Colors.deepPurple),
                        const SizedBox(width: 10),
                        Text(context.l10n.profileMenuLabel),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'settings',
                    child: Row(
                      children: [
                        const Icon(Icons.tune, color: Colors.deepPurple),
                        const SizedBox(width: 10),
                        Text(context.l10n.settingsMenuLabel),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'about',
                    child: Row(
                      children: [
                        const Icon(Icons.info, color: Colors.deepPurple),
                        const SizedBox(width: 10),
                        Text(context.l10n.aboutMenuLabel),
                      ],
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem<String>(
                    value: 'logout',
                    child: Row(
                      children: [
                        const Icon(Icons.logout, color: Colors.red),
                        const SizedBox(width: 10),
                        Text(context.l10n.logoutMenuLabel, style: const TextStyle(color: Colors.red)),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: const SimpleNav(),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          print('🔄 Dashboard Consumer rebuilt - Locale: ${settings.getLocale()}, l10n.appTitle=${context.l10n.appTitle}');
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Digital Clock
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.deepPurple.shade400,
                          Colors.deepPurple.shade700,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepPurple.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _currentTime,
                      style: const TextStyle(
                        fontSize: 56,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'monospace',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _currentDate,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.85),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _hijriDate,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.75),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _getGreeting(),
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
                ),
                const SizedBox(height: 30),
                
                // Location info with request button
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.blue.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.location_on, color: Colors.blue.shade700, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          _currentLocation.isEmpty ? context.l10n.noLocationSet : _currentLocation,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.blue.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (_currentLocation == context.l10n.noLocationSet || _prayerTimes.isEmpty)
                        SizedBox(
                          height: 32,
                          child: ElevatedButton.icon(
                            onPressed: _requestLocationAndRefresh,
                            icon: const Icon(Icons.location_searching, size: 16),
                            label: Text(context.l10n.requestAccessButton, style: const TextStyle(fontSize: 11)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue.shade700,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Prayer Times - Show placeholder if no location
                if (_prayerTimes.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(Icons.location_off, color: Colors.orange.shade700, size: 40),
                        const SizedBox(height: 12),
                        Text(
                          context.l10n.prayerTimeNotAvailable,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange.shade700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          context.l10n.clickRequestAccess,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange.shade600,
                          ),
                        ),
                      ],
                    ),
                  )
                else if (_isLoadingPrayerTimes)
                  const Center(
                    child: CircularProgressIndicator(color: Colors.deepPurple),
                  )
                else
                  Column(
                    children: [
                      SholatCard(
                        title: "Subuh",
                        time: "${_prayerTimes['Subuh'] ?? '05:24'} WIB",
                        color: const Color.fromARGB(255, 2, 255, 40),
                      ),
                      SholatCard(
                        title: "Dzuhur",
                        time: "${_prayerTimes['Dzuhur'] ?? '12:18'} WIB",
                        color: Colors.orange,
                      ),
                      SholatCard(
                        title: "Ashar",
                        time: "${_prayerTimes['Ashar'] ?? '15:42'} WIB",
                        color: Colors.deepOrange,
                      ),
                      SholatCard(
                        title: "Maghrib",
                        time: "${_prayerTimes['Maghrib'] ?? '18:15'} WIB",
                        color: Colors.purpleAccent,
                      ),
                      SholatCard(
                        title: "Isya",
                        time: "${_prayerTimes['Isya'] ?? '19:30'} WIB",
                        color: const Color.fromARGB(255, 0, 254, 21),
                      ),
                    ],
                  ),
                const SizedBox(height: 30),

                _buildDoaCard(
                  context,
                  context.l10n.doaAdzan,
                  context.l10n.doaAdzanDesc,
                  Colors.deepPurple,
                  '/doa-adzan',
                ),
                const SizedBox(height: 30),

                _buildDoaCard(
                  context,
                  context.l10n.doaAdzanSetelah,
                  context.l10n.doaAdzanSetelahDesc,
                  Colors.indigo,
                  '/doa-adzan-setelah',
                ),
                const SizedBox(height: 30),

                _buildDoaCard(
                  context,
                  context.l10n.doaSholat,
                  context.l10n.doaSholatDesc,
                  Colors.deepOrange,
                  '/doa-sholat',
                ),
                const SizedBox(height: 30),

                _buildDoaCard(
                  context,
                  context.l10n.tasbeeh,
                  context.l10n.tasbeehDesc,
                  Colors.teal,
                  '/tasbeeh',
                ),
                const SizedBox(height: 30),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
        },
      ),
    );
  }

  Widget _buildDoaCard(BuildContext context, String title, String subtitle,
      Color color, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          border: Border.all(color: color, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.menu_book,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return context.l10n.selamatPagi;
    } else if (hour < 15) {
      return context.l10n.selamatSiang;
    } else if (hour < 18) {
      return context.l10n.selamatSore;
    } else {
      return context.l10n.selamatMalam;
    }
  }
}
