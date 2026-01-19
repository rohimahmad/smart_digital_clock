import 'package:flutter/material.dart';
import '../widgets/simple_nav.dart';

class SholatDzuhurPage extends StatelessWidget {
  const SholatDzuhurPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade400,
      appBar: AppBar(
        backgroundColor: Colors.orange.shade400,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Jadwal Sholat Dzuhur',
          style: TextStyle(color: Colors.white),
        ),
      ),
      bottomNavigationBar: const SimpleNav(),
      body: const SizedBox.expand(),
    );
  }
}