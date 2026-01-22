import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'dart:convert';
import 'providers/settings_provider.dart';
import 'providers/location_provider.dart';
import 'providers/audio_provider.dart';
import 'l10n/app_localizations.dart';
import 'pages/login_page.dart';
import 'pages/signup_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/sholat_subuh_page.dart';
import 'pages/sholat_dzuhur_page.dart';
import 'pages/sholat_ashar_page.dart';
import 'pages/sholat_maghrib_page.dart';
import 'pages/doa_sholat_page.dart';
import 'pages/doa_adzan_page.dart';
import 'pages/doa_adzan_setelah_page.dart';
import 'pages/tasbeeh_page.dart';
import 'pages/profile_page.dart';
import 'pages/settings_page.dart';
import 'pages/about_page.dart';
import 'services/notification_service.dart';
import 'services/prayer_time_service.dart';
import 'services/audio_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize timezone database
  tz.initializeTimeZones();
  
  // Initialize audio service
  final audioService = AudioService();
  await audioService.initialize();
  
  // TEMPORARY: Clear old SharedPreferences format on first run
  final prefs = await SharedPreferences.getInstance();
  final hasOldFormat = prefs.containsKey('user_email') && !prefs.containsKey('accounts_list');
  if (hasOldFormat) {
    print('🧹 Migrating old account format to new multi-account system...');
    await prefs.clear();
    print('   ✓ Cleared old storage, will reinitialize with new format');
  }
  
  // Initialize settings provider
  final settingsProvider = SettingsProvider();
  await settingsProvider.init();
  
  // Initialize location provider
  final locationProvider = LocationProvider();
  
  // Initialize default admin account if not exists
  await _initializeDefaultAccount();
  
  // Inisialisasi notification service
  await NotificationService().initNotifications();
  
  // Jadwalkan pengingat sholat setelah app launch (di background)
  Future.delayed(const Duration(milliseconds: 500), () {
    PrayerTimeService.scheduleDailyReminders();
  });
  
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsProvider>(create: (_) => settingsProvider),
        ChangeNotifierProvider<LocationProvider>(create: (_) => locationProvider),
        ChangeNotifierProvider<AudioProvider>(
          create: (_) {
            final audioProvider = AudioProvider();
            audioProvider.initialize();
            return audioProvider;
          },
        ),
      ],
      child: const SmartClockApp(),
    ),
  );
}

class SmartClockApp extends StatelessWidget {
  const SmartClockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, _) {
        print('🔄 SmartClockApp Consumer rebuilt - Current locale: ${settingsProvider.getLocale()}');
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Smart Digital Clock',
          theme: settingsProvider.getThemeData(Brightness.light),
          darkTheme: settingsProvider.getThemeData(Brightness.dark),
          themeMode: _getThemeMode(settingsProvider),
          locale: settingsProvider.getLocale(),
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          initialRoute: '/login',
          routes: {
            '/login': (context) => const LoginPage(),
            '/signup': (context) => const SignUpPage(),
            '/': (context) => const DashboardPage(),
            '/subuh': (context) => const SholatSubuhPage(),
            '/dzuhur': (context) => const SholatDzuhurPage(),
            '/ashar': (context) => const SholatAsharPage(),
            '/maghrib': (context) => const SholatMaghribPage(),
            '/doa-sholat': (context) => const DoaSholatPage(),
            '/doa-adzan': (context) => const DoaAdzanPage(),
            '/doa-adzan-setelah': (context) => const DoaAdzanSetelahPage(),
            '/tasbeeh': (context) => const TasbeehPage(),
            '/profile': (context) => const ProfilePage(),
            '/settings': (context) => const SettingsPage(),
            '/about': (context) => const AboutPage(),
          },
        );
      },
    );
  }

  ThemeMode _getThemeMode(SettingsProvider settingsProvider) {
    switch (settingsProvider.themeMode) {
      case 'Gelap':
        return ThemeMode.dark;
      case 'Terang':
        return ThemeMode.light;
      case 'Otomatis':
      default:
        return ThemeMode.system;
    }
  }
}

// Initialize default admin account
Future<void> _initializeDefaultAccount() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    
    // DEBUG: Print all keys to see what's stored
    print('📋 Current SharedPreferences keys:');
    final allKeys = prefs.getKeys();
    for (var key in allKeys) {
      final value = prefs.get(key);
      print('   $key: $value');
    }
    
    // Check if accounts list exists
    final accountsJson = prefs.getString('accounts_list');
    
    // Only initialize if no accounts exist yet
    if (accountsJson == null || accountsJson.isEmpty) {
      print('\n📝 Initializing default admin account...');
      
      // CLEAR OLD SINGLE ACCOUNT FORMAT
      await prefs.remove('user_email');
      await prefs.remove('user_password');
      await prefs.remove('user_name');
      await prefs.remove('user_phone');
      print('   ✓ Cleared old account format');
      
      // Create default admin account in new format
      final defaultAccount = {
        'email': 'ahmad@gmail.com',
        'password': 'rohim123!',
        'name': 'Ahmad Rohim',
        'phone': '08xxxxxxxxxx',
      };

      final accountsList = [defaultAccount];
      
      // Save new accounts list
      await prefs.setString('accounts_list', jsonEncode(accountsList));
      
      print('\n✅ Default account initialized:');
      print('   Email: ahmad@gmail.com');
      print('   Password: rohim123!');
      print('   Name: Ahmad Rohim');
      print('   Encoded JSON: ${jsonEncode(accountsList)}');
    } else {
      final accountsList = jsonDecode(accountsJson) as List<dynamic>;
      print('\n✓ Account system already initialized with ${accountsList.length} account(s):');
      for (int i = 0; i < accountsList.length; i++) {
        print('   [$i] ${accountsList[i]['email']}');
      }
    }
  } catch (e) {
    print('❌ Error initializing default account: $e');
  }
}
