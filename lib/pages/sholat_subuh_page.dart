import 'package:flutter/material.dart';
import '../widgets/simple_nav.dart';
import '../extensions/localization_extension.dart';

class SholatSubuhPage extends StatelessWidget {
  const SholatSubuhPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade400,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade400,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.l10n.prayerTimeSubuh,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      bottomNavigationBar: const SimpleNav(),
      body: const SizedBox.expand(),
    );
  }
}
