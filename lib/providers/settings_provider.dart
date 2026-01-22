import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  late SharedPreferences _prefs;
  bool _isInitialized = false;

  // Theme settings
  String _themeMode = 'Otomatis';
  bool _useSystemTheme = true;

  // Locale settings
  String _selectedLanguage = 'Indonesia';
  String _selectedTimeFormat = '24 Jam';

  // Notification settings
  bool _notificationsEnabled = true;
  bool _prayerRemindersEnabled = true;
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;

  // Getters
  bool get isInitialized => _isInitialized;
  String get themeMode => _themeMode;
  bool get useSystemTheme => _useSystemTheme;
  String get selectedLanguage => _selectedLanguage;
  String get selectedTimeFormat => _selectedTimeFormat;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get prayerRemindersEnabled => _prayerRemindersEnabled;
  bool get soundEnabled => _soundEnabled;
  bool get vibrationEnabled => _vibrationEnabled;

  // Initialize preferences
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadSettings();
    _isInitialized = true;
    notifyListeners();
  }

  // Load all settings from SharedPreferences
  void _loadSettings() {
    _themeMode = _prefs.getString('theme_mode') ?? 'Otomatis';
    _useSystemTheme = _prefs.getBool('use_system_theme') ?? true;
    _selectedLanguage = _prefs.getString('selected_language') ?? 'Indonesia';
    _selectedTimeFormat = _prefs.getString('time_format') ?? '24 Jam';
    _notificationsEnabled = _prefs.getBool('notifications_enabled') ?? true;
    _prayerRemindersEnabled = _prefs.getBool('prayer_reminders_enabled') ?? true;
    _soundEnabled = _prefs.getBool('sound_enabled') ?? true;
    _vibrationEnabled = _prefs.getBool('vibration_enabled') ?? true;
    print('✓ Settings loaded');
  }

  // Theme Mode setter
  Future<void> setThemeMode(String mode) async {
    _themeMode = mode;
    await _prefs.setString('theme_mode', mode);
    print('✓ Theme mode changed to: $mode');
    notifyListeners();
  }

  // System Theme toggle
  Future<void> setUseSystemTheme(bool value) async {
    _useSystemTheme = value;
    await _prefs.setBool('use_system_theme', value);
    print('✓ System theme: ${value ? 'enabled' : 'disabled'}');
    notifyListeners();
  }

  // Language setter
  Future<void> setLanguage(String language) async {
    _selectedLanguage = language;
    await _prefs.setString('selected_language', language);
    print('✓ Language changed to: $language');
    print('✓ Current locale: ${getLocale()}');
    notifyListeners();
    print('✓ Listeners notified');
  }

  // Time Format setter
  Future<void> setTimeFormat(String format) async {
    _selectedTimeFormat = format;
    await _prefs.setString('time_format', format);
    print('✓ Time format changed to: $format');
    notifyListeners();
  }

  // Notification toggles
  Future<void> setNotificationsEnabled(bool value) async {
    _notificationsEnabled = value;
    await _prefs.setBool('notifications_enabled', value);
    print('✓ Notifications: ${value ? 'enabled' : 'disabled'}');
    notifyListeners();
  }

  Future<void> setPrayerRemindersEnabled(bool value) async {
    _prayerRemindersEnabled = value;
    await _prefs.setBool('prayer_reminders_enabled', value);
    print('✓ Prayer reminders: ${value ? 'enabled' : 'disabled'}');
    notifyListeners();
  }

  Future<void> setSoundEnabled(bool value) async {
    _soundEnabled = value;
    await _prefs.setBool('sound_enabled', value);
    print('✓ Sound: ${value ? 'enabled' : 'disabled'}');
    notifyListeners();
  }

  Future<void> setVibrationEnabled(bool value) async {
    _vibrationEnabled = value;
    await _prefs.setBool('vibration_enabled', value);
    print('✓ Vibration: ${value ? 'enabled' : 'disabled'}');
    notifyListeners();
  }

  // Get ThemeData based on current settings
  ThemeData getThemeData(Brightness? systemBrightness) {
    final brightness = _getEffectiveBrightness(systemBrightness);
    
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      primaryColor: Colors.deepPurple,
      scaffoldBackgroundColor: brightness == Brightness.dark
          ? Colors.grey.shade900
          : Colors.grey.shade50,
      appBarTheme: AppBarTheme(
        backgroundColor: brightness == Brightness.dark
            ? Colors.grey.shade800
            : Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.deepPurple,
        brightness: brightness,
      ),
    );
  }

  Brightness _getEffectiveBrightness(Brightness? systemBrightness) {
    if (_useSystemTheme && systemBrightness != null) {
      return systemBrightness;
    }

    switch (_themeMode) {
      case 'Gelap':
        return Brightness.dark;
      case 'Terang':
        return Brightness.light;
      case 'Otomatis':
      default:
        return systemBrightness ?? Brightness.light;
    }
  }

  // Get locale based on language
  Locale getLocale() {
    switch (_selectedLanguage) {
      case 'English':
        return const Locale('en', 'US');
      case 'العربية':
        return const Locale('ar', 'SA');
      case 'Indonesia':
      default:
        return const Locale('id', 'ID');
    }
  }

  // Format time based on selected format
  String formatTime(DateTime dateTime) {
    if (_selectedTimeFormat == '12 Jam') {
      return '${dateTime.hour % 12 == 0 ? 12 : dateTime.hour % 12}:${dateTime.minute.toString().padLeft(2, '0')} ${dateTime.hour >= 12 ? 'PM' : 'AM'}';
    } else {
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    }
  }
}
