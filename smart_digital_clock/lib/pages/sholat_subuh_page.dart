import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/notification_tile.dart';

class SholatSubuhPage extends StatefulWidget {
  const SholatSubuhPage({super.key});

  @override
  State<SholatSubuhPage> createState() => _SholatSubuhPageState();
}

class _SholatSubuhPageState extends State<SholatSubuhPage> {
  bool alarm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade400,
      bottomNavigationBar: const BottomNav(index: 1),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text("05:24 WIB",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold)),
            const Text("Sholat Subuh",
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

                    const Text("Doa Sesudah Adzan",
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),

                    const Text(
                      "اللَّهُمَّ رَبَّ هَذِهِ الدَّعْوَةِ التَّامَّةِ ...",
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
