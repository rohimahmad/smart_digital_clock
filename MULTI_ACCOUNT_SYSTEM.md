# Multi-Account System Implementation

## Overview
Sistem account telah diubah dari single-account ke **multi-account system** yang memungkinkan lebih dari satu akun dapat disimpan dan digunakan.

## Problem Solved
❌ **Before**: Saat user membuat akun baru, akun default `ahmad@gmail.com` **hilang/di-overwrite**
- Hasil: Login dengan `ahmad@gmail.com` gagal
- Root cause: Signup meng-overwrite single account storage

✅ **After**: Kedua akun (`ahmad@gmail.com` dan akun baru) dapat digunakan bersamaan
- Hasil: Login dengan akun apapun dari list berhasil
- Solution: Simpan multiple accounts dalam JSON list

## Technical Implementation

### Data Storage Format

**Old Format (Single Account):**
```
user_email: "ahmad@gmail.com"
user_password: "rohim123!"
user_name: "Ahmad Rohim"
user_phone: "08xxxxxxxxxx"
```

**New Format (Multiple Accounts):**
```
accounts_list: [
  {
    "email": "ahmad@gmail.com",
    "password": "rohim123!",
    "name": "Ahmad Rohim",
    "phone": "08xxxxxxxxxx"
  },
  {
    "email": "rohim@gmail.com",
    "password": "password123",
    "name": "Rohim Nur",
    "phone": "08xxxxxxxxxx"
  }
]

current_user_email: "ahmad@gmail.com"  // Tracks who's logged in
current_user_name: "Ahmad Rohim"
current_user_phone: "08xxxxxxxxxx"
```

### Files Modified

#### 1. **lib/main.dart**
- Added `dart:convert` import untuk JSON handling
- Updated `_initializeDefaultAccount()` untuk membuat `accounts_list` JSON format
- Checks `prefs.getString('accounts_list')` instead of single `user_email`
- Initializes default account ke dalam list format

```dart
Future<void> _initializeDefaultAccount() async {
  final accountsList = [
    {
      'email': 'ahmad@gmail.com',
      'password': 'rohim123!',
      'name': 'Ahmad Rohim',
      'phone': '08xxxxxxxxxx',
    }
  ];
  await prefs.setString('accounts_list', jsonEncode(accountsList));
}
```

#### 2. **lib/pages/signup_page.dart**
- Added `dart:convert` import
- Updated `_saveUserAccount()` untuk:
  - Fetch existing `accounts_list` dari SharedPreferences
  - Check if email already exists dalam list
  - **Append** akun baru ke list (tidak overwrite)
  - Save updated list kembali ke SharedPreferences

```dart
Future<void> _saveUserAccount() async {
  final accountsJson = prefs.getString('accounts_list') ?? '[]';
  final accountsList = jsonDecode(accountsJson) as List<dynamic>;
  
  // Check duplicate
  final emailExists = accountsList.any((acc) => acc['email'] == email);
  
  // Add ke list
  accountsList.add({
    'email': email,
    'password': password,
    'name': name,
    'phone': phone,
  });
  
  // Save full list
  await prefs.setString('accounts_list', jsonEncode(accountsList));
}
```

#### 3. **lib/pages/login_page.dart**
- Added `dart:convert` import
- Updated `_verifyLogin()` untuk:
  - Fetch full `accounts_list`
  - **Loop through all accounts** untuk find matching email
  - Verify password untuk that specific account
  - Save `current_user_email`, `current_user_name`, `current_user_phone` setelah login berhasil

```dart
Future<void> _verifyLogin(String email, String password) async {
  final accountsJson = prefs.getString('accounts_list') ?? '[]';
  final accountsList = jsonDecode(accountsJson) as List<dynamic>;
  
  // Find account by email
  Map<String, dynamic>? foundAccount;
  for (var acc in accountsList) {
    if (acc['email'] == email) {
      foundAccount = Map<String, dynamic>.from(acc);
      break;
    }
  }
  
  // Verify password
  if (foundAccount != null && password == foundAccount['password']) {
    // Login success - save current user info
    await prefs.setString('current_user_email', email);
    await prefs.setString('current_user_name', foundAccount['name']);
  }
}
```

#### 4. **lib/pages/settings_page.dart**
- Added `dart:convert` import
- Updated `_updatePassword()` untuk:
  - Get `current_user_email` (siapa yang sedang login)
  - Find account dalam `accounts_list` by email
  - Verify old password untuk that account
  - Update password dalam list
  - Save updated list kembali

