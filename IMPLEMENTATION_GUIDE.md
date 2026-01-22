# Panduan Implementasi Localization
## Smart Digital Clock Application

---

## 🚀 Quick Start

### Cara Menggunakan di UI:

```dart
import '../extensions/localization_extension.dart';

// Di dalam build method:
Text(context.l10n.settings)  // ✅ Otomatis multi-bahasa!
```

---

## 📝 Contoh Implementasi Praktis

### 1. **Settings Page Title** ✅ SUDAH DIUPDATE
```dart
// SEBELUM:
title: const Text('Pengaturan'),

// SESUDAH:
title: Text(context.l10n.settings),
```

### 2. **Dashboard Location** ✅ SUDAH DIUPDATE  
```dart
// SEBELUM:
_currentLocation = 'Belum Ada Lokasi';

// SESUDAH:
_currentLocation = context.l10n.noLocation;
```

### 3. **Notifications Header** ✅ SUDAH DIUPDATE
```dart
// SEBELUM:
_buildSectionTitle('Notifikasi'),

// SESUDAH:
_buildSectionTitle(context.l10n.notifications),
```

---

## 📋 Contoh Lengkap Update Halaman

### Login Page Sebelum & Sesudah

#### SEBELUM (Hanya Indonesia):
```dart
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Masuk'),
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Email',
            ),
          ),
          TextField(
            decoration: InputDecoration(
              hintText: 'Kata Sandi',
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text('Masuk'),
          ),
          Text('Belum punya akun? Daftar'),
        ],
      ),
    );
  }
}
```

#### SESUDAH (Multi-bahasa):
```dart
import 'package:flutter/material.dart';
import '../extensions/localization_extension.dart';

class LoginPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;  // Optional - untuk kemudahan
    
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.login),
      ),
      body: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: context.l10n.email,
            ),
          ),
          TextField(
            decoration: InputDecoration(
              hintText: context.l10n.password,
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            child: Text(context.l10n.login),
          ),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, '/signup'),
            child: Row(
              children: [
                Text(context.l10n.dontHaveAccount),
                Text(
                  context.l10n.signup,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 🔄 Update Workflow

### Langkah 1: Tambahkan Import
```dart
import '../extensions/localization_extension.dart';
```

### Langkah 2: Ganti String Hardcoded
```dart
// SEBELUM:
const Text('Pengaturan')

// SESUDAH:
Text(context.l10n.settings)
```

### Langkah 3: Test di Ketiga Bahasa
1. Buka Settings
2. Ubah bahasa ke English
3. Kembali ke halaman yang diupdate
4. Lihat text berubah menjadi English ✅

---

## 🎯 String-String Yang Sudah Tersedia

### Navigation & Common
- `context.l10n.login` → "Masuk" / "Login" / "تسجيل الدخول"
- `context.l10n.signup` → "Daftar" / "Sign Up" / "إنشاء حساب"
- `context.l10n.settings` → "Pengaturan" / "Settings" / "الإعدادات"
- `context.l10n.profile` → "Profil" / "Profile" / "الملف الشخصي"
- `context.l10n.about` → "Tentang" / "About" / "حول"

### Form Fields
- `context.l10n.email` → "Email" / "Email" / "البريد الإلكتروني"
- `context.l10n.password` → "Kata Sandi" / "Password" / "كلمة المرور"
- `context.l10n.confirmPassword` → "Konfirmasi Kata Sandi" / "Confirm Password" / "تأكيد كلمة المرور"

### Messages
- `context.l10n.dontHaveAccount` → "Belum punya akun? " / "Don't have an account? " / "ليس لديك حساب؟ "
- `context.l10n.alreadyHaveAccount` → "Sudah punya akun? " / "Already have an account? " / "هل لديك حساب بالفعل؟ "
- `context.l10n.invalidEmail` → "Alamat email tidak valid" / "Invalid email address" / "عنوان بريد إلكتروني غير صحيح"

### Prayer Times
- `context.l10n.fajr` → "Subuh" / "Fajr (Subuh)" / "الفجر"
- `context.l10n.dhuhr` → "Dzuhur" / "Dhuhr (Dzuhur)" / "الظهر"
- `context.l10n.asr` → "Ashar" / "Asr (Ashar)" / "العصر"
- `context.l10n.maghrib` → "Maghrib" / "Maghrib" / "المغرب"
- `context.l10n.isha` → "Isya" / "Isha (Isya)" / "العشاء"

### Settings
- `context.l10n.notifications` → "Notifikasi" / "Notifications" / "الإخطارات"
- `context.l10n.language` → "Bahasa" / "Language" / "اللغة"
- `context.l10n.theme` → "Tema" / "Theme" / "المظهر"
- `context.l10n.prayerReminders` → "Pengingat Sholat" / "Prayer Reminders" / "تذكيرات الصلاة"
- `context.l10n.soundNotification` → "Suara Notifikasi" / "Sound Notification" / "إخطار صوتي"
- `context.l10n.vibration` → "Getar" / "Vibration" / "الاهتزاز"

---

## 🛠️ Menambahkan String Baru

### Jika butuh string baru yang belum ada:

1. **Edit `lib/l10n/app_localizations.dart`:**
```dart
String get myNewFeature {
  switch (locale.languageCode) {
    case 'en':
      return 'My New Feature';
    case 'ar':
      return 'ميزتي الجديدة';
    case 'id':
    default:
      return 'Fitur Baru Saya';
  }
}
```

2. **Gunakan di UI:**
```dart
Text(context.l10n.myNewFeature)
```

---

## 📱 Testing Localization

### Test Checklist:
- [ ] Ubah bahasa ke English di Settings
- [ ] Semua text berubah ke English
- [ ] Kembali ke halaman Dashboard, settings, dll
- [ ] Ubah bahasa ke العربية
- [ ] Semua text berubah ke Arabic (RTL)
- [ ] Ubah kembali ke Indonesia
- [ ] Semua text kembali ke Indonesia

### Debug Tips:
```dart
// Jika ingin tahu bahasa saat ini:
print(context.locale.languageCode);  // 'id', 'en', 'ar'

