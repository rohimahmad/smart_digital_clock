import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/notification_tile.dart';

class SholatDzuhurPage extends StatefulWidget {
  const SholatDzuhurPage({super.key});

  @override
  State<SholatDzuhurPage> createState() => _SholatDzuhurPageState();
}

class _SholatDzuhurPageState extends State<SholatDzuhurPage> {
  bool alarm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      bottomNavigationBar: const BottomNav(index: 2),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text("12:18 WIB",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold)),
            const Text("Sholat Dzuhur",
                style: TextStyle(color: Colors.white70, fontSize: 18)),

            const SizedBox(height: 30),

            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NotificationTile(
                      title: "Alarm Adzan",
                      value: alarm,
                      onChanged: (v) => setState(() => alarm = v),
                    ),
                    const SizedBox(height: 20),

                    const Text("Doa", style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),

                    const SizedBox(height: 10),
                    const Text(
                      "اللَّهُمَّ اجْعَلْنِي فِيهِ مِنْ عِبَادِكَ الصَّالِحِينَ ...",
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
