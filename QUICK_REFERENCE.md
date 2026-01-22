# 🌍 Multi-Language Localization - Quick Reference

## ⚡ Quick Start (30 Seconds)

### 1️⃣ Import
```dart
import '../extensions/localization_extension.dart';
```

### 2️⃣ Use
```dart
Text(context.l10n.settings)  // ✅ DONE!
```

---

## 🎯 Most Used Strings

### Navigation
```dart
context.l10n.dashboard          // Dasbor / Dashboard / لوحة التحكم
context.l10n.settings           // Pengaturan / Settings / الإعدادات
context.l10n.profile            // Profil / Profile / الملف الشخصي
context.l10n.about              // Tentang / About / حول
context.l10n.prayerTimes        // Jadwal Sholat / Prayer Times / أوقات الصلاة
```

### Login/Auth
```dart
context.l10n.login              // Masuk / Login / تسجيل الدخول
context.l10n.signup             // Daftar / Sign Up / إنشاء حساب
context.l10n.email              // Email / Email / البريد الإلكتروني
context.l10n.password           // Kata Sandi / Password / كلمة المرور
context.l10n.invalidEmail       // Email tidak valid / Invalid email / بريد إلكتروني غير صحيح
```

### Prayer Times
```dart
context.l10n.fajr               // Subuh / Fajr (Subuh) / الفجر
context.l10n.dhuhr              // Dzuhur / Dhuhr (Dzuhur) / الظهر
context.l10n.asr                // Ashar / Asr (Ashar) / العصر
context.l10n.maghrib            // Maghrib / Maghrib / المغرب
context.l10n.isha               // Isya / Isha (Isya) / العشاء
```

### Actions
```dart
context.l10n.save               // Simpan / Save / حفظ
context.l10n.cancel             // Batal / Cancel / إلغاء
context.l10n.delete             // Hapus / Delete / حذف
context.l10n.ok                 // Oke / OK / حسناً
```

### Status
```dart
context.l10n.active             // ● Aktif / ● Active / ● نشط
context.l10n.inactive           // ● Nonaktif / ● Inactive / ● غير نشط
context.l10n.loading            // Memuat... / Loading... / جاري التحميل...
context.l10n.error              // Kesalahan / Error / خطأ
context.l10n.success            // Berhasil / Success / نجح
```

---

## 📋 Common Use Cases

### Example 1: AppBar Title
```dart
AppBar(
  title: Text(context.l10n.settings),
)
```

### Example 2: TextField Hint
```dart
TextField(
  decoration: InputDecoration(
    hintText: context.l10n.email,
  ),
)
```

### Example 3: Button Label
```dart
ElevatedButton(
  child: Text(context.l10n.login),
  onPressed: () {},
)
```

### Example 4: Dialog
```dart
showDialog(
  context: context,
  builder: (_) => AlertDialog(
    title: Text(context.l10n.confirmLogout),
    actions: [
      TextButton(
        child: Text(context.l10n.cancel),
        onPressed: () => Navigator.pop(context),
      ),
      TextButton(
        child: Text(context.l10n.ok),
        onPressed: () => logout(),
      ),
    ],
  ),
)
```

