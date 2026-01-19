import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/sholat_card.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const BottomNav(index: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Waktu Sholat",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              SholatCard(
                title: "Subuh",
                time: "05:24 WIB",
                color: Colors.deepPurple,
                onTap: () => Navigator.pushNamed(context, '/subuh'),
              ),
              SholatCard(
                title: "Dzuhur",
                time: "12:18 WIB",
                color: Colors.orange,
                onTap: () => Navigator.pushNamed(context, '/dzuhur'),
              ),
              SholatCard(
                title: "Ashar",
                time: "15:42 WIB",
                color: Colors.deepOrange,
                onTap: () => Navigator.pushNamed(context, '/ashar'),
              ),
              SholatCard(
                title: "Maghrib",
                time: "18:15 WIB",
                color: Colors.purpleAccent,
                onTap: () => Navigator.pushNamed(context, '/maghrib'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
