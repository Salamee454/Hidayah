import 'package:flutter/material.dart';

class PrayerTimeTile extends StatelessWidget {
  final String name;
  final String time;
  const PrayerTimeTile({super.key, required this.name, required this.time});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: Text(
            name,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(fontSize: 22),
          ),
          trailing: Text(
            time,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge!.copyWith(fontSize: 20),
          ),
        ),
      ],
    );
  }
}