### Example 5: SnackBar Message
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(context.l10n.invalidEmail),
  ),
)
```

---

## 🔤 All Available Strings (65+)

### Common (7)
- ok, cancel, save, delete, loading, error, success

### Login & Auth (12)
- login, signup, email, password, confirmPassword
- dontHaveAccount, alreadyHaveAccount, forgotPassword
- invalidEmail, passwordTooShort, passwordNotMatch

### Dashboard (5)
- dashboard, currentTime, currentDate, hijriDate, noLocation

### Prayer Times (6)
- prayerTimes, fajr, dhuhr, asr, maghrib, isha

### Features (3)
- tasbeeh, counter, qibla

### Settings (25+)
- settings, language, theme, notifications, prayerReminders
- soundNotification, vibration, timeFormat, enableNotifications
- themeMode, light, dark, auto, useSystemTheme
- + more...

### Profile & About (7)
- profile, myAccount, logout, about, version, developer, aboutDescription

---

## 🎛️ How to Change Language

### In Settings Page:
```dart
DropdownButton<String>(
  value: provider.selectedLanguage,
  items: [
    DropdownMenuItem(
      value: 'Indonesia',
      child: Text('Indonesia'),
    ),
    DropdownMenuItem(
      value: 'English',
      child: Text('English'),
    ),
    DropdownMenuItem(
      value: 'العربية',
      child: Text('العربية'),
    ),
  ],
  onChanged: (value) async {
    if (value != null) {
      await provider.setLanguage(value);  // 🔄 App rebuilds!
    }
  },
)
```

### Programmatically:
```dart
final provider = Provider.of<SettingsProvider>(context, listen: false);
await provider.setLanguage('English');  // 🎉 Instant change!
```

---

## 🧪 Testing Checklist

- [ ] Change to English - all text updates
- [ ] Change to العربية - all text updates + RTL
- [ ] Change to Indonesia - all text updates
- [ ] Restart app - language persists
- [ ] Check Dashboard
- [ ] Check Settings
- [ ] Check Login page
- [ ] Check dialogs
- [ ] Check snackbars

---

## 🚨 Troubleshooting

| Problem | Solution |
|---------|----------|
| `context.l10n` not found | Add import: `import '../extensions/localization_extension.dart';` |
| Text not translating | Make sure you're using `context.l10n.XXX` not hardcoded string |
| Text not updating when language changes | Widget might need to rebuild - check Consumer wrapper |
| Arabic not showing RTL | It's automatic! Just change language. |
| Can't find string I need | Check `app_localizations.dart` or add new one |

---

## 📁 Files Reference

| File | Purpose |
|------|---------|
| `lib/l10n/app_localizations.dart` | All strings & translations (65+) |
| `lib/extensions/localization_extension.dart` | Easy access via `context.l10n` |
| `lib/utils/l10n_utils.dart` | Utility functions (formatting, detection) |
| `lib/main.dart` | Localization configuration |
| `lib/providers/settings_provider.dart` | Language persistence |

---

## 🎓 Learning Resources

1. **LOCALIZATION.md** - Complete feature documentation
2. **IMPLEMENTATION_GUIDE.md** - Step-by-step guide
3. **SETUP_COMPLETE.md** - Full setup summary
4. **example_localization_page.dart** - Working example code
5. **This file** - Quick reference

---

## 🚀 Advanced Usage

### Utility Functions:
```dart
// Get current language code
L10nUtils.getCurrentLanguageCode(context)  // 'id' / 'en' / 'ar'

// Get language display name
L10nUtils.getLanguageDisplayName('en')     // 'English'

// Format date in current language
L10nUtils.formatDateInCurrentLanguage(context, DateTime.now())

// Format time in current language
L10nUtils.formatTimeInCurrentLanguage(context, DateTime.now(), use12Hour: false)

// Check if RTL
L10nUtils.isRTL(context)                   // true for Arabic

// Get supported languages
L10nUtils.getSupportedLanguages()          // Map of all languages
```

---

## ✨ Tips & Tricks

### Tip 1: Store l10n in variable
```dart
final l10n = context.l10n;
Text(l10n.settings)
Text(l10n.email)
```

### Tip 2: Use in string interpolation
```dart
Text('${context.l10n.greeting} John')
```

### Tip 3: Multiple languages in one widget
```dart
Column(
  children: [
    Text(context.l10n.fajr),
    Text(context.l10n.dhuhr),
    Text(context.l10n.asr),
  ],
)
```

### Tip 4: Combine with Provider
```dart
Consumer<SettingsProvider>(
  builder: (context, provider, _) {
    return Text(context.l10n.settings);
  },
)
```

---

## 🎊 You're All Set!

Your app now supports:
- ✅ Indonesian (id-ID)
- ✅ English (en-US)
- ✅ العربية (ar-SA)
- ✅ Real-time language switching
- ✅ Language persistence
- ✅ RTL for Arabic
- ✅ 65+ translated strings

**Start building with `context.l10n`!** 🌍

---

**Last Updated:** January 22, 2026  
**Status:** ✅ Production Ready  
**Questions?** Check the documentation files!
