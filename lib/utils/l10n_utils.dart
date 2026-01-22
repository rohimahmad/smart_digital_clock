import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';

/// Utility class untuk kemudahan akses strings dan helper functions
class L10nUtils {
  /// Get AppLocalizations dari context
  static AppLocalizations of(BuildContext context) {
    return AppLocalizations.of(context);
  }

  /// Get bahasa saat ini (id, en, ar)
  static String getCurrentLanguageCode(BuildContext context) {
    return AppLocalizations.of(context).locale.languageCode;
  }

  /// Get nama bahasa dalam bahasa tersebut
  static String getLanguageDisplayName(String languageCode) {
    switch (languageCode) {
      case 'en':
        return 'English';
      case 'ar':
        return 'العربية';
      case 'id':
      default:
        return 'Indonesia';
    }
  }

  /// Get semua bahasa yang didukung dengan display names
  static Map<String, String> getSupportedLanguages() {
    return {
      'id': 'Indonesia',
      'en': 'English',
      'ar': 'العربية',
    };
  }

  /// Check apakah menggunakan RTL (Arabic)
  static bool isRTL(BuildContext context) {
    return Directionality.of(context) == TextDirection.rtl;
  }

  /// Format tanggal dengan bahasa saat ini
  static String formatDateInCurrentLanguage(
    BuildContext context,
    DateTime date,
  ) {
    final l10n = AppLocalizations.of(context);
    final lang = l10n.locale.languageCode;

    // Day names
    const dayNamesId = [
      'Senin',
      'Selasa',
      'Rabu',
      'Kamis',
      'Jumat',
      'Sabtu',
      'Minggu'
    ];
    const dayNamesEn = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    const dayNamesAr = [
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد'
    ];

    // Month names
    const monthNamesId = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember'
    ];
    const monthNamesEn = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    const monthNamesAr = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر'
    ];

    late List<String> dayNames;
    late List<String> monthNames;

    switch (lang) {
      case 'en':
        dayNames = dayNamesEn;
        monthNames = monthNamesEn;
        break;
      case 'ar':
        dayNames = dayNamesAr;
        monthNames = monthNamesAr;
        break;
      case 'id':
      default:
        dayNames = dayNamesId;
        monthNames = monthNamesId;
        break;
    }

    final dayName = dayNames[date.weekday - 1];
    final monthName = monthNames[date.month - 1];

    return '$dayName, ${date.day} $monthName ${date.year}';
  }

  /// Format waktu dengan bahasa saat ini
  static String formatTimeInCurrentLanguage(
    BuildContext context,
    DateTime time,
    bool use12Hour,
  ) {
    final l10n = AppLocalizations.of(context);
    final hour = time.hour;
    final minute = time.minute.toString().padLeft(2, '0');

    if (!use12Hour) {
      final displayHour = hour.toString().padLeft(2, '0');
      return '$displayHour:$minute';
    }

    // 12-hour format
    final ampm = hour >= 12 ? 'PM' : 'AM';
    final displayHour = (hour % 12 == 0 ? 12 : hour % 12).toString().padLeft(2, '0');

    // Terjemahkan AM/PM
    final lang = l10n.locale.languageCode;
    late String ampmText;

    switch (lang) {
      case 'en':
        ampmText = ampm;
        break;
      case 'ar':
        ampmText = ampm == 'AM' ? 'ص' : 'م'; // Subuh, Malam
        break;
      case 'id':
      default:
        ampmText = ampm == 'AM' ? 'Pagi' : 'Sore'; // Bisa diganti dengan custom
        break;
    }

    return '$displayHour:$minute $ampmText';
  }

  /// Get notification message dalam bahasa saat ini
  static String getNotificationMessage(
    BuildContext context, {
    required String type, // 'prayer', 'reminder', 'success', 'error'
    required String data,
  }) {
    final l10n = AppLocalizations.of(context);

    switch (type) {
      case 'prayer':
        return '${l10n.prayerTimes}: $data';
      case 'reminder':
        return '${l10n.prayerReminders}: $data';
      case 'success':
        return '${l10n.success}: $data';
      case 'error':
        return '${l10n.error}: $data';
      default:
        return data;
    }
  }
}
