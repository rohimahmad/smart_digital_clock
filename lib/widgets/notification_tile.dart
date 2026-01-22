import 'package:flutter/material.dart';

class NotificationTile extends StatelessWidget {
  final String title;
  final bool value;
  final Function(bool) onChanged;

  const NotificationTile({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(fontSize: 18)),
      value: value,
      onChanged: onChanged,
      activeThumbColor: Colors.deepPurple,
    );
  }
}
