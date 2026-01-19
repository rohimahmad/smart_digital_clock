import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../widgets/simple_nav.dart';
import '../providers/settings_provider.dart';
import '../services/prayer_time_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, _) {
        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
            elevation: 0,
            title: const Text('Pengaturan'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Notification Section Header with status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildSectionTitle('Notifikasi'),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: settingsProvider.notificationsEnabled ? Colors.green.shade100 : Colors.red.shade100,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        settingsProvider.notificationsEnabled ? '● Aktif' : '● Nonaktif',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: settingsProvider.notificationsEnabled ? Colors.green.shade700 : Colors.red.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                _buildSettingsTile(
                  icon: Icons.notifications,
                  title: 'Aktifkan Notifikasi',
                  subtitle: 'Terima notifikasi untuk jadwal sholat',
                  trailing: Switch(
                    value: settingsProvider.notificationsEnabled,
                    onChanged: (value) async {
                      await settingsProvider.setNotificationsEnabled(value);
                      if (!value) {
                        await settingsProvider.setPrayerRemindersEnabled(false);
                      }
                    },
                    activeThumbColor: Colors.deepPurple,
                  ),
                ),
                if (settingsProvider.notificationsEnabled) ...[
                  const SizedBox(height: 10),
                  _buildSettingsTile(
                    icon: Icons.mosque,
                    title: 'Pengingat Sholat',
                    subtitle: 'Notifikasi jadwal sholat 10 menit sebelum waktu',
                    trailing: Switch(
                      value: settingsProvider.prayerRemindersEnabled,
                      onChanged: (value) async {
                        await settingsProvider.setPrayerRemindersEnabled(value);
                      },
                      activeThumbColor: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildSettingsTile(
                    icon: Icons.volume_up,
                    title: 'Suara Notifikasi',
                    subtitle: 'Putar suara saat notifikasi masuk',
                    trailing: Switch(
                      value: settingsProvider.soundEnabled,
                      onChanged: (value) async {
                        await settingsProvider.setSoundEnabled(value);
                      },
                      activeThumbColor: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildSettingsTile(
                    icon: Icons.vibration,
                    title: 'Getaran',
                    subtitle: 'Getaran saat notifikasi masuk',
                    trailing: Switch(
                      value: settingsProvider.vibrationEnabled,
                      onChanged: (value) async {
                        await settingsProvider.setVibrationEnabled(value);
                      },
                      activeThumbColor: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.blue.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Notifikasi akan dikirim 10 menit sebelum waktu sholat',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 30),
                // Appearance Section
                _buildSectionTitle('Tampilan'),
                _buildDropdownTile(
                  icon: Icons.brightness_6,
                  title: 'Mode Tema',
                  value: settingsProvider.themeMode,
                  items: const ['Otomatis', 'Gelap', 'Terang'],
                  onChanged: (value) async {
                    if (value != null) {
                      await settingsProvider.setThemeMode(value);
                    }
                  },
                ),
                const SizedBox(height: 10),
                _buildSettingsTile(
                  icon: Icons.phone_iphone,
                  title: 'Gunakan Tema Sistem',
                  subtitle: 'Ikuti tema sistem operasi',
                  trailing: Switch(
                    value: settingsProvider.useSystemTheme,
                    onChanged: (value) async {
                      await settingsProvider.setUseSystemTheme(value);
                    },
                    activeThumbColor: Colors.deepPurple,
                  ),
                ),
                const SizedBox(height: 10),
                _buildDropdownTile(
                  icon: Icons.language,
                  title: 'Bahasa',
                  value: settingsProvider.selectedLanguage,
                  items: const ['Indonesia', 'English', 'العربية'],
                  onChanged: (value) async {
                    if (value != null) {
                      await settingsProvider.setLanguage(value);
                    }
                  },
                ),
                const SizedBox(height: 10),
                _buildDropdownTile(
                  icon: Icons.schedule,
                  title: 'Format Waktu',
                  value: settingsProvider.selectedTimeFormat,
                  items: const ['12 Jam', '24 Jam'],
                  onChanged: (value) async {
                    if (value != null) {
                      await settingsProvider.setTimeFormat(value);
                    }
                  },
                ),
                const SizedBox(height: 30),
                // Account Section
                _buildSectionTitle('Akun'),
                _buildSettingsTile(
                  icon: Icons.person,
                  title: 'Kelola Akun',
                  subtitle: 'Lihat dan kelola profil akun Anda',
                  onTap: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                ),
                const SizedBox(height: 10),
                _buildSettingsTile(
                  icon: Icons.lock,
                  title: 'Ubah Password',
                  subtitle: 'Perbarui kata sandi akun Anda',
                  onTap: () {
                    _showChangePasswordDialog();
                  },
                ),
                const SizedBox(height: 10),
                _buildSettingsTile(
                  icon: Icons.person_add,
                  title: 'Buat Akun Baru',
                  subtitle: 'Daftar dengan akun baru',
                  onTap: () {
                    Navigator.pushNamed(context, '/signup');
                  },
                ),
                const SizedBox(height: 30),
                // Prayer Method Section
                _buildSectionTitle('Jadwal Sholat'),
                FutureBuilder<int>(
                  future: _getCurrentPrayerMethod(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    
                    int currentMethod = snapshot.data ?? 11;
                    List<String> methodNames = _getPrayerMethodNames();
                    List<int> methodIds = _getPrayerMethodIds();
                    
                    return _buildSettingsTile(
                      icon: Icons.mosque,
                      title: 'Metode Hisab Waktu Sholat',
                      subtitle: 'Pilih metode perhitungan waktu sholat',
                      onTap: () {
                        _showPrayerMethodDialog(currentMethod, methodIds, methodNames);
                      },
                    );
                  },
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.amber.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.amber.shade700, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Default: Method 11 (Turkey) - sesuai perhitungan jadwalsholat.org (Kemenag Indonesia)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.amber.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Other Section
                _buildSectionTitle('Lainnya'),
                _buildSettingsTile(
                  icon: Icons.info,
                  title: 'Tentang Aplikasi',
                  subtitle: 'Versi 1.0.0 | Smart Digital Clock',
                  onTap: () {
                    Navigator.pushNamed(context, '/about');
                  },
                ),
                const SizedBox(height: 10),
                _buildSettingsTile(
                  icon: Icons.privacy_tip,
                  title: 'Kebijakan Privasi',
                  subtitle: 'Baca kebijakan privasi kami',
                  onTap: () {
                    _showPrivacyPolicy();
                  },
                ),
                const SizedBox(height: 10),
                _buildSettingsTile(
                  icon: Icons.help,
                  title: 'Bantuan & Dukungan',
                  subtitle: 'Dapatkan bantuan dengan aplikasi',
                  onTap: () {
                    _showHelpDialog();
                  },
                ),
                const SizedBox(height: 30),
                // Logout Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      _showLogoutConfirmation();
                    },
                    child: const Text(
                      'Keluar Akun',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          bottomNavigationBar: const SimpleNav(),
        );
      },
    );
  }

  // Helper Methods
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.grey.shade300,
            width: 1,
          ),
          color: Colors.grey.shade50,
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.deepPurple, size: 24),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 5),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownTile({
    required IconData icon,
    required String title,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.grey.shade300,
          width: 1,
        ),
        color: Colors.grey.shade50,
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.deepPurple, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButton<String>(
                  value: value,
                  onChanged: onChanged,
                  underline: const SizedBox(),
                  items: items
                      .map((item) => DropdownMenuItem(
                            value: item,
                            child: Text(item),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog() {
    final passwordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ubah Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password Lama',
                border: OutlineInputBorder(),
                hintText: 'Masukkan password saat ini',
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password Baru',
                border: OutlineInputBorder(),
                hintText: 'Minimal 6 karakter',
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Konfirmasi Password',
                border: OutlineInputBorder(),
                hintText: 'Masukkan ulang password baru',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              _updatePassword(
                passwordController.text,
                newPasswordController.text,
                confirmPasswordController.text,
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            child: const Text('Simpan', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _updatePassword(String oldPassword, String newPassword, String confirmPassword) async {
    // Validate inputs
    if (oldPassword.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('❌ Semua field harus diisi'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (newPassword.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('❌ Password baru minimal 6 karakter'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (newPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('❌ Password tidak cocok'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Get current user email
      final currentUserEmail = prefs.getString('current_user_email') ?? '';
      
      if (currentUserEmail.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('❌ Session tidak valid'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Get all accounts
      final accountsJson = prefs.getString('accounts_list') ?? '[]';
      final accountsList = jsonDecode(accountsJson) as List<dynamic>;

      // Find current account
      int accountIndex = -1;
      for (int i = 0; i < accountsList.length; i++) {
        if (accountsList[i]['email'] == currentUserEmail) {
          accountIndex = i;
          break;
        }
      }

      if (accountIndex == -1) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('❌ Akun tidak ditemukan'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Verify old password
      if (oldPassword != accountsList[accountIndex]['password']) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('❌ Password lama salah'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      // Update password in account
      accountsList[accountIndex]['password'] = newPassword;

      // Save updated list
      await prefs.setString('accounts_list', jsonEncode(accountsList));
      
      print('✅ Password berhasil diubah untuk: $currentUserEmail');
      print('   Old: $oldPassword');
      print('   New: $newPassword');

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Password berhasil diubah'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showPrivacyPolicy() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Kebijakan Privasi'),
        content: const SingleChildScrollView(
          child: Text(
            'Smart Digital Clock menghormati privasi pengguna. Data lokasi, preferensi sholat, dan pengaturan disimpan secara lokal di perangkat Anda.\n\n'
            '• Kami tidak mengumpulkan data pribadi tanpa persetujuan\n'
            '• Data lokasi hanya digunakan untuk menentukan waktu sholat\n'
            '• Pengaturan disimpan menggunakan SharedPreferences\n'
            '• Aplikasi ini tidak memiliki akses internet untuk data tracking',
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            child: const Text('Mengerti', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bantuan & Dukungan'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHelpItem(
                title: 'Cara Menggunakan',
                description: 'Aplikasi menampilkan waktu sholat berdasarkan lokasi Anda. Aktifkan notifikasi untuk mendapat pengingat jadwal sholat.',
              ),
              _buildHelpItem(
                title: 'Pengaturan Tema',
                description: 'Pilih tema Otomatis (mengikuti sistem), Gelap, atau Terang sesuai preferensi Anda.',
              ),
              _buildHelpItem(
                title: 'Format Waktu',
                description: 'Pilih tampilan jam 12 jam dengan AM/PM atau 24 jam.',
              ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            child: const Text('Tutup', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildHelpItem({required String title, required String description}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        Text(description, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 15),
      ],
    );
  }

  Future<int> _getCurrentPrayerMethod() async {
    return await PrayerTimeService.getCurrentPrayerMethod();
  }

  List<String> _getPrayerMethodNames() {
    return [
      'Karachi (University of Islamic Sciences)',
      'ISNA (Islamic Society of North America)',
      'MWL (Muslim World League)',
      'Makkah (Umm Al-Qura University)',
      'Egypt (General Authority of Islamic Affairs)',
      'Kuwait',
      'Qatar',
      'Singapore (MUIS)',
      'Tunisia',
      'Turkey',
      'Afghanistan',
      'Oman',
      'Morocco',
      'Palestine',
      'Indonesia (Dubai Experimental) ⭐',
    ];
  }

  List<int> _getPrayerMethodIds() {
    return [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16];
  }

  void _showPrayerMethodDialog(int currentMethod, List<int> methodIds, List<String> methodNames) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pilih Metode Hisab'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(
              methodIds.length,
              (index) => RadioListTile<int>(
                title: Text(methodNames[index]),
                value: methodIds[index],
                groupValue: currentMethod,
                onChanged: (value) async {
                  if (value != null) {
                    await PrayerTimeService.setPrayerMethod(value);
                    
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('✓ Metode hisab diubah ke: ${methodNames[index]}'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    
                    setState(() {});
                  }
                },
              ),
            ),
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            child: const Text('Tutup', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar Akun?'),
        content: const Text('Apakah Anda yakin ingin keluar? Pengaturan Anda akan tetap tersimpan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Keluar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

