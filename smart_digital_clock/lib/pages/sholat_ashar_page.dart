import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/notification_tile.dart';

class SholatAsharPage extends StatefulWidget {
  const SholatAsharPage({super.key});

  @override
  State<SholatAsharPage> createState() => _SholatAsharPageState();
}

class _SholatAsharPageState extends State<SholatAsharPage> {
  bool alarm = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      bottomNavigationBar: const BottomNav(index: 3),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text("15:42 WIB",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold)),
            const Text("Sholat Ashar",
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

                    const Text("Doa",
                        style:
                            TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),

                    const Text(
                      "اللَّهُمَّ أَعِنِّي عَلَى ذِكْرِكَ وَشُكْرِكَ ...",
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
