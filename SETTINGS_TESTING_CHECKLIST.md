# ⚙️ Settings Page - Testing Checklist

## Overview
Semua fitur di Settings page sudah complete dan siap untuk di-test. Checklist ini untuk memastikan setiap feature berfungsi dengan baik di semua 3 bahasa (Indonesian, English, العربية).

---

## 1. 📢 NOTIFICATION SETTINGS
### Items to Test:
- [ ] Toggle "Aktifkan Notifikasi" / "Enable Notifications" / "تفعيل الإشعارات"
  - Verify toggle ON: sub-options appear (Pengingat, Suara, Getaran)
  - Verify toggle OFF: sub-options disappear + Pengingat otomatis OFF
  - Verify status badge shows "Aktif/Active/نشط" or "Nonaktif/Inactive/غير نشط"

- [ ] Toggle "Pengingat Sholat" / "Prayer Reminders" / "تذكيرات الصلاة"
  - Only appears when Notifications ON
  - Verify setting persists after app restart
  - Check SharedPreferences saving

- [ ] Toggle "Suara Notifikasi" / "Notification Sound" / "صوت الإشعار"
  - Only appears when Notifications ON
  - Verify setting persists

- [ ] Toggle "Getaran" / "Vibration" / "الاهتزاز"
  - Only appears when Notifications ON
  - Verify setting persists

### Expected Behavior:
✅ All toggles should persist after app restart
✅ Notification should be 10 minutes before prayer time (when enabled)
✅ Disabling notifications should disable prayer reminders automatically

---

## 2. 🎨 APPEARANCE SETTINGS
### Items to Test:
- [ ] Dropdown "Mode Tema" / "Theme Mode" / "وضع المظهر"
  - Test "Otomatis" (should follow system theme)
  - Test "Gelap" (dark theme should apply instantly)
  - Test "Terang" (light theme should apply instantly)
  - Verify app theme changes without restarting

- [ ] Toggle "Gunakan Tema Sistem" / "Use System Theme" / "استخدم نمط النظام"
  - ON: app follows system theme, Mode Tema should be auto
  - OFF: app uses selected Mode Tema
  - Verify theme applies instantly without restart

- [ ] Dropdown "Bahasa" / "Language" / "اللغة"
  - Test switching: Indonesia → English → العربية
  - Verify ALL UI text changes immediately (without restart)
  - Check snackbar confirmation message translates correctly
  - Test on: Dashboard, Settings, Profile, About, Help pages
  - Verify localized dates (day/month names) change correctly
  - **CRITICAL**: Language should persist after app restart

- [ ] Dropdown "Format Waktu" / "Time Format" / "صيغة الوقت"
  - Test "12 Jam" (should show AM/PM)
  - Test "24 Jam" (24-hour format)
  - Verify time format changes on Dashboard immediately
  - Setting should persist after restart

### Expected Behavior:
✅ All theme changes apply INSTANTLY (no app restart needed)
✅ Language changes visible on all pages immediately
✅ Settings persist after app restart

---

## 3. 👤 ACCOUNT SETTINGS
### Items to Test:
- [ ] Tap "Kelola Akun" / "Manage Account" / "إدارة الحساب"
  - Should navigate to Profile page
  - Display user information correctly
  - Verify all localized texts in profile

- [ ] Tap "Ubah Password" / "Change Password" / "تغيير كلمة المرور"
  - Dialog appears with 3 fields: Password Lama, Password Baru, Konfirmasi Password
  - Test valid password change:
    - Enter correct old password
    - Enter new password (min 6 chars)
    - Confirm password matches
    - Click Simpan → Success message
  - Test error cases:
    - Empty fields → Error message appears
    - New password < 6 chars → Error message
    - Confirmation password mismatch → Error message
    - Wrong old password → "Password lama salah" error
  - Verify password is saved to SharedPreferences
  - Verify can login with new password after restart

- [ ] Tap "Buat Akun Baru" / "Create New Account" / "إنشاء حساب جديد"
  - Should navigate to Signup page
  - Signup form displays correctly

### Expected Behavior:
✅ Account features work without logout
✅ Password changes verified with old password
✅ New password persists after app restart

---

## 4. 🕌 PRAYER METHOD SETTINGS
### Items to Test:
- [ ] Tap "Metode Hisab Waktu Sholat" / "Prayer Calculation Method" / "طريقة حساب وقت الصلاة"
  - Dialog appears with 15 method options
  - Each option shows: Karachi, ISNA, MWL, Makkah, Egypt, Kuwait, Qatar, Singapore, Tunisia, Turkey, Afghanistan, Oman, Morocco, Palestine, Indonesia (Dubai)
  - Current selection should be highlighted with radio button
  - Test selecting different methods:
    - Click a method → Success snackbar shows
    - Snackbar translates to current language
  - Verify prayer times update with new calculation method
  - Method should persist after app restart

