import 'package:flutter/material.dart';

DateTime getCountryTime(String timezone) {
  try {
    final sign = timezone.contains("+") ? 1 : -1;

    final parts = timezone.replaceAll("UTC", "").split(":");
    final hours = int.parse(parts[0]);
    final minutes = parts.length > 1 ? int.parse(parts[1]) : 0;

    final nowUtc = DateTime.now().toUtc();

    return nowUtc.add(
      Duration(
        hours: sign * hours,
        minutes: sign * minutes,
      ),
    );
  } catch (e) {
    return DateTime.now();
  }
}

String formatTime(DateTime time) {
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.hour >= 12 ? "PM" : "AM";

  return "$hour:$minute $period";
}

class LiveTimeWidget extends StatefulWidget {
  final List timezones;

  const LiveTimeWidget({super.key, required this.timezones});

  @override
  State<LiveTimeWidget> createState() => _LiveTimeWidgetState();
}

class _LiveTimeWidgetState extends State<LiveTimeWidget> {
  late DateTime currentTime;

  @override
  void initState() {
    super.initState();
    _updateTime();
  }

  void _updateTime() {
    final tz = widget.timezones.isNotEmpty
        ? widget.timezones.first
        : "UTC+00:00";

    currentTime = getCountryTime(tz);

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _updateTime();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Local Time", style: TextStyle(color: Colors.white70)),
          Text(
            formatTime(currentTime),
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}