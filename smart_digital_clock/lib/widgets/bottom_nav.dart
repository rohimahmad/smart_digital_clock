import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int index;

  const BottomNav({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: index,
      selectedItemColor: Colors.deepPurple,
      unselectedItemColor: Colors.grey,
      onTap: (value) {
        if (value == 0) Navigator.pushReplacementNamed(context, '/');
        if (value == 1) Navigator.pushReplacementNamed(context, '/subuh');
        if (value == 2) Navigator.pushReplacementNamed(context, '/dzuhur');
        if (value == 3) Navigator.pushReplacementNamed(context, '/ashar');
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.wb_twighlight), label: "Subuh"),
        BottomNavigationBarItem(icon: Icon(Icons.wb_sunny), label: "Dzuhur"),
        BottomNavigationBarItem(icon: Icon(Icons.brightness_5), label: "Ashar"),
      ],
    );
  }
}
