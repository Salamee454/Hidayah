import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:muslim_pro_replica/hijri_date_tile.dart';
import 'package:muslim_pro_replica/main.dart';
import 'package:muslim_pro_replica/provider/qibla_direction.dart';
import 'package:muslim_pro_replica/screens/chosen_surah.dart';
import 'package:muslim_pro_replica/screens/islamic_calender_screen.dart';
import 'package:muslim_pro_replica/screens/prayer_time_screen.dart';
import 'package:muslim_pro_replica/screens/quran_recitaion_screen.dart';
import 'package:muslim_pro_replica/widgets/quickacccesstile.dart';
import 'package:muslim_pro_replica/provider/prayer_times_provider.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PrayerTimesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: Text(
          'Hidayah',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(FontAwesomeIcons.signOut, color: Colors.white),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        child: ListView(
          padding: EdgeInsets.all(10),
          children: [
            Text(
              ' Quick Access',
              style: Theme.of(
                context,
              ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 20),
            Quickacccesstile(
              icon: Icons.menu_book_outlined,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => QuranRecitaionScreen(),
                  ),
                );
              },
              subtitle: 'Read the Holy book',
              title: 'Quran',
            ),
            const SizedBox(height: 12),
            Quickacccesstile(
              icon: FontAwesomeIcons.mosque,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => PrayerTimeScreen()),
                );
              },
              subtitle: 'Check out the next prayer time',
              title: 'Prayer times',
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Hadith Stories',
                        style:
                            Theme.of(context).textTheme.titleLarge!.copyWith(),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Explore inspiring storeies from the prophets life',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Read'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF6F1EB),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'assets/images/image2.png',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Tools',
              style: Theme.of(
                context,
              ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),
            Quickacccesstile(
              icon: Icons.compare_arrows_rounded,
              onTap: () {},
              subtitle: 'Find Qibla Direction',
              title: 'Qibla',
            ),
            const SizedBox(height: 20),
            Quickacccesstile(
              icon: Icons.calendar_month_outlined,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => IslamicCalenderScreen(),
                  ),
                );
              },
              subtitle: 'View Islamic Calender',
              title: 'Islamic Calender',
            ),
          ],
        ),
      ),
    );
  }
}
