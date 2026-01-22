/// This is an EXAMPLE file showing best practices for using localization
/// Copy these patterns to your own pages!

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../extensions/localization_extension.dart';
import '../providers/settings_provider.dart';
import '../utils/l10n_utils.dart';

/// Example Page: How to properly implement localization
class ExampleLocalizationPage extends StatefulWidget {
  const ExampleLocalizationPage({super.key});

  @override
  State<ExampleLocalizationPage> createState() =>
      _ExampleLocalizationPageState();
}

class _ExampleLocalizationPageState extends State<ExampleLocalizationPage> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  bool _initStateCompleted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initStateCompleted) {
      setState(() {}); // Force rebuild when locale changes
    }
  }

  @override
  void initState() {
    _initStateCompleted = true; // Set FIRST
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ✅ PATTERN 1: Using context.l10n directly
    // This is the most common and recommended pattern
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        // ✅ GOOD: Using context.l10n for AppBar title
        title: Text(context.l10n.login),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ PATTERN 2: Using context.l10n in Text widgets
            Text(
              context.l10n.email,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _emailController,
              // ✅ GOOD: Using context.l10n for hint text
              decoration: InputDecoration(
                hintText: context.l10n.email,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              context.l10n.password,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _passwordController,
              obscureText: true,
              // ✅ GOOD: Using context.l10n for hint text
              decoration: InputDecoration(
                hintText: context.l10n.password,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _handleLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                // ✅ GOOD: Using context.l10n for button text
                child: Text(
                  context.l10n.login,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            // ✅ PATTERN 3: Combining l10n with other text
            Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  // Navigate to signup
                },
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: context.l10n.dontHaveAccount,
                        style: TextStyle(
                          color: Theme.of(context).hintColor,
                        ),
                      ),
                      TextSpan(
                        text: context.l10n.signup,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.deepPurple,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            // ✅ PATTERN 4: Using Consumer for dynamic updates
            _buildLanguageSelector(),
            const SizedBox(height: 20),
            // ✅ PATTERN 5: Using Utility functions
            _buildCurrentLanguageInfo(),
          ],
        ),
      ),
    );
  }

  void _handleLogin() {
    // ✅ GOOD: Using context.l10n in validation
    if (_emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.invalidEmail),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (_passwordController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.passwordTooShort),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Continue with login
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l10n.loading),
        backgroundColor: Colors.green,
      ),
    );
  }

  // ✅ PATTERN 4: Widget using Consumer for language changes
  Widget _buildLanguageSelector() {
    return Consumer<SettingsProvider>(
      builder: (context, settingsProvider, _) {
        return Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.deepPurple),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ GOOD: Label in current language
              Text(
                context.l10n.language,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    // Indonesian
                    _buildLanguageButton(
                      context,
                      'Indonesia',
                      settingsProvider.selectedLanguage == 'Indonesia',
                      () async {
                        await settingsProvider.setLanguage('Indonesia');
                      },
                    ),
                    const SizedBox(width: 10),
                    // English
                    _buildLanguageButton(
                      context,
                      'English',
                      settingsProvider.selectedLanguage == 'English',
                      () async {
                        await settingsProvider.setLanguage('English');
                      },
                    ),
                    const SizedBox(width: 10),
                    // Arabic
                    _buildLanguageButton(
                      context,
                      'العربية',
                      settingsProvider.selectedLanguage == 'العربية',
                      () async {
                        await settingsProvider.setLanguage('العربية');
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ✅ PATTERN 5: Using Utility functions
  Widget _buildCurrentLanguageInfo() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '🌍 ${context.l10n.language}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          // ✅ GOOD: Using L10nUtils to get current language info
          Text(
            'Code: ${L10nUtils.getCurrentLanguageCode(context)}',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            'Name: ${L10nUtils.getLanguageDisplayName(L10nUtils.getCurrentLanguageCode(context))}',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 4),
          // ✅ GOOD: Using L10nUtils to detect RTL
          Text(
            'RTL: ${L10nUtils.isRTL(context) ? 'Yes ←' : 'No →'}',
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 4),
          // ✅ GOOD: Using L10nUtils for date formatting
          Text(
            'Date Format: ${L10nUtils.formatDateInCurrentLanguage(context, DateTime.now())}',
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Helper widget for language button
  Widget _buildLanguageButton(
    BuildContext context,
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.deepPurple : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(6),
          border: isSelected ? Border.all(color: Colors.deepPurple, width: 2) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// TIPS & BEST PRACTICES
// ============================================================================
/*

✅ DO:
1. Import extension: import '../extensions/localization_extension.dart';
2. Use context.l10n in build methods
3. Wrap dynamic language switcher in Consumer<SettingsProvider>
4. Use L10nUtils for utility functions
5. Test with all 3 languages

❌ DON'T:
1. Don't use hardcoded strings - use context.l10n
2. Don't try to get l10n in initState (use WidgetsBinding if needed)
3. Don't forget imports
4. Don't mix l10n with hardcoded strings

PATTERNS:

Pattern 1: Simple text widget
Text(context.l10n.settings)

Pattern 2: TextField hint
TextField(
  decoration: InputDecoration(
    hintText: context.l10n.email,
  ),
)

Pattern 3: Button text
ElevatedButton(
  child: Text(context.l10n.login),
)

Pattern 4: Dynamic with Consumer
Consumer<SettingsProvider>(
  builder: (context, provider, _) {
    return Text(context.l10n.settings);
  },
)

Pattern 5: With utilities
Text(L10nUtils.getLanguageDisplayName(
  L10nUtils.getCurrentLanguageCode(context)
))

*/
