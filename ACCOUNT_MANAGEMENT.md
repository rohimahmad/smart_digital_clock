# 🔐 Update - Default Admin Account & Password Management

## 🎯 Features

1. ✅ **Default Admin Account** - ahmad@gmail.com / rohim123!
2. ✅ **Signup Akun Baru** - Bisa membuat akun baru dan langsung login
3. ✅ **Change Password** - Ubah password dengan verifikasi password lama
4. ✅ **Duplicate Email Check** - Prevent akun dengan email yang sama

---

## 📋 Perubahan Implementasi

### 1. **main.dart** - Initialize Default Account
```dart
// Called saat app startup
await _initializeDefaultAccount();

// Function: _initializeDefaultAccount()
// - Check if akun sudah ada
// - Jika tidak ada, create default account:
//   Email: ahmad@gmail.com
//   Password: rohim123!
//   Name: Ahmad Rohim
```

**Output:**
```
📝 Initializing default admin account...
✅ Default account initialized:
   Email: ahmad@gmail.com
   Password: rohim123!
   Name: Ahmad Rohim
```

### 2. **signup_page.dart** - Save New Account
- ✅ Import SharedPreferences
- ✅ Validate email not duplicate
- ✅ Save user data to SharedPreferences
- ✅ Redirect ke login page setelah success

**Validasi:**
```dart
// Check if email sudah terdaftar
if (existingEmail == email) {
  // Error: Email sudah terdaftar
}
```

### 3. **login_page.dart** - Verify Credentials
- ✅ Query akun dari SharedPreferences
- ✅ Verify email & password
- ✅ Error handling:
  - "Akun tidak ditemukan" - jika email tidak terdaftar
  - "Email atau password salah" - jika password tidak match
- ✅ Update "Daftar" link langsung ke SignupPage

### 4. **settings_page.dart** - Change Password
- ✅ Import SharedPreferences
- ✅ Verify password lama sebelum change
- ✅ Validate password baru:
  - Min 6 karakter
  - Harus match dengan confirm
- ✅ Save password baru ke SharedPreferences

**Dialog Flow:**
```
1. Input "Password Lama" → Verify dengan akun saat ini
2. Input "Password Baru" → Min 6 char
3. Input "Konfirmasi" → Harus match
4. Save → Update di SharedPreferences
```

---

## 🧪 Testing Scenarios

### Scenario 1: Login dengan Default Admin Account
1. Buka app
2. Masuk ke Login page
3. Input:
   - Email: ahmad@gmail.com
   - Password: rohim123!
4. Click "Masuk"
5. ✅ "Selamat datang, Ahmad Rohim!" → Dashboard

### Scenario 2: Buat Akun Baru
1. Click "Daftar"
2. Fill form:
   - Nama: John Doe
   - Email: john@example.com
   - Telepon: 081234567890
   - Password: password123
3. Click "Buat Akun"
4. ✅ "Akun berhasil dibuat!"
5. Back to Login
6. Input: john@example.com / password123
7. ✅ Login success

### Scenario 3: Buat Akun Duplikat (Harus Gagal)
1. Click "Daftar"
2. Try signup dengan email yang sudah ada:
   - Email: ahmad@gmail.com
   - Password: newpassword
3. Click "Buat Akun"
4. ❌ "Email sudah terdaftar! Gunakan email lain."

### Scenario 4: Change Password
1. Login dengan ahmad@gmail.com / rohim123!
2. Buka Pengaturan
3. Click "Ubah Password"
4. Dialog muncul:
   - Password Lama: rohim123!
   - Password Baru: newpass123
   - Konfirmasi: newpass123
5. Click "Simpan"
6. ✅ "Password berhasil diubah"
7. Logout
8. Login dengan: ahmad@gmail.com / newpass123
9. ✅ Login success

### Scenario 5: Change Password - Wrong Old Password
1. Login dengan ahmad@gmail.com
2. Pengaturan → Ubah Password
3. Dialog:
   - Password Lama: wrongpassword
   - Password Baru: newpass123
   - Konfirmasi: newpass123
4. Click "Simpan"
5. ❌ "Password lama salah"
6. Dialog tetap open, user bisa retry

### Scenario 6: Change Password - Mismatch
1. Dialog:
   - Password Lama: rohim123!
   - Password Baru: newpass123
   - Konfirmasi: differentpass
2. Click "Simpan"
3. ❌ "Password tidak cocok"

