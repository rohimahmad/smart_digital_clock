import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/notification_tile.dart';

class SholatMaghribPage extends StatefulWidget {
  const SholatMaghribPage({super.key});

  @override
  State<SholatMaghribPage> createState() => _SholatMaghribPageState();
}

class _SholatMaghribPageState extends State<SholatMaghribPage> {
  bool alarm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purpleAccent,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text("18:15 WIB",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold)),
            const Text("Sholat Maghrib",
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
                      "اللَّهُمَّ إِنَّا نَسْأَلُكَ خَيْرَ هَذِهِ اللَّيْلَةِ ...",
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