### Expected Behavior:
✅ Prayer times recalculate when method changes
✅ Selected method persists after restart
✅ All method names display correctly

---

## 5. ℹ️ OTHER SETTINGS
### Items to Test:
- [ ] Tap "Tentang Aplikasi" / "About App" / "حول التطبيق"
  - Navigate to About page
  - Display app info correctly

- [ ] Tap "Kebijakan Privasi" / "Privacy Policy" / "سياسة الخصوصية"
  - Dialog appears with privacy information
  - Text displays correctly and is readable
  - Close button works

- [ ] Tap "Bantuan & Dukungan" / "Help & Support" / "المساعدة والدعم"
  - Dialog appears with help items:
    - Cara Menggunakan / How to Use / كيفية الاستخدام
    - Pengaturan Tema / Theme Settings / إعدادات المظهر
    - Format Waktu / Time Format / صيغة الوقت
  - All text displays correctly in current language
  - Close button works

### Expected Behavior:
✅ All dialogs open correctly
✅ Content is readable and translates properly

---

## 6. 🚪 LOGOUT
### Items to Test:
- [ ] Click "Keluar Akun" / "Logout" / "تسجيل الخروج"
  - Confirmation dialog appears
  - Click "Batal" / "Cancel" / "إلغاء" → stays on Settings
  - Click "Keluar" / "Logout" / "تسجيل الخروج" → navigate to Login page
  - Previous settings should persist (check when login again)

### Expected Behavior:
✅ Logout confirmation works correctly
✅ User returns to login page
✅ Settings persist after logout/login again

---

## 7. 🔄 LOCALIZATION - CROSS LANGUAGE TESTING
### Test All UI Text Translation:
Settings page should display ALL text in selected language:
- [ ] Indonesian: All labels, titles, hints in Indonesian
- [ ] English: All labels, titles, hints in English  
- [ ] العربية: All labels, titles, hints in Arabic

### Critical Text to Verify Translation:
- Section titles: Notifikasi/Notifications/إشعارات, Tampilan/Appearance/مظهر, Akun/Account/حساب, Lainnya/Others/أخرى
- Button labels: Simpan/Save/حفظ, Batal/Cancel/إلغاء, Tutup/Close/إغلاق, Keluar/Logout/تسجيل الخروج
- Toggle labels: Aktifkan/Enable/تفعيل, Gunakan/Use/استخدم
- Dropdown labels: Mode Tema/Theme Mode/وضع المظهر, Bahasa/Language/اللغة, Format Waktu/Time Format/صيغة الوقت

### Expected Behavior:
✅ All text translates correctly
✅ No hardcoded text in original language when switched
✅ RTL support works for Arabic (if implemented)

---

## 8. ✨ INTEGRATION TEST
### Full Workflow:
- [ ] Open Settings page
- [ ] Change language to English
- [ ] Verify ALL page text changes to English
- [ ] Change theme to Dark
- [ ] Verify theme applies instantly
- [ ] Enable notifications
- [ ] Toggle prayer reminders ON
- [ ] Close app completely
- [ ] Reopen app
- [ ] Verify: Language still English, Theme still Dark, Notifications still enabled
- [ ] Navigate to Dashboard
- [ ] Verify: Time displays in selected format
- [ ] Verify: Day/Month names in English
- [ ] Go back to Settings
- [ ] Change language to العربية
- [ ] Verify ALL page text changes to Arabic
- [ ] Verify: Previous settings persisted (Dark theme, notifications enabled)

### Expected Behavior:
✅ All features work together seamlessly
✅ No conflicts between settings
✅ Everything persists correctly

---

## 9. 🐛 BUG CHECK
### Common Issues to Watch For:
- [ ] No crashes when switching languages
- [ ] No crashes when toggling switches
- [ ] No crashes when opening dialogs
- [ ] No crashes when selecting from dropdowns
- [ ] No memory leaks when navigating back/forth
- [ ] Snackbar messages display correctly
- [ ] No overlapping UI elements
- [ ] All text fits on screen (no overflow)
- [ ] UI responsive on different screen sizes

---

## Notes for Testing
- Test on both Android and iOS (if available)
- Test on different screen sizes (phone, tablet)
- Test language switching multiple times in a row
- Clear app cache and test again (to verify SharedPreferences)
- Try changing settings rapidly to check for race conditions

## 📋 Testing Result Summary
```
Date Tested: _______________
Tester: _______________
Device: _______________ (Android/iOS)
OS Version: _______________

PASSED: _____ / _____ tests
FAILED: _____ tests
PENDING: _____ tests

Critical Issues Found: 
________________________________

Nice-to-Have Improvements:
________________________________
```

---

**Status**: ✅ All features ready for testing
**Next Step**: Follow this checklist to verify everything works correctly