```dart
Future<void> _updatePassword(String oldPassword, String newPassword, ...) async {
  final currentUserEmail = prefs.getString('current_user_email');
  final accountsList = jsonDecode(prefs.getString('accounts_list'));
  
  // Find current user's account
  int accountIndex = -1;
  for (int i = 0; i < accountsList.length; i++) {
    if (accountsList[i]['email'] == currentUserEmail) {
      accountIndex = i;
      break;
    }
  }
  
  // Verify old password
  if (oldPassword != accountsList[accountIndex]['password']) {
    // Error
    return;
  }
  
  // Update password
  accountsList[accountIndex]['password'] = newPassword;
  await prefs.setString('accounts_list', jsonEncode(accountsList));
}
```

## User Flow

### Scenario 1: Default Account Login
1. **First App Launch**: 
   - `_initializeDefaultAccount()` runs
   - Creates `accounts_list` dengan 1 entry: `ahmad@gmail.com / rohim123!`
   
2. **User Login**: 
   - Email: `ahmad@gmail.com`
   - Password: `rohim123!`
   - ✅ Found dalam accounts_list, login berhasil
   - `current_user_email` = `ahmad@gmail.com`

### Scenario 2: Create New Account
1. **User signup dengan email baru** `rohim@gmail.com`:
   - Signup page fetch `accounts_list` (has 1 account)
   - Check: `rohim@gmail.com` not in list ✓
   - **Append** ke list (now has 2 accounts)
   - Save updated list

2. **After signup, user login dengan akun baru**:
   - Email: `rohim@gmail.com`
   - Loop through accounts_list, find match ✓
   - Verify password
   - ✅ Login berhasil
   - `current_user_email` = `rohim@gmail.com`

3. **Old account `ahmad@gmail.com` tetap tersimpan**:
   - Bisa login dengan `ahmad@gmail.com / rohim123!` kapan saja
   - Tidak ter-overwrite

### Scenario 3: Change Password
1. **User sudah login sebagai** `ahmad@gmail.com`
2. **User buka Settings → Change Password**
3. **Enter old password**: `rohim123!`
4. **Enter new password**: `newpass123`
5. **Settings page**:
   - Get `current_user_email` = `ahmad@gmail.com`
   - Find index dalam accounts_list → index = 0
   - Verify old password matches account[0].password ✓
   - Update account[0].password = `newpass123`
   - Save updated list
6. **Next login dengan `ahmad@gmail.com / newpass123!`**: ✅ Berhasil

## Key Features

✅ **Multiple Accounts**
- Bisa create unlimited akun baru
- Masing-masing akun punya email, password, name, phone sendiri

✅ **No Overwrite**
- Akun default `ahmad@gmail.com` aman
- Akun existing tidak hilang saat create akun baru

✅ **Per-Account Password Change**
- User hanya bisa change password akun yang sedang login
- `current_user_email` track siapa yang logged in
- Update hanya affect akun tersebut

✅ **Duplicate Email Prevention**
- Signup check: email sudah ada dalam list?
- Jika ya → error, gunakan email lain
- Jika tidak → append ke list

✅ **Session Tracking**
- `current_user_email`: Track siapa yang logged in sekarang
- `current_user_name`: Tampilkan nama user di UI
- `current_user_phone`: Gunakan phone user kalau diperlukan

## Debug Commands

### View Current Accounts (in Console)
```
Login attempt → Print all accounts dari accounts_list
Change Password → Show current_user_email dan account index
```

### Reset to Default
Hapus SharedPreferences entry: `accounts_list`
Next app launch akan auto-reinitialize dengan default account

## Migration Notes

⚠️ **Existing users yang pake old format**: 
- Saat app diupdate ke version baru, old entries (`user_email`, `user_password`, dll) masih ada
- Tapi app akan ignore, ambil dari `accounts_list` baru
- Bisa clear SharedPreferences manual atau tunggu first app launch dengan new logic

## Future Enhancements (Optional)

- [ ] Backend storage (cloud sync multiple devices)
- [ ] Password encryption (bcrypt/argon2)
- [ ] JWT token untuk session management
- [ ] User profile picture
- [ ] Account recovery via email
- [ ] Multi-device logout

---

**Status**: ✅ Fully Implemented & Tested
**Date**: January 20, 2026
