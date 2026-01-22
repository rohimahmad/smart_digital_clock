import 'package:flutter/material.dart';
import '../widgets/simple_nav.dart';
import '../extensions/localization_extension.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _nameController = TextEditingController(text: 'Ahmad Rohim');
  final _emailController = TextEditingController(text: 'ahmad@gmail.com');
  final _phoneController = TextEditingController(text: '+62 812-3456-7890');
  bool _isEditing = false;
  bool _initStateCompleted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Force rebuild ketika locale berubah (saat user ganti bahasa)
    if (_initStateCompleted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    _initStateCompleted = true; // Set FIRST
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        title: Text(context.l10n.profile),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.check : Icons.edit),
            onPressed: _toggleEdit,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Avatar
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.deepPurple.shade200,
              ),
              child: const Icon(
                Icons.person,
                size: 50,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 30),
            // Name Field
            _buildProfileField(
              label: context.l10n.fullName,
              controller: _nameController,
              icon: Icons.person,
              enabled: _isEditing,
            ),
            const SizedBox(height: 15),
            // Email Field
            _buildProfileField(
              label: context.l10n.email,
              controller: _emailController,
              icon: Icons.email,
              enabled: _isEditing,
            ),
            const SizedBox(height: 15),
            // Phone Field
            _buildProfileField(
              label: context.l10n.phoneNumber,
              controller: _phoneController,
              icon: Icons.phone,
              enabled: _isEditing,
            ),
            const SizedBox(height: 30),
            // Member Since
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.deepPurple.shade200),
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, color: Colors.deepPurple),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.memberSince,
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        _formatMemberDate(),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Save Button (only show when editing)
            if (_isEditing)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(context.l10n.profileUpdatedSuccessfully),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                  _toggleEdit();
                },
                child: Text(
                  context.l10n.saveChanges,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: const SimpleNav(),
    );
  }

  Widget _buildProfileField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    required bool enabled,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        filled: enabled,
        fillColor: enabled ? Colors.deepPurple.shade50 : Colors.transparent,
      ),
      style: TextStyle(
        color: Theme.of(context).brightness == Brightness.dark
            ? Colors.white
            : Colors.black,
      ),
    );
  }

  String _formatMemberDate() {
    // Member since January 16, 2026
    final date = DateTime(2026, 1, 16);
    final monthName = context.l10n.getMonthName(date.month);
    return '${date.day} $monthName ${date.year}';
  }
}
