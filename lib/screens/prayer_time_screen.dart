import 'package:flutter/material.dart';
import 'package:muslim_pro_replica/models/prayertimes.dart';
import 'package:muslim_pro_replica/widgets/prayer_time_tile.dart';
import 'package:provider/provider.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:muslim_pro_replica/provider/prayer_times_provider.dart';

class PrayerTimeScreen extends StatefulWidget {
  const PrayerTimeScreen({super.key});

  @override
  State<PrayerTimeScreen> createState() => _PrayerTimeScreenState();
}

class _PrayerTimeScreenState extends State<PrayerTimeScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () =>
          Provider.of<PrayerTimesProvider>(
            context,
            listen: false,
          ).fetchPrayertimes(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PrayerTimesProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: Text(
          'Prayer Times',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
      ),
      body:
          provider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : provider.prayertimes == null
              ? Center(child: const Text('NO DATA AVAILABLE'))
              : Column(
                children: [
                  Container(
                    width: double.infinity,

                    padding: EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(FontAwesomeIcons.locationArrow),
                        const SizedBox(width: 10),
                        Text(
                          provider.locationname ?? 'Unknown Location',
                          style:
                              Theme.of(
                                context,
                              ).textTheme.titleMedium!.copyWith(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  PrayerTimeTile(
                    name: 'Fajr',
                    time: provider.prayertimes!.fajr,
                  ),
                  PrayerTimeTile(
                    name: 'Dhuhur',
                    time: provider.prayertimes!.zhuhur,
                  ),
                  PrayerTimeTile(name: 'Asr', time: provider.prayertimes!.Asr),
                  PrayerTimeTile(
                    name: 'Maghrib',
                    time: provider.prayertimes!.Magrib,
                  ),
                  PrayerTimeTile(
                    name: 'Isha',
                    time: provider.prayertimes!.Isha,
                  ),
                ],
              ),
    );
  }
}
