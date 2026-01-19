import 'package:flutter/material.dart';
import 'dart:async';
import 'package:provider/provider.dart';
import '../widgets/simple_nav.dart';
import '../widgets/sholat_card.dart';
import '../providers/settings_provider.dart';
import '../providers/location_provider.dart';
import '../services/prayer_time_service.dart';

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
  late String _currentLocation;
  Map<String, String> _prayerTimes = {};
  bool _isLoadingPrayerTimes = true;

  @override
  void initState() {
    super.initState();
    _currentLocation = 'Belum Ada Lokasi';
    _updateTime();
    // Jangan auto-load prayer times - tunggu user klik "Minta Akses"
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _updateTime();
    });
  }

  void _updateTime() {
    final now = DateTime.now();
    setState(() {
      _currentTime =
          '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}';
      
      // Format tanggal Gregorian
      final days = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
      final months = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
      
      final dayName = days[now.weekday - 1];
      final monthName = months[now.month - 1];
      _currentDate = '$dayName, ${now.day} $monthName ${now.year}';
      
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

    final hijriMonths = [
      'Muharram',
      'Safar',
      'Rabiul Awwal',
      'Rabiul Akhir',
      'Jumadil Awwal',
      'Jumadil Akhir',
      'Rajab',
      'Syaban',
      'Ramadhan',
      'Syawal',
      'Dzul Qaidah',
      'Dzul Hijjah'
    ];

    return '$hijriDay ${hijriMonths[hijriMonth - 1]} $hijriYear H';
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
        const SnackBar(
          content: Text('⏳ Meminta akses lokasi GPS...'),
          duration: Duration(seconds: 2),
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
              content: Text('✓ Lokasi berhasil diperbarui: ${preciseLocation.locationName}\n✓ Jadwal sholat telah diperbarui'),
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
            const SnackBar(
              content: Text('✗ Gagal mendapatkan lokasi GPS.\n\nPastikan:\n1. Izin lokasi sudah diberikan\n2. GPS perangkat aktif\n3. Signal GPS kuat'),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 4),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✗ Error: $e'),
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
          'Smart Digital Clock',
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
          PopupMenuButton<String>(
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
              const PopupMenuItem<String>(
                value: 'profile',
                child: Row(
                  children: [
                    Icon(Icons.person, color: Colors.deepPurple),
                    SizedBox(width: 10),
                    Text('Profil'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.tune, color: Colors.deepPurple),
                    SizedBox(width: 10),
                    Text('Pengaturan'),
                  ],
                ),
              ),
              const PopupMenuItem<String>(
                value: 'about',
                child: Row(
                  children: [
                    Icon(Icons.info, color: Colors.deepPurple),
                    SizedBox(width: 10),
                    Text('Tentang Aplikasi'),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              const PopupMenuItem<String>(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.red),
                    SizedBox(width: 10),
                    Text('Keluar', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: const SimpleNav(),
      body: SafeArea(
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
                        _currentLocation,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    if (_currentLocation == 'Belum Ada Lokasi' || _prayerTimes.isEmpty)
                      SizedBox(
                        height: 32,
                        child: ElevatedButton.icon(
                          onPressed: _requestLocationAndRefresh,
                          icon: const Icon(Icons.location_searching, size: 16),
                          label: const Text('Minta Akses', style: TextStyle(fontSize: 11)),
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
                        'Jadwal Waktu Sholat Belum Tersedia',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange.shade700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Klik tombol "Minta Akses" di atas untuk mendapatkan lokasi Anda',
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
                "Doa Saat Mendengar Adzan",
                "Bacaan doa saat adzan berkumandang",
                Colors.deepPurple,
                '/doa-adzan',
              ),
              const SizedBox(height: 30),

              _buildDoaCard(
                context,
                "Doa Setelah Mendengar Adzan",
                "Bacaan doa setelah adzan selesai",
                Colors.indigo,
                '/doa-adzan-setelah',
              ),
              const SizedBox(height: 30),

              _buildDoaCard(
                context,
                "Doa Setelah Sholat",
                "Bacaan doa setelah sholat untuk semua waktu",
                Colors.deepOrange,
                '/doa-sholat',
              ),
              const SizedBox(height: 30),

              _buildDoaCard(
                context,
                "Tasbeeh (Tasbih)",
                "Hitung bacaan dzikir dengan sempurna",
                Colors.teal,
                '/tasbeeh',
              ),
              const SizedBox(height: 30),

              const SizedBox(height: 20),
            ],
          ),
        ),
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
      return 'Selamat Pagi';
    } else if (hour < 15) {
      return 'Selamat Siang';
    } else if (hour < 18) {
      return 'Selamat Sore';
    } else {
      return 'Selamat Malam';
    }
  }
}