---

## 📊 Data Flow

### Saat App Launch:
```
App Start
  ↓
WidgetsFlutterBinding.ensureInitialized()
  ↓
_initializeDefaultAccount()
  ├─ Check if user_email exists in SharedPreferences
  ├─ If not exists:
  │  ├─ Set user_email: ahmad@gmail.com
  │  ├─ Set user_password: rohim123!
  │  ├─ Set user_name: Ahmad Rohim
  │  └─ Set user_phone: 08xxxxxxxxxx
  └─ Print result
  ↓
App Running
```

### Saat Signup:
```
User Input
  ↓
Validate (all fields filled, min password 6, match confirm)
  ↓
Check Email Duplicate
  ├─ If duplicate → Error & Stop
  └─ If not duplicate → Continue
  ↓
Save to SharedPreferences:
  ├─ user_email
  ├─ user_password
  ├─ user_name
  └─ user_phone
  ↓
Success Message
  ↓
Redirect to Login (after 2 sec)
```

### Saat Login:
```
User Input Email & Password
  ↓
Query SharedPreferences:
  ├─ Get user_email
  └─ Get user_password
  ↓
Verify Match
  ├─ If Match → Login Success
  │  ├─ Get user_name
  │  └─ Navigate to Dashboard
  └─ If Not Match:
     ├─ Check if email exists
     ├─ If email not found → "Akun tidak ditemukan"
     └─ If email found → "Email atau password salah"
```

### Saat Change Password:
```
User Input Old & New Password
  ↓
Validate:
  ├─ All fields filled?
  ├─ New password min 6 char?
  └─ New & Confirm match?
  ↓
Query Current Password from SharedPreferences
  ↓
Verify Old Password
  ├─ If Match → Continue
  └─ If Not Match → Error "Password lama salah"
  ↓
Update SharedPreferences:
  └─ Set user_password: new password
  ↓
Success Message
```

---

## 🔐 Security Notes

### Current Implementation (Development):
- ✅ Password verification di local device
- ✅ No network transmission
- ✅ Suitable untuk offline app

### Limitations:
- ⚠️ Only supports 1 account (new signup overwrites old)
- ⚠️ Plaintext password storage
- ⚠️ No encryption

### For Production, Add:
1. Backend authentication server
2. Password hashing (bcrypt/argon2)
3. JWT token management
4. Secure token storage (flutter_secure_storage)
5. Multi-account support
6. Password recovery via email

---

## 📝 Console Logs

**App Startup:**
```
📝 Initializing default admin account...
✅ Default account initialized:
   Email: ahmad@gmail.com
   Password: rohim123!
   Name: Ahmad Rohim
```

**Signup:**
```
✅ Akun berhasil disimpan:
   Email: john@example.com
   Password: password123
   Name: John Doe
   Phone: 081234567890
```

**Login Success:**
```
🔐 Login attempt:
   Email input: ahmad@gmail.com
   Email saved: ahmad@gmail.com
   Match: true
✅ Login successful for: ahmad@gmail.com
```

**Login Failed:**
```
🔐 Login attempt:
   Email input: ahmad@gmail.com
   Email saved: ahmad@gmail.com
   Match: false (password error)
❌ Login failed - credentials mismatch
```

**Change Password:**
```
✅ Password berhasil diubah
   Old: rohim123!
   New: newpass123
```

---

## 📁 Files Modified

1. **lib/main.dart**
   - Add SharedPreferences import
   - Call `_initializeDefaultAccount()` at startup
   - Add function `_initializeDefaultAccount()`

2. **lib/pages/signup_page.dart**
   - Import SharedPreferences
   - Check email duplicate
   - Save account to SharedPreferences

3. **lib/pages/login_page.dart**
   - Import SharedPreferences
   - Verify credentials dynamically
   - Update signup link navigation

4. **lib/pages/settings_page.dart**
   - Import SharedPreferences
   - Implement real change password logic
   - Verify old password before update

---

## ✨ Features Ready

- ✅ Default Admin Account (ahmad@gmail.com / rohim123!)
- ✅ Create New Account
- ✅ Login (with verification)
- ✅ Change Password (with old password verification)
- ✅ Duplicate Email Check
- ✅ Error Handling
- ✅ Console Logging

---

**Version:** 2.0.0  
**Date:** Januari 2026  
**Status:** ✅ Complete & Ready for Testing