// Jika ingin reset locale:
final settingsProvider = Provider.of<SettingsProvider>(context, listen: false);
await settingsProvider.setLanguage('Indonesia');
```

---

## ✅ File-File yang Sudah Diupdate

### Core Localization Files:
- ✅ `lib/l10n/app_localizations.dart` - Semua string/terjemahan
- ✅ `lib/extensions/localization_extension.dart` - Helper extension
- ✅ `lib/main.dart` - Localization configuration

### Pages Updated:
- ✅ `lib/pages/settings_page.dart` - Title dan section headers
- ✅ `lib/pages/dashboard_page.dart` - Location text

### Documentation:
- ✅ `LOCALIZATION.md` - Dokumentasi sistem lengkap
- ✅ `IMPLEMENTATION_GUIDE.md` - Panduan ini

---

## 📊 Status Update

### Sudah Diimplementasi:
1. ✅ Sistem lokalisasi core dengan 3 bahasa (ID, EN, AR)
2. ✅ 100+ string translations
3. ✅ Helper extension untuk kemudahan akses
4. ✅ Integration dengan SettingsProvider
5. ✅ Real-time language switching

### Masih Perlu Update (Optional):
- Dashboard page - lebih banyak labels
- Prayer pages - semua prayer instruction/translation
- Profile page - field labels
- All dialog messages
- Error messages
- Notification messages

---

## 🎓 Learning Path

1. **Pahami struktur:** `context.l10n.XXX` adalah cara mengakses translated string
2. **Lihat contoh:** Buka `settings_page.dart` untuk melihat implementasi
3. **Coba sendiri:** Update halaman lain dengan pattern yang sama
4. **Test:** Ubah bahasa di Settings dan lihat perubahan real-time

---

## 💡 Best Practices

### ✅ DO:
```dart
// Gunakan context.l10n di build method
Text(context.l10n.settings)

// Group imports dengan localization
import '../extensions/localization_extension.dart';
import '../l10n/app_localizations.dart';
```

### ❌ DON'T:
```dart
// Jangan hardcode string
Text('Pengaturan')

// Jangan ambil l10n di initState tanpa konteks
// (context mungkin tidak tersedia dengan benar)
```

---

## 🔗 Resources

- [LOCALIZATION.md](LOCALIZATION.md) - Dokumentasi sistem lengkap
- [app_localizations.dart](lib/l10n/app_localizations.dart) - Semua string
- [localization_extension.dart](lib/extensions/localization_extension.dart) - Helper
- [main.dart](lib/main.dart) - Configuration

---

## ❓ FAQ

**Q: Bagaimana jika saya ingin tambah bahasa baru?**
A: Edit `app_localizations.dart`, tambah case baru di setiap string getter.

**Q: Bagaimana restart app agar bahasa berubah?**
A: Tidak perlu! SettingsProvider otomatis rebuild app dengan bahasa baru.

**Q: Bagaimana untuk RTL (Arabic)?**
A: Flutter otomatis handle RTL berdasarkan locale. Tinggal ubah bahasa, UI akan auto-mirror.

**Q: String saya belum ada di l10n. Apa bisa ditambah?**
A: Ya! Edit `app_localizations.dart`, tambahkan string baru dengan ketiga bahasa.

---

Selamat! Sistem lokalisasi Anda sudah siap digunakan! 🎉
