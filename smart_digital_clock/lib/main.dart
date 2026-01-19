import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/sholat_subuh_page.dart';
import 'pages/sholat_dzuhur_page.dart';
import 'pages/sholat_ashar_page.dart';
import 'pages/sholat_maghrib_page.dart';

void main() {
  runApp(const SmartClockApp());
}

class SmartClockApp extends StatelessWidget {
  const SmartClockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Digital Clock',
      theme: ThemeData(
        fontFamily: 'Montserrat',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardPage(),
        '/subuh': (context) => const SholatSubuhPage(),
        '/dzuhur': (context) => const SholatDzuhurPage(),
        '/ashar': (context) => const SholatAsharPage(),
        '/maghrib': (context) => const SholatMaghribPage(),
      },
    );
  }
  
}
