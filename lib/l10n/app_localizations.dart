import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('id', 'ID'));
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static const List<Locale> supportedLocales = [
    Locale('id', 'ID'),
    Locale('en', 'US'),
    Locale('ar', 'SA'),
  ];

  // ==================== COMMON ====================
  String get appName {
    switch (locale.languageCode) {
      case 'en':
        return 'Smart Digital Clock';
      case 'ar':
        return 'الساعة الرقمية الذكية';
      case 'id':
      default:
        return 'Jam Digital Pintar';
    }
  }

  String get ok {
    switch (locale.languageCode) {
      case 'en':
        return 'OK';
      case 'ar':
        return 'حسناً';
      case 'id':
      default:
        return 'Oke';
    }
  }

  String get cancel {
    switch (locale.languageCode) {
      case 'en':
        return 'Cancel';
      case 'ar':
        return 'إلغاء';
      case 'id':
      default:
        return 'Batal';
    }
  }

  String get save {
    switch (locale.languageCode) {
      case 'en':
        return 'Save';
      case 'ar':
        return 'حفظ';
      case 'id':
      default:
        return 'Simpan';
    }
  }

  String get delete {
    switch (locale.languageCode) {
      case 'en':
        return 'Delete';
      case 'ar':
        return 'حذف';
      case 'id':
      default:
        return 'Hapus';
    }
  }

  String get loading {
    switch (locale.languageCode) {
      case 'en':
        return 'Loading...';
      case 'ar':
        return 'جاري التحميل...';
      case 'id':
      default:
        return 'Memuat...';
    }
  }

  String get error {
    switch (locale.languageCode) {
      case 'en':
        return 'Error';
      case 'ar':
        return 'خطأ';
      case 'id':
      default:
        return 'Kesalahan';
    }
  }

  String get success {
    switch (locale.languageCode) {
      case 'en':
        return 'Success';
      case 'ar':
        return 'نجح';
      case 'id':
      default:
        return 'Berhasil';
    }
  }

  // ==================== LOGIN & SIGNUP ====================
  String get login {
    switch (locale.languageCode) {
      case 'en':
        return 'Login';
      case 'ar':
        return 'تسجيل الدخول';
      case 'id':
      default:
        return 'Masuk';
    }
  }

  String get signup {
    switch (locale.languageCode) {
      case 'en':
        return 'Sign Up';
      case 'ar':
        return 'إنشاء حساب';
      case 'id':
      default:
        return 'Daftar';
    }
  }

  String get email {
    switch (locale.languageCode) {
      case 'en':
        return 'Email';
      case 'ar':
        return 'البريد الإلكتروني';
      case 'id':
      default:
        return 'Email';
    }
  }

  String get password {
    switch (locale.languageCode) {
      case 'en':
        return 'Password';
      case 'ar':
        return 'كلمة المرور';
      case 'id':
      default:
        return 'Kata Sandi';
    }
  }

  String get confirmPassword {
    switch (locale.languageCode) {
      case 'en':
        return 'Confirm Password';
      case 'ar':
        return 'تأكيد كلمة المرور';
      case 'id':
      default:
        return 'Konfirmasi Kata Sandi';
    }
  }

  String get dontHaveAccount {
    switch (locale.languageCode) {
      case 'en':
        return "Don't have an account? ";
      case 'ar':
        return 'ليس لديك حساب؟ ';
      case 'id':
      default:
        return 'Belum punya akun? ';
    }
  }

  String get alreadyHaveAccount {
    switch (locale.languageCode) {
      case 'en':
        return 'Already have an account? ';
      case 'ar':
        return 'هل لديك حساب بالفعل؟ ';
      case 'id':
      default:
        return 'Sudah punya akun? ';
    }
  }

  String get forgotPassword {
    switch (locale.languageCode) {
      case 'en':
        return 'Forgot Password?';
      case 'ar':
        return 'هل نسيت كلمة المرور؟';
      case 'id':
      default:
        return 'Lupa Kata Sandi?';
    }
  }

  String get invalidEmail {
    switch (locale.languageCode) {
      case 'en':
        return 'Invalid email address';
      case 'ar':
        return 'عنوان بريد إلكتروني غير صحيح';
      case 'id':
      default:
        return 'Alamat email tidak valid';
    }
  }

  String get passwordTooShort {
    switch (locale.languageCode) {
      case 'en':
        return 'Password must be at least 6 characters';
      case 'ar':
        return 'يجب أن تكون كلمة المرور 6 أحرف على الأقل';
      case 'id':
      default:
        return 'Kata sandi minimal 6 karakter';
    }
  }

  String get passwordNotMatch {
    switch (locale.languageCode) {
      case 'en':
        return 'Passwords do not match';
      case 'ar':
        return 'كلمات المرور غير متطابقة';
      case 'id':
      default:
        return 'Kata sandi tidak cocok';
    }
  }

  // ==================== DASHBOARD ====================
  String get dashboard {
    switch (locale.languageCode) {
      case 'en':
        return 'Dashboard';
      case 'ar':
        return 'لوحة التحكم';
      case 'id':
      default:
        return 'Dasbor';
    }
  }

  String get currentTime {
    switch (locale.languageCode) {
      case 'en':
        return 'Current Time';
      case 'ar':
        return 'الوقت الحالي';
      case 'id':
      default:
        return 'Waktu Saat Ini';
    }
  }

  String get currentDate {
    switch (locale.languageCode) {
      case 'en':
        return 'Current Date';
      case 'ar':
        return 'التاريخ الحالي';
      case 'id':
      default:
        return 'Tanggal Saat Ini';
    }
  }

  String get hijriDate {
    switch (locale.languageCode) {
      case 'en':
        return 'Hijri Date';
      case 'ar':
        return 'التاريخ الهجري';
      case 'id':
      default:
        return 'Tanggal Hijriah';
    }
  }

  String get noLocation {
    switch (locale.languageCode) {
      case 'en':
        return 'No Location';
      case 'ar':
        return 'لا توجد موقعية';
      case 'id':
      default:
        return 'Belum Ada Lokasi';
    }
  }

  String get requestAccess {
    switch (locale.languageCode) {
      case 'en':
        return 'Request Access';
      case 'ar':
        return 'طلب الوصول';
      case 'id':
      default:
        return 'Minta Akses';
    }
  }

  String get location {
    switch (locale.languageCode) {
      case 'en':
        return 'Location';
      case 'ar':
        return 'الموقع';
      case 'id':
      default:
        return 'Lokasi';
    }
  }

  // ==================== PRAYER TIMES ====================
  String get prayerTimes {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayer Times';
      case 'ar':
        return 'أوقات الصلاة';
      case 'id':
      default:
        return 'Jadwal Sholat';
    }
  }

  String get fajr {
    switch (locale.languageCode) {
      case 'en':
        return 'Fajr (Subuh)';
      case 'ar':
        return 'الفجر';
      case 'id':
      default:
        return 'Subuh';
    }
  }

  String get dhuhr {
    switch (locale.languageCode) {
      case 'en':
        return 'Dhuhr (Dzuhur)';
      case 'ar':
        return 'الظهر';
      case 'id':
      default:
        return 'Dzuhur';
    }
  }

  String get asr {
    switch (locale.languageCode) {
      case 'en':
        return 'Asr (Ashar)';
      case 'ar':
        return 'العصر';
      case 'id':
      default:
        return 'Ashar';
    }
  }

  String get maghrib {
    switch (locale.languageCode) {
      case 'en':
        return 'Maghrib';
      case 'ar':
        return 'المغرب';
      case 'id':
      default:
        return 'Maghrib';
    }
  }

  String get isha {
    switch (locale.languageCode) {
      case 'en':
        return 'Isha (Isya)';
      case 'ar':
        return 'العشاء';
      case 'id':
      default:
        return 'Isya';
    }
  }

  String get duaAfterPrayer {
    switch (locale.languageCode) {
      case 'en':
        return 'Dua After Prayer';
      case 'ar':
        return 'الدعاء بعد الصلاة';
      case 'id':
      default:
        return 'Doa Sesudah Sholat';
    }
  }

  String get duaAfterAzan {
    switch (locale.languageCode) {
      case 'en':
        return 'Dua After Azan';
      case 'ar':
        return 'الدعاء بعد الأذان';
      case 'id':
      default:
        return 'Doa Sesudah Azan';
    }
  }

  // ==================== FEATURES ====================
  String get tasbeeh {
    switch (locale.languageCode) {
      case 'en':
        return 'Tasbeeh';
      case 'ar':
        return 'التسبيح';
      case 'id':
      default:
        return 'Tasbih';
    }
  }

  String get counter {
    switch (locale.languageCode) {
      case 'en':
        return 'Counter';
      case 'ar':
        return 'العداد';
      case 'id':
      default:
        return 'Penghitung';
    }
  }

  String get resetCounter {
    switch (locale.languageCode) {
      case 'en':
        return 'Reset Counter';
      case 'ar':
        return 'إعادة تعيين العداد';
      case 'id':
      default:
        return 'Atur Ulang Penghitung';
    }
  }

  String get qibla {
    switch (locale.languageCode) {
      case 'en':
        return 'Qibla Direction';
      case 'ar':
        return 'اتجاه القبلة';
      case 'id':
      default:
        return 'Arah Kiblat';
    }
  }

  // ==================== SETTINGS ====================
  String get settings {
    switch (locale.languageCode) {
      case 'en':
        return 'Settings';
      case 'ar':
        return 'الإعدادات';
      case 'id':
      default:
        return 'Pengaturan';
    }
  }

  String get language {
    switch (locale.languageCode) {
      case 'en':
        return 'Language';
      case 'ar':
        return 'اللغة';
      case 'id':
      default:
        return 'Bahasa';
    }
  }

  String get theme {
    switch (locale.languageCode) {
      case 'en':
        return 'Theme';
      case 'ar':
        return 'المظهر';
      case 'id':
      default:
        return 'Tema';
    }
  }

  String get themeMode {
    switch (locale.languageCode) {
      case 'en':
        return 'Theme Mode';
      case 'ar':
        return 'وضع المظهر';
      case 'id':
      default:
        return 'Mode Tema';
    }
  }

  String get light {
    switch (locale.languageCode) {
      case 'en':
        return 'Light';
      case 'ar':
        return 'فاتح';
      case 'id':
      default:
        return 'Terang';
    }
  }

  String get dark {
    switch (locale.languageCode) {
      case 'en':
        return 'Dark';
      case 'ar':
        return 'داكن';
      case 'id':
      default:
        return 'Gelap';
    }
  }

  String get auto {
    switch (locale.languageCode) {
      case 'en':
        return 'Auto';
      case 'ar':
        return 'تلقائي';
      case 'id':
      default:
        return 'Otomatis';
    }
  }

  String get useSystemTheme {
    switch (locale.languageCode) {
      case 'en':
        return 'Use System Theme';
      case 'ar':
        return 'استخدام مظهر النظام';
      case 'id':
      default:
        return 'Gunakan Tema Sistem';
    }
  }

  String get notifications {
    switch (locale.languageCode) {
      case 'en':
        return 'Notifications';
      case 'ar':
        return 'الإخطارات';
      case 'id':
      default:
        return 'Notifikasi';
    }
  }

  String get enableNotifications {
    switch (locale.languageCode) {
      case 'en':
        return 'Enable Notifications';
      case 'ar':
        return 'تفعيل الإخطارات';
      case 'id':
      default:
        return 'Aktifkan Notifikasi';
    }
  }

  String get receiveNotifications {
    switch (locale.languageCode) {
      case 'en':
        return 'Receive notifications for prayer times';
      case 'ar':
        return 'تلقي إشعارات لأوقات الصلاة';
      case 'id':
      default:
        return 'Terima notifikasi untuk jadwal sholat';
    }
  }

  String get prayerReminders {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayer Reminders';
      case 'ar':
        return 'تذكيرات الصلاة';
      case 'id':
      default:
        return 'Pengingat Sholat';
    }
  }

  String get prayerRemindersDescription {
    switch (locale.languageCode) {
      case 'en':
        return 'Notify 10 minutes before prayer time';
      case 'ar':
        return 'إخطار قبل 10 دقائق من وقت الصلاة';
      case 'id':
      default:
        return 'Notifikasi jadwal sholat 10 menit sebelum waktu';
    }
  }

  String get soundNotification {
    switch (locale.languageCode) {
      case 'en':
        return 'Sound Notification';
      case 'ar':
        return 'إخطار صوتي';
      case 'id':
      default:
        return 'Suara Notifikasi';
    }
  }

  String get playSoundNotification {
    switch (locale.languageCode) {
      case 'en':
        return 'Play sound when notification arrives';
      case 'ar':
        return 'تشغيل الصوت عند وصول الإخطار';
      case 'id':
      default:
        return 'Putar suara saat notifikasi masuk';
    }
  }

  String get vibration {
    switch (locale.languageCode) {
      case 'en':
        return 'Vibration';
      case 'ar':
        return 'الاهتزاز';
      case 'id':
      default:
        return 'Getar';
    }
  }

  String get enableVibration {
    switch (locale.languageCode) {
      case 'en':
        return 'Enable vibration for notifications';
      case 'ar':
        return 'تفعيل الاهتزاز للإخطارات';
      case 'id':
      default:
        return 'Aktifkan getar untuk notifikasi';
    }
  }

  String get timeFormat {
    switch (locale.languageCode) {
      case 'en':
        return 'Time Format';
      case 'ar':
        return 'تنسيق الوقت';
      case 'id':
      default:
        return 'Format Waktu';
    }
  }

  String get hour24Format {
    switch (locale.languageCode) {
      case 'en':
        return '24 Hour';
      case 'ar':
        return '24 ساعة';
      case 'id':
      default:
        return '24 Jam';
    }
  }

  String get hour12Format {
    switch (locale.languageCode) {
      case 'en':
        return '12 Hour';
      case 'ar':
        return '12 ساعة';
      case 'id':
      default:
        return '12 Jam';
    }
  }

  String get active {
    switch (locale.languageCode) {
      case 'en':
        return '● Active';
      case 'ar':
        return '● نشط';
      case 'id':
      default:
        return '● Aktif';
    }
  }

  String get inactive {
    switch (locale.languageCode) {
      case 'en':
        return '● Inactive';
      case 'ar':
        return '● غير نشط';
      case 'id':
      default:
        return '● Nonaktif';
    }
  }

  // ==================== PROFILE ====================
  String get profile {
    switch (locale.languageCode) {
      case 'en':
        return 'Profile';
      case 'ar':
        return 'الملف الشخصي';
      case 'id':
      default:
        return 'Profil';
    }
  }

  String get myAccount {
    switch (locale.languageCode) {
      case 'en':
        return 'My Account';
      case 'ar':
        return 'حسابي';
      case 'id':
      default:
        return 'Akun Saya';
    }
  }

  String get logout {
    switch (locale.languageCode) {
      case 'en':
        return 'Logout';
      case 'ar':
        return 'تسجيل الخروج';
      case 'id':
      default:
        return 'Keluar';
    }
  }

  String get confirmLogout {
    switch (locale.languageCode) {
      case 'en':
        return 'Are you sure you want to logout?';
      case 'ar':
        return 'هل أنت متأكد أنك تريد تسجيل الخروج؟';
      case 'id':
      default:
        return 'Apakah Anda yakin ingin keluar?';
    }
  }

  String get memberSince {
    switch (locale.languageCode) {
      case 'en':
        return 'Member Since';
      case 'ar':
        return 'عضو منذ';
      case 'id':
      default:
        return 'Member Sejak';
    }
  }

  // ==================== ABOUT ====================
  String get about {
    switch (locale.languageCode) {
      case 'en':
        return 'About';
      case 'ar':
        return 'حول';
      case 'id':
      default:
        return 'Tentang';
    }
  }

  String get aboutDescription {
    switch (locale.languageCode) {
      case 'en':
        return 'Smart Digital Clock is an Islamic application that helps you manage prayer times, learn Islamic knowledge, and calculate Islamic calendar dates.';
      case 'ar':
        return 'الساعة الرقمية الذكية هي تطبيق إسلامي يساعدك على إدارة أوقات الصلاة وتعلم المعرفة الإسلامية وحساب تواريخ التقويم الإسلامي.';
      case 'id':
      default:
        return 'Jam Digital Pintar adalah aplikasi Islami yang membantu Anda mengelola jadwal sholat, belajar ilmu Islami, dan menghitung tanggal kalender Hijriah.';
    }
  }

  String get version {
    switch (locale.languageCode) {
      case 'en':
        return 'Version';
      case 'ar':
        return 'الإصدار';
      case 'id':
      default:
        return 'Versi';
    }
  }

  String get developer {
    switch (locale.languageCode) {
      case 'en':
        return 'Developer';
      case 'ar':
        return 'المطور';
      case 'id':
      default:
        return 'Pengembang';
    }
  }

  String get mainFeatures {
    switch (locale.languageCode) {
      case 'en':
        return 'Main Features';
      case 'ar':
        return 'الميزات الرئيسية';
      case 'id':
      default:
        return 'Fitur Utama';
    }
  }

  String get copyright {
    switch (locale.languageCode) {
      case 'en':
        return '© 2026 Smart Digital Clock. All rights reserved.';
      case 'ar':
        return '© 2026 ساعة ذكية رقمية. جميع الحقوق محفوظة.';
      case 'id':
      default:
        return '© 2026 Smart Digital Clock. Semua hak dilindungi.';
    }
  }

  String get manageAccount {
    switch (locale.languageCode) {
      case 'en':
        return 'Manage Account';
      case 'ar':
        return 'إدارة الحساب';
      case 'id':
      default:
        return 'Kelola Akun';
    }
  }

  String get viewAndManageProfile {
    switch (locale.languageCode) {
      case 'en':
        return 'View and manage your account profile';
      case 'ar':
        return 'عرض وإدارة ملفك الشخصي';
      case 'id':
      default:
        return 'Lihat dan kelola profil akun Anda';
    }
  }

  String get changePassword {
    switch (locale.languageCode) {
      case 'en':
        return 'Change Password';
      case 'ar':
        return 'تغيير كلمة المرور';
      case 'id':
      default:
        return 'Ubah Password';
    }
  }

  String get updatePassword {
    switch (locale.languageCode) {
      case 'en':
        return 'Update your account password';
      case 'ar':
        return 'تحديث كلمة مرور حسابك';
      case 'id':
      default:
        return 'Perbarui kata sandi akun Anda';
    }
  }

  String get createNewAccount {
    switch (locale.languageCode) {
      case 'en':
        return 'Create New Account';
      case 'ar':
        return 'إنشاء حساب جديد';
      case 'id':
      default:
        return 'Buat Akun Baru';
    }
  }

  String get registerWithNewAccount {
    switch (locale.languageCode) {
      case 'en':
        return 'Register with a new account';
      case 'ar':
        return 'التسجيل برقم حساب جديد';
      case 'id':
      default:
        return 'Daftar dengan akun baru';
    }
  }

  String get prayerMethod {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayer Times Calculation Method';
      case 'ar':
        return 'طريقة حساب أوقات الصلاة';
      case 'id':
      default:
        return 'Metode Hisab Waktu Sholat';
    }
  }

  String get selectPrayerMethod {
    switch (locale.languageCode) {
      case 'en':
        return 'Select prayer time calculation method';
      case 'ar':
        return 'حدد طريقة حساب وقت الصلاة';
      case 'id':
      default:
        return 'Pilih metode perhitungan waktu sholat';
    }
  }

  String get aboutAppDescription {
    switch (locale.languageCode) {
      case 'en':
        return 'Version 1.0.0 | Smart Digital Clock';
      case 'ar':
        return 'الإصدار 1.0.0 | الساعة الرقمية الذكية';
      case 'id':
      default:
        return 'Versi 1.0.0 | Smart Digital Clock';
    }
  }

  String get privacy {
    switch (locale.languageCode) {
      case 'en':
        return 'Privacy Policy';
      case 'ar':
        return 'سياسة الخصوصية';
      case 'id':
      default:
        return 'Kebijakan Privasi';
    }
  }

  String get readPrivacy {
    switch (locale.languageCode) {
      case 'en':
        return 'Read our privacy policy';
      case 'ar':
        return 'اقرأ سياسة الخصوصية الخاصة بنا';
      case 'id':
      default:
        return 'Baca kebijakan privasi kami';
    }
  }

  String get help {
    switch (locale.languageCode) {
      case 'en':
        return 'Help & Support';
      case 'ar':
        return 'المساعدة والدعم';
      case 'id':
      default:
        return 'Bantuan & Dukungan';
    }
  }

  String get getHelp {
    switch (locale.languageCode) {
      case 'en':
        return 'Get help with the app';
      case 'ar':
        return 'احصل على المساعدة مع التطبيق';
      case 'id':
      default:
        return 'Dapatkan bantuan dengan aplikasi';
    }
  }

  String get appearance {
    switch (locale.languageCode) {
      case 'en':
        return 'Appearance';
      case 'ar':
        return 'المظهر';
      case 'id':
      default:
        return 'Tampilan';
    }
  }

  String get others {
    switch (locale.languageCode) {
      case 'en':
        return 'Others';
      case 'ar':
        return 'أخرى';
      case 'id':
      default:
        return 'Lainnya';
    }
  }

  String get account {
    switch (locale.languageCode) {
      case 'en':
        return 'Account';
      case 'ar':
        return 'الحساب';
      case 'id':
      default:
        return 'Akun';
    }
  }

  String get followSystemTheme {
    switch (locale.languageCode) {
      case 'en':
        return 'Follow system theme';
      case 'ar':
        return 'اتبع موضوع النظام';
      case 'id':
      default:
        return 'Ikuti tema sistem operasi';
    }
  }

  String get languageSuccessfullyChanged {
    switch (locale.languageCode) {
      case 'en':
        return 'Language successfully changed to';
      case 'ar':
        return 'تم تغيير اللغة بنجاح إلى';
      case 'id':
      default:
        return 'Bahasa berhasil diubah ke';
    }
  }

  // ==================== PROFILE PAGE ====================
  String get fullName {
    switch (locale.languageCode) {
      case 'en':
        return 'Full Name';
      case 'ar':
        return 'الاسم الكامل';
      case 'id':
      default:
        return 'Nama Lengkap';
    }
  }

  String get phoneNumber {
    switch (locale.languageCode) {
      case 'en':
        return 'Phone Number';
      case 'ar':
        return 'رقم الهاتف';
      case 'id':
      default:
        return 'Nomor Telepon';
    }
  }

  String get profileUpdatedSuccessfully {
    switch (locale.languageCode) {
      case 'en':
        return 'Profile updated successfully';
      case 'ar':
        return 'تم تحديث الملف الشخصي بنجاح';
      case 'id':
      default:
        return 'Profil berhasil diperbarui';
    }
  }

  String get saveChanges {
    switch (locale.languageCode) {
      case 'en':
        return 'Save Changes';
      case 'ar':
        return 'حفظ التغييرات';
      case 'id':
      default:
        return 'Simpan Perubahan';
    }
  }

  // ==================== SETTINGS PAGE - DIALOGS ====================
  String get changePasswordTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'Change Password';
      case 'ar':
        return 'تغيير كلمة المرور';
      case 'id':
      default:
        return 'Ubah Password';
    }
  }

  String get oldPassword {
    switch (locale.languageCode) {
      case 'en':
        return 'Old Password';
      case 'ar':
        return 'كلمة المرور القديمة';
      case 'id':
      default:
        return 'Password Lama';
    }
  }

  String get newPassword {
    switch (locale.languageCode) {
      case 'en':
        return 'New Password';
      case 'ar':
        return 'كلمة مرور جديدة';
      case 'id':
      default:
        return 'Password Baru';
    }
  }

  String get confirmPasswordLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Confirm Password';
      case 'ar':
        return 'تأكيد كلمة المرور';
      case 'id':
      default:
        return 'Konfirmasi Password';
    }
  }

  String get privacyPolicy {
    switch (locale.languageCode) {
      case 'en':
        return 'Privacy Policy';
      case 'ar':
        return 'سياسة الخصوصية';
      case 'id':
      default:
        return 'Kebijakan Privasi';
    }
  }

  String get helpAndSupport {
    switch (locale.languageCode) {
      case 'en':
        return 'Help & Support';
      case 'ar':
        return 'المساعدة والدعم';
      case 'id':
      default:
        return 'Bantuan & Dukungan';
    }
  }

  String get selectPrayerCalculationMethod {
    switch (locale.languageCode) {
      case 'en':
        return 'Select Prayer Calculation Method';
      case 'ar':
        return 'حدد طريقة حساب الصلاة';
      case 'id':
      default:
        return 'Pilih Metode Hisab';
    }
  }

  String get logoutTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'Logout?';
      case 'ar':
        return 'تسجيل الخروج؟';
      case 'id':
      default:
        return 'Keluar Akun?';
    }
  }

  String get logoutMessage {
    switch (locale.languageCode) {
      case 'en':
        return 'Are you sure you want to logout? Your settings will remain saved.';
      case 'ar':
        return 'هل أنت متأكد أنك تريد تسجيل الخروج؟ ستبقى إعداداتك محفوظة.';
      case 'id':
      default:
        return 'Apakah Anda yakin ingin keluar? Pengaturan Anda akan tetap tersimpan.';
    }
  }

  String get understand {
    switch (locale.languageCode) {
      case 'en':
        return 'Understand';
      case 'ar':
        return 'أفهم';
      case 'id':
      default:
        return 'Mengerti';
    }
  }

  String get close {
    switch (locale.languageCode) {
      case 'en':
        return 'Close';
      case 'ar':
        return 'إغلاق';
      case 'id':
      default:
        return 'Tutup';
    }
  }

  String get logoutButton {
    switch (locale.languageCode) {
      case 'en':
        return 'Logout';
      case 'ar':
        return 'تسجيل الخروج';
      case 'id':
      default:
        return 'Keluar';
    }
  }

  // ==================== SETTINGS PAGE - NOTIFICATION SECTION ====================
  String get enableNotificationsLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Enable Notifications';
      case 'ar':
        return 'تفعيل الإخطارات';
      case 'id':
      default:
        return 'Aktifkan Notifikasi';
    }
  }

  String get enableNotificationsDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Receive notifications for prayer times';
      case 'ar':
        return 'تلقي إشعارات لأوقات الصلاة';
      case 'id':
      default:
        return 'Terima notifikasi untuk jadwal sholat';
    }
  }

  String get prayerRemindersLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayer Reminders';
      case 'ar':
        return 'تذكيرات الصلاة';
      case 'id':
      default:
        return 'Pengingat Sholat';
    }
  }

  String get prayerRemindersDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Notify 10 minutes before prayer time';
      case 'ar':
        return 'إخطار قبل 10 دقائق من وقت الصلاة';
      case 'id':
      default:
        return 'Notifikasi jadwal sholat 10 menit sebelum waktu';
    }
  }

  String get soundNotificationLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Sound Notification';
      case 'ar':
        return 'إخطار صوتي';
      case 'id':
      default:
        return 'Suara Notifikasi';
    }
  }

  String get soundNotificationDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Play sound when notification arrives';
      case 'ar':
        return 'تشغيل الصوت عند وصول الإخطار';
      case 'id':
      default:
        return 'Putar suara saat notifikasi masuk';
    }
  }

  String get vibrationLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Vibration';
      case 'ar':
        return 'الاهتزاز';
      case 'id':
      default:
        return 'Getaran';
    }
  }

  String get vibrationDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Enable vibration for notifications';
      case 'ar':
        return 'تفعيل الاهتزاز للإخطارات';
      case 'id':
      default:
        return 'Getaran saat notifikasi masuk';
    }
  }

  // ==================== SETTINGS PAGE - APPEARANCE SECTION ====================
  String get themeModeLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Theme Mode';
      case 'ar':
        return 'وضع المظهر';
      case 'id':
      default:
        return 'Mode Tema';
    }
  }

  String get useSystemThemeLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Use System Theme';
      case 'ar':
        return 'استخدام مظهر النظام';
      case 'id':
      default:
        return 'Gunakan Tema Sistem';
    }
  }

  String get useSystemThemeDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Follow operating system theme';
      case 'ar':
        return 'اتبع موضوع نظام التشغيل';
      case 'id':
      default:
        return 'Ikuti tema sistem operasi';
    }
  }

  String get timeFormatLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Time Format';
      case 'ar':
        return 'تنسيق الوقت';
      case 'id':
      default:
        return 'Format Waktu';
    }
  }

  // ==================== SETTINGS PAGE - ACCOUNT SECTION ====================
  String get manageAccountLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Manage Account';
      case 'ar':
        return 'إدارة الحساب';
      case 'id':
      default:
        return 'Kelola Akun';
    }
  }

  String get manageAccountDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'View and manage your account profile';
      case 'ar':
        return 'عرض وإدارة ملفك الشخصي';
      case 'id':
      default:
        return 'Lihat dan kelola profil akun Anda';
    }
  }

  String get changePasswordLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Change Password';
      case 'ar':
        return 'تغيير كلمة المرور';
      case 'id':
      default:
        return 'Ubah Password';
    }
  }

  String get changePasswordDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Update your account password';
      case 'ar':
        return 'تحديث كلمة مرور حسابك';
      case 'id':
      default:
        return 'Perbarui kata sandi akun Anda';
    }
  }

  String get createNewAccountLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Create New Account';
      case 'ar':
        return 'إنشاء حساب جديد';
      case 'id':
      default:
        return 'Buat Akun Baru';
    }
  }

  String get createNewAccountDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Register with a new account';
      case 'ar':
        return 'التسجيل برقم حساب جديد';
      case 'id':
      default:
        return 'Daftar dengan akun baru';
    }
  }

  // ==================== SETTINGS PAGE - PRAYER METHOD SECTION ====================
  String get prayerMethodLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayer Times Calculation Method';
      case 'ar':
        return 'طريقة حساب أوقات الصلاة';
      case 'id':
      default:
        return 'Metode Hisab Waktu Sholat';
    }
  }

  String get prayerMethodDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Select prayer time calculation method';
      case 'ar':
        return 'حدد طريقة حساب وقت الصلاة';
      case 'id':
      default:
        return 'Pilih metode perhitungan waktu sholat';
    }
  }

  // ==================== SETTINGS PAGE - OTHER SECTION ====================
  String get aboutAppLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'About App';
      case 'ar':
        return 'حول التطبيق';
      case 'id':
      default:
        return 'Tentang Aplikasi';
    }
  }

  String get aboutAppDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Version 1.0.0 | Smart Digital Clock';
      case 'ar':
        return 'الإصدار 1.0.0 | الساعة الرقمية الذكية';
      case 'id':
      default:
        return 'Versi 1.0.0 | Smart Digital Clock';
    }
  }

  String get privacyPolicyLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Privacy Policy';
      case 'ar':
        return 'سياسة الخصوصية';
      case 'id':
      default:
        return 'Kebijakan Privasi';
    }
  }

  String get privacyPolicyDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Read our privacy policy';
      case 'ar':
        return 'اقرأ سياسة الخصوصية الخاصة بنا';
      case 'id':
      default:
        return 'Baca kebijakan privasi kami';
    }
  }

  String get helpAndSupportLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Help & Support';
      case 'ar':
        return 'المساعدة والدعم';
      case 'id':
      default:
        return 'Bantuan & Dukungan';
    }
  }

  String get helpAndSupportDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Get help with the app';
      case 'ar':
        return 'احصل على المساعدة مع التطبيق';
      case 'id':
      default:
        return 'Dapatkan bantuan dengan aplikasi';
    }
  }

  // ==================== HELP DIALOG CONTENT ====================
  String get howToUseTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'How to Use';
      case 'ar':
        return 'كيفية الاستخدام';
      case 'id':
      default:
        return 'Cara Menggunakan';
    }
  }

  String get howToUseDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'The app displays prayer times based on your location. Enable notifications to get prayer schedule reminders.';
      case 'ar':
        return 'يعرض التطبيق أوقات الصلاة بناءً على موقعك. قم بتفعيل الإخطارات للحصول على تذكيرات جدول الصلاة.';
      case 'id':
      default:
        return 'Aplikasi menampilkan waktu sholat berdasarkan lokasi Anda. Aktifkan notifikasi untuk mendapat pengingat jadwal sholat.';
    }
  }

  String get themeSettingsTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'Theme Settings';
      case 'ar':
        return 'إعدادات المظهر';
      case 'id':
      default:
        return 'Pengaturan Tema';
    }
  }

  String get themeSettingsDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Choose Auto (follow system), Dark, or Light theme according to your preference.';
      case 'ar':
        return 'اختر Auto (اتبع النظام)، أو المظهر الداكن، أو الفاتح وفقاً لتفضيلك.';
      case 'id':
      default:
        return 'Pilih tema Otomatis (mengikuti sistem), Gelap, atau Terang sesuai preferensi Anda.';
    }
  }

  String get timeFormatHelpTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'Time Format';
      case 'ar':
        return 'صيغة الوقت';
      case 'id':
      default:
        return 'Format Waktu';
    }
  }

  String get timeFormatHelpDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Choose 12-hour display with AM/PM or 24-hour format.';
      case 'ar':
        return 'اختر عرض 12 ساعة مع AM/PM أو تنسيق 24 ساعة.';
      case 'id':
      default:
        return 'Pilih tampilan jam 12 jam dengan AM/PM atau 24 jam.';
    }
  }

  // ==================== PASSWORD DIALOG HINTS ====================
  String get enterCurrentPassword {
    switch (locale.languageCode) {
      case 'en':
        return 'Enter your current password';
      case 'ar':
        return 'أدخل كلمة المرور الحالية';
      case 'id':
      default:
        return 'Masukkan password saat ini';
    }
  }

  String get minimumSixCharacters {
    switch (locale.languageCode) {
      case 'en':
        return 'Minimum 6 characters';
      case 'ar':
        return 'الحد الأدنى 6 أحرف';
      case 'id':
      default:
        return 'Minimal 6 karakter';
    }
  }

  String get reenterNewPassword {
    switch (locale.languageCode) {
      case 'en':
        return 'Re-enter new password';
      case 'ar':
        return 'أعد إدخال كلمة المرور الجديدة';
      case 'id':
      default:
        return 'Masukkan ulang password baru';
    }
  }

  String get cancelButton {
    switch (locale.languageCode) {
      case 'en':
        return 'Cancel';
      case 'ar':
        return 'إلغاء';
      case 'id':
      default:
        return 'Batal';
    }
  }

  // Helper methods for localized date formatting
  String getDayName(int weekday) {
    // weekday: 1 = Monday, 7 = Sunday
    const idDays = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
    const enDays = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    const arDays = ['الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'];
    
    switch (locale.languageCode) {
      case 'en':
        return enDays[weekday - 1];
      case 'ar':
        return arDays[weekday - 1];
      case 'id':
      default:
        return idDays[weekday - 1];
    }
  }

  String getMonthName(int month) {
    // month: 1 = January, 12 = December
    const idMonths = ['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
    const enMonths = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    const arMonths = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'];
    
    switch (locale.languageCode) {
      case 'en':
        return enMonths[month - 1];
      case 'ar':
        return arMonths[month - 1];
      case 'id':
      default:
        return idMonths[month - 1];
    }
  }

  // Dashboard GPS Messages
  String get requestingGPSAccess {
    switch (locale.languageCode) {
      case 'en':
        return '⏳ Requesting GPS location access...';
      case 'ar':
        return '⏳ طلب الوصول إلى موقع GPS...';
      case 'id':
      default:
        return '⏳ Meminta akses lokasi GPS...';
    }
  }

  String get locationUpdatedSuccessfully {
    switch (locale.languageCode) {
      case 'en':
        return '✓ Location updated successfully';
      case 'ar':
        return '✓ تم تحديث الموقع بنجاح';
      case 'id':
      default:
        return '✓ Lokasi berhasil diperbarui';
    }
  }

  String get prayerTimeUpdated {
    switch (locale.languageCode) {
      case 'en':
        return '✓ Prayer schedule has been updated';
      case 'ar':
        return '✓ تم تحديث جدول الصلاة';
      case 'id':
      default:
        return '✓ Jadwal sholat telah diperbarui';
    }
  }

  String get failedToGetLocation {
    switch (locale.languageCode) {
      case 'en':
        return '✗ Failed to get GPS location.';
      case 'ar':
        return '✗ فشل في الحصول على موقع GPS.';
      case 'id':
      default:
        return '✗ Gagal mendapatkan lokasi GPS.';
    }
  }

  String get gpsErrorDetails {
    switch (locale.languageCode) {
      case 'en':
        return 'Make sure:\n1. Location permission is granted\n2. GPS is enabled\n3. GPS signal is strong';
      case 'ar':
        return 'تأكد من:\n1. تم منح إذن الموقع\n2. GPS مفعل\n3. إشارة GPS قوية';
      case 'id':
      default:
        return 'Pastikan:\n1. Izin lokasi sudah diberikan\n2. GPS perangkat aktif\n3. Signal GPS kuat';
    }
  }

  // Dashboard Menu Labels
  String get profileMenuLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Profile';
      case 'ar':
        return 'الملف الشخصي';
      case 'id':
      default:
        return 'Profil';
    }
  }

  String get settingsMenuLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Settings';
      case 'ar':
        return 'الإعدادات';
      case 'id':
      default:
        return 'Pengaturan';
    }
  }

  String get aboutMenuLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'About Application';
      case 'ar':
        return 'عن التطبيق';
      case 'id':
      default:
        return 'Tentang Aplikasi';
    }
  }

  String get logoutMenuLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Logout';
      case 'ar':
        return 'تسجيل الخروج';
      case 'id':
      default:
        return 'Keluar';
    }
  }

  String get requestAccessButton {
    switch (locale.languageCode) {
      case 'en':
        return 'Request Access';
      case 'ar':
        return 'طلب الوصول';
      case 'id':
      default:
        return 'Minta Akses';
    }
  }

  // Prayer/Doa Pages Titles
  String get doaAfterSubuh {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers After Subuh';
      case 'ar':
        return 'الأدعية بعد الفجر';
      case 'id':
      default:
        return 'Doa Setelah Sholat Subuh';
    }
  }

  String get doaAfterDhuhr {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers After Dhuhr';
      case 'ar':
        return 'الأدعية بعد الظهر';
      case 'id':
      default:
        return 'Doa Setelah Sholat Dzuhur';
    }
  }

  String get doaAfterAsr {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers After Asr';
      case 'ar':
        return 'الأدعية بعد العصر';
      case 'id':
      default:
        return 'Doa Setelah Sholat Ashar';
    }
  }

  String get doaAfterMaghrib {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers After Maghrib';
      case 'ar':
        return 'الأدعية بعد المغرب';
      case 'id':
      default:
        return 'Doa Setelah Sholat Maghrib';
    }
  }

  String get doaAfterIsha {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers After Isha';
      case 'ar':
        return 'الأدعية بعد العشاء';
      case 'id':
      default:
        return 'Doa Setelah Sholat Isya';
    }
  }

  String get doaSholat {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers During Prayer';
      case 'ar':
        return 'الأدعية أثناء الصلاة';
      case 'id':
      default:
        return 'Doa Saat Sholat';
    }
  }

  String get doaAzanSubuh {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers at Azan Subuh';
      case 'ar':
        return 'الأدعية عند أذان الفجر';
      case 'id':
      default:
        return 'Doa Saat Adzan Subuh';
    }
  }

  String get doaAzanDhuhr {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers at Azan Dhuhr';
      case 'ar':
        return 'الأدعية عند أذان الظهر';
      case 'id':
      default:
        return 'Doa Saat Adzan Dzuhur';
    }
  }

  String get doaAzanAsr {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers at Azan Asr';
      case 'ar':
        return 'الأدعية عند أذان العصر';
      case 'id':
      default:
        return 'Doa Saat Adzan Ashar';
    }
  }

  String get doaAzanMaghrib {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers at Azan Maghrib';
      case 'ar':
        return 'الأدعية عند أذان المغرب';
      case 'id':
      default:
        return 'Doa Saat Adzan Maghrib';
    }
  }

  String get doaAzanIsha {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers at Azan Isha';
      case 'ar':
        return 'الأدعية عند أذان العشاء';
      case 'id':
      default:
        return 'Doa Saat Adzan Isya';
    }
  }

  String get doaAzanAfter {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayers After Azan';
      case 'ar':
        return 'الأدعية بعد الأذان';
      case 'id':
      default:
        return 'Doa Setelah Adzan';
    }
  }

  String get doaAzanGeneral {
    switch (locale.languageCode) {
      case 'en':
        return 'Azan Prayers';
      case 'ar':
        return 'أدعية الأذان';
      case 'id':
      default:
        return 'Doa Adzan';
    }
  }

  // Prayer Time Pages Titles
  String get prayerTimeSubuh {
    switch (locale.languageCode) {
      case 'en':
        return 'Subuh Prayer Time';
      case 'ar':
        return 'وقت صلاة الفجر';
      case 'id':
      default:
        return 'Jadwal Sholat Subuh';
    }
  }

  String get prayerTimeDhuhr {
    switch (locale.languageCode) {
      case 'en':
        return 'Dhuhr Prayer Time';
      case 'ar':
        return 'وقت صلاة الظهر';
      case 'id':
      default:
        return 'Jadwal Sholat Dzuhur';
    }
  }

  String get prayerTimeAsr {
    switch (locale.languageCode) {
      case 'en':
        return 'Asr Prayer Time';
      case 'ar':
        return 'وقت صلاة العصر';
      case 'id':
      default:
        return 'Jadwal Sholat Ashar';
    }
  }

  String get prayerTimeMaghrib {
    switch (locale.languageCode) {
      case 'en':
        return 'Maghrib Prayer Time';
      case 'ar':
        return 'وقت صلاة المغرب';
      case 'id':
      default:
        return 'Jadwal Sholat Maghrib';
    }
  }

  String get prayerTimeIsha {
    switch (locale.languageCode) {
      case 'en':
        return 'Isha Prayer Time';
      case 'ar':
        return 'وقت صلاة العشاء';
      case 'id':
      default:
        return 'Jadwal Sholat Isya';
    }
  }

  // Kiblat & Tasbeeh
  String get loadingLocation {
    switch (locale.languageCode) {
      case 'en':
        return 'Getting automatic location...';
      case 'ar':
        return 'جاري الحصول على الموقع التلقائي...';
      case 'id':
      default:
        return 'Mengambil lokasi otomatis...';
    }
  }

  String get continueButton {
    switch (locale.languageCode) {
      case 'en':
        return 'Continue';
      case 'ar':
        return 'متابعة';
      case 'id':
      default:
        return 'Lanjutkan';
    }
  }

  String get resetCounterButton {
    switch (locale.languageCode) {
      case 'en':
        return 'Reset Counter';
      case 'ar':
        return 'إعادة تعيين العداد';
      case 'id':
      default:
        return 'Hitung Ulang';
    }
  }

  // Additional Dashboard Strings
  String get appTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'Smart Digital Clock';
      case 'ar':
        return 'ساعة رقمية ذكية';
      case 'id':
      default:
        return 'Smart Digital Clock';
    }
  }

  String get prayerTimeNotAvailable {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayer Schedule Not Available';
      case 'ar':
        return 'جدول الصلاة غير متاح';
      case 'id':
      default:
        return 'Jadwal Waktu Sholat Belum Tersedia';
    }
  }

  String get clickRequestAccess {
    switch (locale.languageCode) {
      case 'en':
        return 'Click the "Request Access" button above to get your location';
      case 'ar':
        return 'انقر على زر "طلب الوصول" أعلاه للحصول على موقعك';
      case 'id':
      default:
        return 'Klik tombol "Minta Akses" di atas untuk mendapatkan lokasi Anda';
    }
  }

  String get noLocationSet {
    switch (locale.languageCode) {
      case 'en':
        return 'No Location Set';
      case 'ar':
        return 'لم يتم تعيين الموقع';
      case 'id':
      default:
        return 'Belum Ada Lokasi';
    }
  }

  String get errorMessage {
    switch (locale.languageCode) {
      case 'en':
        return 'Error';
      case 'ar':
        return 'خطأ';
      case 'id':
      default:
        return 'Error';
    }
  }

  String get doaAdzan {
    switch (locale.languageCode) {
      case 'en':
        return 'Doa When Hearing Adzan';
      case 'ar':
        return 'دعاء عند سماع الأذان';
      case 'id':
      default:
        return 'Doa Saat Mendengar Adzan';
    }
  }

  String get doaAdzanSetelah {
    switch (locale.languageCode) {
      case 'en':
        return 'Doa After Hearing Adzan';
      case 'ar':
        return 'الدعاء بعد الأذان';
      case 'id':
      default:
        return 'Doa Setelah Mendengar Adzan';
    }
  }

  String get doaAdzanDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Supplication when hearing the call to prayer';
      case 'ar':
        return 'الدعاء عند سماع نداء الأذان';
      case 'id':
      default:
        return 'Bacaan doa saat adzan berkumandang';
    }
  }

  String get doaAdzanSetelahDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Supplication after the adzan ends';
      case 'ar':
        return 'الدعاء بعد انتهاء الأذان';
      case 'id':
      default:
        return 'Bacaan doa setelah adzan selesai';
    }
  }

  String get doaSholatDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Supplication after prayer for all prayer times';
      case 'ar':
        return 'الدعاء بعد الصلاة لجميع أوقات الصلاة';
      case 'id':
      default:
        return 'Bacaan doa setelah sholat untuk semua waktu';
    }
  }

  String get tasbeehDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Count your remembrance of Allah with precision';
      case 'ar':
        return 'عد تكبيرات التسبيح بشكل مثالي';
      case 'id':
      default:
        return 'Hitung bacaan dzikir dengan sempurna';
    }
  }

  String get selamatPagi {
    switch (locale.languageCode) {
      case 'en':
        return 'Good Morning';
      case 'ar':
        return 'صباح الخير';
      case 'id':
      default:
        return 'Selamat Pagi';
    }
  }

  String get selamatSiang {
    switch (locale.languageCode) {
      case 'en':
        return 'Good Afternoon';
      case 'ar':
        return 'مساء الخير';
      case 'id':
      default:
        return 'Selamat Siang';
    }
  }

  String get selamatSore {
    switch (locale.languageCode) {
      case 'en':
        return 'Good Evening';
      case 'ar':
        return 'مساء الخير';
      case 'id':
      default:
        return 'Selamat Sore';
    }
  }

  String get selamatMalam {
    switch (locale.languageCode) {
      case 'en':
        return 'Good Night';
      case 'ar':
        return 'تصبح على خير';
      case 'id':
      default:
        return 'Selamat Malam';
    }
  }

  String get doaWhenHearingAdzan {
    switch (locale.languageCode) {
      case 'en':
        return 'Doa When Hearing Adzan';
      case 'ar':
        return 'دعاء سماع الأذان';
      case 'id':
      default:
        return 'Doa Saat Mendengar Adzan';
    }
  }

  String get doaAfterHearingAdzan {
    switch (locale.languageCode) {
      case 'en':
        return 'Doa After Hearing Adzan';
      case 'ar':
        return 'دعاء بعد الأذان';
      case 'id':
      default:
        return 'Doa Setelah Mendengar Adzan';
    }
  }

  String get tipsLabel {
    switch (locale.languageCode) {
      case 'en':
        return 'Tips:';
      case 'ar':
        return 'نصائح:';
      case 'id':
      default:
        return 'Tips:';
    }
  }

  String get repeatAfterAdzan {
    switch (locale.languageCode) {
      case 'en':
        return 'Repeat the doa after the adzan finishes';
      case 'ar':
        return 'كرر الدعاء بعد انتهاء الأذان';
      case 'id':
      default:
        return 'Ulangi doa setelah selesai adzan';
    }
  }

  String get concentrateWhileReciting {
    switch (locale.languageCode) {
      case 'en':
        return 'Concentrate while reciting the prayer';
      case 'ar':
        return 'ركز أثناء قراءة الدعاء';
      case 'id':
      default:
        return 'Konsentrasikan hati ketika membaca doa';
    }
  }

  String get readInArabicAndTranslation {
    switch (locale.languageCode) {
      case 'en':
        return 'Read in Arabic and understand the meaning';
      case 'ar':
        return 'اقرأ باللغة العربية وافهم المعنى';
      case 'id':
      default:
        return 'Bacalah dalam bahasa Arab dan pahami maknanya';
    }
  }

  String get raiseHandWhilePraying {
    switch (locale.languageCode) {
      case 'en':
        return 'Raise your hands while praying';
      case 'ar':
        return 'ارفع يديك أثناء الدعاء';
      case 'id':
      default:
        return 'Angkat kedua tangan sambil berdoa';
    }
  }

  String get reciteDuringAzanFinish {
    switch (locale.languageCode) {
      case 'en':
        return 'Recite this doa after the adzan finishes';
      case 'ar':
        return 'اقرأ هذا الدعاء بعد انتهاء الأذان';
      case 'id':
      default:
        return 'Bacakan doa ini setelah adzan selesai';
    }
  }

  String get readWithHumility {
    switch (locale.languageCode) {
      case 'en':
        return 'It is better to read this doa with humility';
      case 'ar':
        return 'من الأفضل قراءة هذا الدعاء بخشوع';
      case 'id':
      default:
        return 'Lebih utama untuk membaca doa ini dengan khusyuk';
    }
  }

  String get sincereNeed {
    switch (locale.languageCode) {
      case 'en':
        return 'Complete it with sincere intentions for Allah';
      case 'ar':
        return 'أكمله بنية صادقة لله';
      case 'id':
      default:
        return 'Sempurnakanmu dengan niat yang ikhlas untuk Allah';
    }
  }

  String get countDzikrYourself {
    switch (locale.languageCode) {
      case 'en':
        return 'Count your dhikr recitations perfectly';
      case 'ar':
        return 'احسب تسبيحك بشكل مثالي';
      case 'id':
      default:
        return 'Hitung bacaan dzikir Anda dengan sempurna';
    }
  }

  String get targetReached {
    switch (locale.languageCode) {
      case 'en':
        return 'Target Reached!';
      case 'ar':
        return 'تم الوصول إلى الهدف!';
      case 'id':
      default:
        return 'Target Tercapai!';
    }
  }

  String get congratulations {
    switch (locale.languageCode) {
      case 'en':
        return 'Congratulations!';
      case 'ar':
        return 'مبروك!';
      case 'id':
      default:
        return 'Selamat!';
    }
  }

  String get resetAll {
    switch (locale.languageCode) {
      case 'en':
        return 'Reset All';
      case 'ar':
        return 'إعادة تعيين الكل';
      case 'id':
      default:
        return 'Reset Semua';
    }
  }

  String get tipsImportant {
    switch (locale.languageCode) {
      case 'en':
        return 'Tips Important';
      case 'ar':
        return 'نصائح مهمة';
      case 'id':
      default:
        return 'Tips Penting';
    }
  }

  String get recite33Times {
    switch (locale.languageCode) {
      case 'en':
        return 'Recite each dhikr 33 times';
      case 'ar':
        return 'اقرأ كل تسبيح 33 مرة';
      case 'id':
      default:
        return 'Bacakan masing-masing dzikir sebanyak 33 kali';
    }
  }

  String get standard33Target {
    switch (locale.languageCode) {
      case 'en':
        return 'Standard target: 33 Subhanallah, 33 Alhamdulillah, 33 Allahu Akbar';
      case 'ar':
        return 'الهدف المعياري: 33 سبحان الله و 33 الحمد لله و 33 الله أكبر';
      case 'id':
      default:
        return 'Target standar: 33 Subhanallah, 33 Alhamdulillah, 33 Allahu Akbar';
    }
  }

  String get afterEachPrayer {
    switch (locale.languageCode) {
      case 'en':
        return 'Can be performed after each of the five daily prayers';
      case 'ar':
        return 'يمكن إجراؤها بعد كل من الصلوات الخمس';
      case 'id':
      default:
        return 'Dapat dilakukan setelah setiap sholat lima waktu';
    }
  }

  String get focusOnMeaning {
    switch (locale.languageCode) {
      case 'en':
        return 'Focus on the meaning and sincerity in remembrance';
      case 'ar':
        return 'ركز على المعنى والخشوع في الذكر';
      case 'id':
      default:
        return 'Fokuslah pada makna dan khusyunya dalam berdzikir';
    }
  }

  String get pressButtonThenCount {
    switch (locale.languageCode) {
      case 'en':
        return 'Press the button for each recitation to count';
      case 'ar':
        return 'اضغط الزر لكل قراءة للعد';
      case 'id':
      default:
        return 'Tekan tombol untuk menambah counter setiap bacaan';
    }
  }

  String get tasbeehCounter {
    switch (locale.languageCode) {
      case 'en':
        return 'Tasbeeh Counter';
      case 'ar':
        return 'عداد التسبيح';
      case 'id':
      default:
        return 'Tasbeeh Counter';
    }
  }

  String get tasbeehTips {
    switch (locale.languageCode) {
      case 'en':
        return 'Tasbeeh Tips';
      case 'ar':
        return 'نصائح التسبيح';
      case 'id':
      default:
        return 'Tips Tasbeeh';
    }
  }

  String get prayerTime {
    switch (locale.languageCode) {
      case 'en':
        return 'Prayer Time';
      case 'ar':
        return 'وقت الصلاة';
      case 'id':
      default:
        return 'Waktu Sholat';
    }
  }

  String get doa {
    switch (locale.languageCode) {
      case 'en':
        return 'Doa';
      case 'ar':
        return 'دعاء';
      case 'id':
      default:
        return 'Doa';
    }
  }

  String get arabicText {
    switch (locale.languageCode) {
      case 'en':
        return 'Arabic Text';
      case 'ar':
        return 'النص العربي';
      case 'id':
      default:
        return 'Doa Arab';
    }
  }

  String get transliteration {
    switch (locale.languageCode) {
      case 'en':
        return 'Transliteration';
      case 'ar':
        return 'النطق';
      case 'id':
      default:
        return 'Transliterasi';
    }
  }

  String get meaning {
    switch (locale.languageCode) {
      case 'en':
        return 'Meaning';
      case 'ar':
        return 'المعنى';
      case 'id':
      default:
        return 'Arti/Terjemahan';
    }
  }

  String get repeatAfterPrayer {
    switch (locale.languageCode) {
      case 'en':
        return 'Repeat this doa after each prayer';
      case 'ar':
        return 'كرر هذا الدعاء بعد كل صلاة';
      case 'id':
      default:
        return 'Bacakan doa ini setelah sholat';
    }
  }

  String get concentrateWhilePraying {
    switch (locale.languageCode) {
      case 'en':
        return 'Concentrate while praying';
      case 'ar':
        return 'ركز أثناء الصلاة';
      case 'id':
      default:
        return 'Konsentrasikan hati ketika membaca doa';
    }
  }

  String get understandTheMeaning {
    switch (locale.languageCode) {
      case 'en':
        return 'Understand the meaning of your prayer';
      case 'ar':
        return 'افهم معنى دعائك';
      case 'id':
      default:
        return 'Pahami makna dari doa Anda';
    }
  }

  String get doaAdzanMeaning {
    switch (locale.languageCode) {
      case 'en':
        return 'O Allah, Lord of this perfect call and of the prayer about to be offered, grant Muhammad the wasilah and the fadilah, and raise him to the maqam mahmud which You have promised him.';
      case 'ar':
        return 'اللهم رب هذه الدعوة التامة والصلاة القائمة، آت محمداً الوسيلة والفضيلة، وابعثه مقاماً محموداً الذي وعدته.';
      case 'id':
      default:
        return 'Ya Allah, Tuhan dari do\'a yang sempurna ini dan shalat yang akan didirikan, berikanlah kepada Muhammad kedudukan yang mulia dan kelebihan, dan bangkitlah dia ke tempat yang terpuji yang telah Engkau janjikan.';
    }
  }

  String get doaAdzanAfterMeaning {
    switch (locale.languageCode) {
      case 'en':
        return 'O Allah, send prayers upon Muhammad and the family of Muhammad, as You sent prayers upon Ibrahim and the family of Ibrahim. Indeed, You are Praiseworthy and Glorious.';
      case 'ar':
        return 'اللهم صل على محمد وعلى آل محمد كما صليت على إبراهيم وعلى آل إبراهيم، إنك حميد مجيد.';
      case 'id':
      default:
        return 'Ya Allah, bershalawatlah kepada Muhammad dan keluarga Muhammad, sebagaimana Engkau telah bershalawat kepada Ibrahim dan keluarga Ibrahim. Sesungguhnya Engkau adalah Maha Terpuji, Maha Agung.';
    }
  }

  String get doaSholatMeaning {
    switch (locale.languageCode) {
      case 'en':
        return 'O Allah, You are the Giver of peace and from You comes peace. Blessed are You, O Possessor of majesty and honor.';
      case 'ar':
        return 'اللهم أنت السلام ومنك السلام تباركت يا ذا الجلال والإكرام.';
      case 'id':
      default:
        return 'Ya Allah, Engkau adalah pemberi kedamaian dan dari Engkau datang kedamaian. Engkau Maha Mulia dan Maha Berkati, wahai Pemilik keagungan dan kemuliaan.';
    }
  }

  String get astaghfirullahMeaning {
    switch (locale.languageCode) {
      case 'en':
        return 'I seek forgiveness from Allah (I am repenting to Allah from my sins).';
      case 'ar':
        return 'أستغفر الله (أي أتوب إلى الله من ذنوبي).';
      case 'id':
      default:
        return 'Saya memohon ampun kepada Allah (Saya bertobat kepada Allah dari dosa-dosa saya).';
    }
  }

  // ==================== HIJRI MONTHS ====================
  String get hijriMonthMuharram {
    switch (locale.languageCode) {
      case 'en':
        return 'Muharram';
      case 'ar':
        return 'محرم';
      case 'id':
      default:
        return 'Muharram';
    }
  }

  String get hijriMonthSafar {
    switch (locale.languageCode) {
      case 'en':
        return 'Safar';
      case 'ar':
        return 'صفر';
      case 'id':
      default:
        return 'Safar';
    }
  }

  String get hijriMonthRabiul {
    switch (locale.languageCode) {
      case 'en':
        return 'Rabi\'ul Awwal';
      case 'ar':
        return 'ربيع الأول';
      case 'id':
      default:
        return 'Rabiul Awwal';
    }
  }

  String get hijriMonthRabiulAkhir {
    switch (locale.languageCode) {
      case 'en':
        return 'Rabi\'ul Akhir';
      case 'ar':
        return 'ربيع الآخر';
      case 'id':
      default:
        return 'Rabiul Akhir';
    }
  }

  String get hijriMonthJumadilAwwal {
    switch (locale.languageCode) {
      case 'en':
        return 'Jumada al-Awwal';
      case 'ar':
        return 'جمادى الأولى';
      case 'id':
      default:
        return 'Jumadil Awwal';
    }
  }

  String get hijriMonthJumadilAkhir {
    switch (locale.languageCode) {
      case 'en':
        return 'Jumada al-Akhirah';
      case 'ar':
        return 'جمادى الآخرة';
      case 'id':
      default:
        return 'Jumadil Akhir';
    }
  }

  String get hijriMonthRajab {
    switch (locale.languageCode) {
      case 'en':
        return 'Rajab';
      case 'ar':
        return 'رجب';
      case 'id':
      default:
        return 'Rajab';
    }
  }

  String get hijriMonthSyaban {
    switch (locale.languageCode) {
      case 'en':
        return 'Sha\'ban';
      case 'ar':
        return 'شعبان';
      case 'id':
      default:
        return 'Syaban';
    }
  }

  String get hijriMonthRamadhan {
    switch (locale.languageCode) {
      case 'en':
        return 'Ramadhan';
      case 'ar':
        return 'رمضان';
      case 'id':
      default:
        return 'Ramadhan';
    }
  }

  String get hijriMonthSyawal {
    switch (locale.languageCode) {
      case 'en':
        return 'Shawwal';
      case 'ar':
        return 'شوال';
      case 'id':
      default:
        return 'Syawal';
    }
  }

  String get hijriMonthDzulQaidah {
    switch (locale.languageCode) {
      case 'en':
        return 'Dhu al-Qi\'dah';
      case 'ar':
        return 'ذو القعدة';
      case 'id':
      default:
        return 'Dzul Qaidah';
    }
  }

  String get hijriMonthDzulHijjah {
    switch (locale.languageCode) {
      case 'en':
        return 'Dhu al-Hijjah';
      case 'ar':
        return 'ذو الحجة';
      case 'id':
      default:
        return 'Dzul Hijjah';
    }
  }

  // ==================== SIGNUP PAGE ====================
  String get signupTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'Create New Account';
      case 'ar':
        return 'إنشاء حساب جديد';
      case 'id':
      default:
        return 'Buat Akun Baru';
    }
  }

  String get joinUs {
    switch (locale.languageCode) {
      case 'en':
        return 'Join Us';
      case 'ar':
        return 'انضم إلينا';
      case 'id':
      default:
        return 'Bergabunglah dengan Kami';
    }
  }

  // ==================== AUDIO NOTIFICATION SETTINGS ====================
  String get useDefaultSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Use Default Adhan Sound';
      case 'ar':
        return 'استخدم صوت الأذان الافتراضي';
      case 'id':
      default:
        return 'Gunakan Suara Adzan Bawaan';
    }
  }

  String get useDefaultSoundDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Play default Adhan when notification arrives';
      case 'ar':
        return 'تشغيل الأذان الافتراضي عند وصول الإخطار';
      case 'id':
      default:
        return 'Putar suara Adzan bawaan saat notifikasi masuk';
    }
  }

  String get useCustomSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Use Custom Sound';
      case 'ar':
        return 'استخدم صوت مخصص';
      case 'id':
      default:
        return 'Gunakan Suara Kustom';
    }
  }

  String get useCustomSoundDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Choose a sound file from your device';
      case 'ar':
        return 'اختر ملف صوت من جهازك';
      case 'id':
      default:
        return 'Pilih file suara dari perangkat Anda';
    }
  }

  String get noSoundSelected {
    switch (locale.languageCode) {
      case 'en':
        return 'No Custom Sound Selected';
      case 'ar':
        return 'لم يتم اختيار صوت مخصص';
      case 'id':
      default:
        return 'Tidak Ada Suara Kustom Dipilih';
    }
  }

  String get soundSelected {
    switch (locale.languageCode) {
      case 'en':
        return 'Sound Selected';
      case 'ar':
        return 'تم اختيار الصوت';
      case 'id':
      default:
        return 'Suara Dipilih';
    }
  }

  String get soundVolume {
    switch (locale.languageCode) {
      case 'en':
        return 'Sound Volume';
      case 'ar':
        return 'مستوى الصوت';
      case 'id':
      default:
        return 'Volume Suara';
    }
  }

  String get testSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Test Sound';
      case 'ar':
        return 'اختبر الصوت';
      case 'id':
      default:
        return 'Coba Suara';
    }
  }

  String get createAccountDescription {
    switch (locale.languageCode) {
      case 'en':
        return 'Create a new account to use full features';
      case 'ar':
        return 'إنشاء حساب جديد لاستخدام جميع الميزات';
      case 'id':
      default:
        return 'Buat akun baru untuk menggunakan fitur lengkap';
    }
  }

  // ==================== ABOUT PAGE ====================
  String get aboutPageTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'About Application';
      case 'ar':
        return 'حول التطبيق';
      case 'id':
      default:
        return 'Tentang Aplikasi';
    }
  }

  String get appVersion {
    switch (locale.languageCode) {
      case 'en':
        return 'Version 1.0.0';
      case 'ar':
        return 'الإصدار 1.0.0';
      case 'id':
      default:
        return 'Versi 1.0.0';
    }
  }

  String get description {
    switch (locale.languageCode) {
      case 'en':
        return 'Description';
      case 'ar':
        return 'الوصف';
      case 'id':
      default:
        return 'Deskripsi';
    }
  }

  // ==================== PRIVACY POLICY ====================
  String get privacyPolicyContent {
    switch (locale.languageCode) {
      case 'en':
        return 'Smart Digital Clock respects user privacy. Location data, prayer preferences, and settings are stored locally on your device.\n\n'
            '• We do not collect personal data without consent\n'
            '• Location data is only used to determine prayer times\n'
            '• Settings are stored using SharedPreferences\n'
            '• This application has no internet access for data tracking';
      case 'ar':
        return 'تحترم ساعة ذكية رقمية خصوصية المستخدم. يتم تخزين بيانات الموقع وتفضيلات الصلاة والإعدادات محليًا على جهازك.\n\n'
            '• نحن لا نجمع البيانات الشخصية بدون موافقة\n'
            '• يتم استخدام بيانات الموقع فقط لتحديد أوقات الصلاة\n'
            '• يتم تخزين الإعدادات باستخدام SharedPreferences\n'
            '• هذا التطبيق لا يحتوي على وصول إلى الإنترنت لتتبع البيانات';
      case 'id':
      default:
        return 'Smart Digital Clock menghormati privasi pengguna. Data lokasi, preferensi sholat, dan pengaturan disimpan secara lokal di perangkat Anda.\n\n'
            '• Kami tidak mengumpulkan data pribadi tanpa persetujuan\n'
            '• Data lokasi hanya digunakan untuk menentukan waktu sholat\n'
            '• Pengaturan disimpan menggunakan SharedPreferences\n'
            '• Aplikasi ini tidak memiliki akses internet untuk data tracking';
    }
  }
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .map((l) => l.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return Future.value(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => true;
}

// ==================== AUDIO NOTIFICATION SETTINGS ====================
extension AudioLocalizationExtension on AppLocalizations {
  String get notificationSoundTitle {
    switch (locale.languageCode) {
      case 'en':
        return 'Notification Sound';
      case 'ar':
        return 'صوت الإخطار';
      case 'id':
      default:
        return 'Suara Notifikasi';
    }
  }

  String get selectNotificationSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Select Notification Sound';
      case 'ar':
        return 'اختر صوت الإخطار';
      case 'id':
      default:
        return 'Pilih Suara Notifikasi';
    }
  }

  String get useDefaultSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Use Default Adhan Sound';
      case 'ar':
        return 'استخدم صوت الأذان الافتراضي';
      case 'id':
      default:
        return 'Gunakan Suara Adzan Bawaan';
    }
  }

  String get useDefaultSoundDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Play default Adhan when notification arrives';
      case 'ar':
        return 'تشغيل الأذان الافتراضي عند وصول الإخطار';
      case 'id':
      default:
        return 'Putar suara Adzan bawaan saat notifikasi masuk';
    }
  }

  String get useCustomSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Use Custom Sound';
      case 'ar':
        return 'استخدم صوت مخصص';
      case 'id':
      default:
        return 'Gunakan Suara Kustom';
    }
  }

  String get useCustomSoundDesc {
    switch (locale.languageCode) {
      case 'en':
        return 'Choose a sound file from your device';
      case 'ar':
        return 'اختر ملف صوت من جهازك';
      case 'id':
      default:
        return 'Pilih file suara dari perangkat Anda';
    }
  }

  String get selectSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Select Sound';
      case 'ar':
        return 'اختر الصوت';
      case 'id':
      default:
        return 'Pilih Suara';
    }
  }

  String get testSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Test Sound';
      case 'ar':
        return 'اختبر الصوت';
      case 'id':
      default:
        return 'Coba Suara';
    }
  }

  String get soundVolume {
    switch (locale.languageCode) {
      case 'en':
        return 'Sound Volume';
      case 'ar':
        return 'مستوى الصوت';
      case 'id':
      default:
        return 'Volume Suara';
    }
  }

  String get adjustVolume {
    switch (locale.languageCode) {
      case 'en':
        return 'Adjust notification sound volume';
      case 'ar':
        return 'اضبط مستوى صوت الإخطار';
      case 'id':
      default:
        return 'Atur volume suara notifikasi';
    }
  }

  String get soundSelected {
    switch (locale.languageCode) {
      case 'en':
        return 'Sound Selected';
      case 'ar':
        return 'تم اختيار الصوت';
      case 'id':
      default:
        return 'Suara Dipilih';
    }
  }

  String get soundFileError {
    switch (locale.languageCode) {
      case 'en':
        return 'Error loading sound file. Please try another file.';
      case 'ar':
        return 'خطأ في تحميل ملف الصوت. يرجى محاولة ملف آخر.';
      case 'id':
      default:
        return 'Gagal memuat file suara. Silakan coba file lain.';
    }
  }

  String get defaultAdhanSound {
    switch (locale.languageCode) {
      case 'en':
        return 'Default Adhan Sound';
      case 'ar':
        return 'صوت الأذان الافتراضي';
      case 'id':
      default:
        return 'Suara Adzan Bawaan';
    }
  }

  String get customSoundFile {
    switch (locale.languageCode) {
      case 'en':
        return 'Custom Sound File';
      case 'ar':
        return 'ملف الصوت المخصص';
      case 'id':
      default:
        return 'File Suara Kustom';
    }
  }

  String get noSoundSelected {
    switch (locale.languageCode) {
      case 'en':
        return 'No Custom Sound Selected';
      case 'ar':
        return 'لم يتم اختيار صوت مخصص';
      case 'id':
      default:
        return 'Tidak Ada Suara Kustom Dipilih';
    }
  }

  String get notificationSoundSettings {
    switch (locale.languageCode) {
      case 'en':
        return 'Notification Sound Settings';
      case 'ar':
        return 'إعدادات صوت الإخطار';
      case 'id':
      default:
        return 'Pengaturan Suara Notifikasi';
    }
  }
}
