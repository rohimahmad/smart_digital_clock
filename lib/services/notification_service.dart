import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';
import 'audio_service.dart';

class NotificationService {
  static final NotificationService _notificationService =
      NotificationService._internal();

  factory NotificationService() {
    return _notificationService;
  }

  NotificationService._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // Notification preferences keys
  static const String _prefNotificationsEnabled = 'notifications_enabled';
  static const String _prefPrayerRemindersEnabled = 'prayer_reminders_enabled';
  static const String _prefSoundEnabled = 'sound_enabled';
  static const String _prefVibrationEnabled = 'vibration_enabled';

  // Initialize notifications dengan error handling lengkap
  Future<void> initNotifications() async {
    try {
      // Inisialisasi untuk Android
      // Menggunakan @mipmap/ic_launcher - standard Android launcher icon
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      // Inisialisasi untuk iOS (jika diperlukan)
      const DarwinInitializationSettings initializationSettingsIOS =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const InitializationSettings initializationSettings =
          InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS,
      );

      final bool? result =
          await flutterLocalNotificationsPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (NotificationResponse details) {
          _handleNotificationTap(details);
        },
      );

      if (result ?? false) {
        print('✓ Notification service initialized successfully');
        // Request permissions for Android 12+
        await _requestNotificationPermissions();
      } else {
        print('⚠ Notification initialization returned false');
      }
    } catch (e) {
      print('✗ Error initializing notifications: $e');
      rethrow;
    }
  }

  // Request notification permissions untuk Android 12+
  Future<void> _requestNotificationPermissions() async {
    try {
      if (await flutterLocalNotificationsPlugin
          .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>()
          ?.areNotificationsEnabled() ??
          false) {
        print('✓ Notifications are enabled on device');
      } else {
        print('⚠ Notifications may not be enabled on device');
      }
    } catch (e) {
      print('⚠ Error checking notification permissions: $e');
    }
  }

  // Handle notification tap
  void _handleNotificationTap(NotificationResponse details) {
    try {
      print('✓ Notification tapped: ${details.payload}');
      // Bisa tambah navigasi sesuai payload
    } catch (e) {
      print('✗ Error handling notification tap: $e');
    }
  }

  // Menampilkan notifikasi langsung dengan sound/vibration preferences
  Future<void> showNotification({
    required String title,
    required String body,
    required String payload,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final soundEnabled = prefs.getBool(_prefSoundEnabled) ?? true;
      final vibrationEnabled = prefs.getBool(_prefVibrationEnabled) ?? true;

      final androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'prayer_reminder_channel',
        'Prayer Reminder',
        channelDescription: 'Notifikasi pengingat waktu sholat',
        importance: Importance.max,
        priority: Priority.high,
        playSound: soundEnabled,
        enableVibration: vibrationEnabled,
      );

      final platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
      );

      await flutterLocalNotificationsPlugin.show(
        0,
        title,
        body,
        platformChannelSpecifics,
        payload: payload,
      );
      
      // Play notification sound
      if (soundEnabled) {
        await AudioService().playNotificationSound();
      }
      
      print('✓ Notification shown: $title');
    } catch (e) {
      print('✗ Error showing notification: $e');
    }
  }

  // Menjadwalkan notifikasi pengingat sholat 10 menit sebelumnya
  Future<void> schedulePrayerReminder({
    required String prayerName,
    required DateTime scheduledTime,
    required int notificationId,
  }) async {
    try {
      // Check if prayer reminders are enabled
      final prefs = await SharedPreferences.getInstance();
      final prayerRemindersEnabled =
          prefs.getBool(_prefPrayerRemindersEnabled) ?? true;
      final notificationsEnabled =
          prefs.getBool(_prefNotificationsEnabled) ?? true;

      if (!notificationsEnabled || !prayerRemindersEnabled) {
        print(
            '⚠ Prayer reminders disabled for $prayerName (General: $notificationsEnabled, Prayer: $prayerRemindersEnabled)');
        return;
      }

      // Hitung 10 menit sebelum jadwal sholat
      final DateTime reminderTime = scheduledTime.subtract(
        const Duration(minutes: 10),
      );

      // Jika waktu pengingat sudah lewat, jangan schedule
      if (reminderTime.isBefore(DateTime.now())) {
        print('⚠ Reminder time already passed for $prayerName');
        return;
      }

      final soundEnabled = prefs.getBool(_prefSoundEnabled) ?? true;
      final vibrationEnabled = prefs.getBool(_prefVibrationEnabled) ?? true;

      final androidPlatformChannelSpecifics =
          AndroidNotificationDetails(
        'prayer_reminder_channel',
        'Prayer Reminder',
        channelDescription: 'Notifikasi pengingat waktu sholat',
        importance: Importance.max,
        priority: Priority.high,
        playSound: soundEnabled,
        enableVibration: vibrationEnabled,
      );

      final platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
      );

      // Gunakan zonedSchedule untuk scheduling yang reliable
      // Coba dengan exactAllowWhileIdle dulu, jika gagal fallback ke inexact
      try {
        await flutterLocalNotificationsPlugin.zonedSchedule(
          notificationId,
          'Pengingat Sholat $prayerName',
          'Waktu sholat $prayerName akan dimulai dalam 10 menit',
          tz.TZDateTime.from(reminderTime, tz.local),
          platformChannelSpecifics,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: prayerName,
        );
        
        // Play notification sound when scheduled
        if (soundEnabled) {
          await AudioService().playNotificationSound();
        }
        
        print('✓ Scheduled reminder (exact) for $prayerName at ${reminderTime.toString()}');
      } catch (e) {
        // Fallback ke inexact alarm jika exact alarm tidak diizinkan
        print('⚠ Exact alarm failed, using inexact: $e');
        try {
          await flutterLocalNotificationsPlugin.zonedSchedule(
            notificationId,
            'Pengingat Sholat $prayerName',
            'Waktu sholat $prayerName akan dimulai dalam 10 menit',
            tz.TZDateTime.from(reminderTime, tz.local),
            platformChannelSpecifics,
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
            payload: prayerName,
          );
          print('✓ Scheduled reminder (inexact) for $prayerName at ${reminderTime.toString()}');
        } catch (fallbackError) {
          print('✗ Both exact and inexact scheduling failed: $fallbackError');
        }
      }
    } catch (e) {
      print('✗ Error scheduling notification: $e');
    }
  }

  // Membatalkan notifikasi tertentu
  Future<void> cancelNotification(int id) async {
    try {
      await flutterLocalNotificationsPlugin.cancel(id);
      print('✓ Notification $id cancelled');
    } catch (e) {
      print('✗ Error cancelling notification: $e');
    }
  }

  // Membatalkan semua notifikasi
  Future<void> cancelAllNotifications() async {
    try {
      await flutterLocalNotificationsPlugin.cancelAll();
      print('✓ All notifications cancelled');
    } catch (e) {
      print('✗ Error cancelling all notifications: $e');
    }
  }

  // Save notification preferences
  Future<void> setNotificationEnabled(bool enabled) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefNotificationsEnabled, enabled);
      print('✓ Notifications ${enabled ? 'enabled' : 'disabled'}');
    } catch (e) {
      print('✗ Error saving notification preference: $e');
    }
  }

  // Get notification preferences
  Future<bool> isNotificationEnabled() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_prefNotificationsEnabled) ?? true;
    } catch (e) {
      print('✗ Error reading notification preference: $e');
      return true;
    }
  }

  // Save prayer reminders preference
  Future<void> setPrayerRemindersEnabled(bool enabled) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefPrayerRemindersEnabled, enabled);
      if (enabled) {
        // If enabling, reschedule all reminders
        // This will be called from PrayerTimeService
      } else {
        await cancelAllNotifications();
      }
      print('✓ Prayer reminders ${enabled ? 'enabled' : 'disabled'}');
    } catch (e) {
      print('✗ Error saving prayer reminders preference: $e');
    }
  }

  // Get all notification settings
  Future<Map<String, bool>> getNotificationSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return {
        'notifications': prefs.getBool(_prefNotificationsEnabled) ?? true,
        'prayerReminders': prefs.getBool(_prefPrayerRemindersEnabled) ?? true,
        'sound': prefs.getBool(_prefSoundEnabled) ?? true,
        'vibration': prefs.getBool(_prefVibrationEnabled) ?? true,
      };
    } catch (e) {
      print('✗ Error reading notification settings: $e');
      return {
        'notifications': true,
        'prayerReminders': true,
        'sound': true,
        'vibration': true,
      };
    }
  }
}
