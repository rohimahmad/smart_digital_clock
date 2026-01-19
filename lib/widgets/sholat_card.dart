import 'package:flutter/material.dart';

class SholatCard extends StatefulWidget {
  final String title;
  final String time;
  final Color color;
  final VoidCallback? onTap;

  const SholatCard({
    super.key,
    required this.title,
    required this.time,
    required this.color,
    this.onTap,
  });

  @override
  State<SholatCard> createState() => _SholatCardState();
}

class _SholatCardState extends State<SholatCard> {
  bool isAlarmActive = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: widget.color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                widget.time,
                style: TextStyle(
                  fontSize: 18,
                  color: widget.color,
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isAlarmActive = !isAlarmActive;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isAlarmActive
                        ? widget.color.withOpacity(0.3)
                        : Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    isAlarmActive ? Icons.alarm_on : Icons.alarm_off,
                    color: isAlarmActive ? widget.color : Colors.grey,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
