import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:muslim_pro_replica/hijri_date_tile.dart';
import 'package:muslim_pro_replica/main.dart';
import 'package:muslim_pro_replica/provider/qibla_direction.dart';
import 'package:muslim_pro_replica/screens/accountscreen.dart';
import 'package:muslim_pro_replica/screens/chosen_surah.dart';
import 'package:muslim_pro_replica/screens/islamic_calender_screen.dart';
import 'package:muslim_pro_replica/screens/prayer_time_screen.dart';
import 'package:muslim_pro_replica/screens/quran_recitaion_screen.dart';
import 'package:muslim_pro_replica/widgets/quickacccesstile.dart';
import 'package:muslim_pro_replica/provider/prayer_times_provider.dart';
import 'package:provider/provider.dart';
import 'package:muslim_pro_replica/screens/main_screen.dart';

class Tabsscreen extends StatefulWidget {
  const Tabsscreen({super.key});

  @override
  State<Tabsscreen> createState() => _TabsscreenState();
}

class _TabsscreenState extends State<Tabsscreen> {
  int selectedPage = 0;

  void selectPage(index) {
    setState(() {
      selectedPage = index;
    });
  }

  @override
  void initState() {
    super.initState();
    print("Tabsscreen loaded!");
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const MainScreen(), // Replace with your Home widget
      const QuranRecitaionScreen(), // Replace with Quran screen
      const Center(child: Text('Qibla screen')), // Replace with Qibla screen
      PrayerTimeScreen(), // Replace with Calendar widget
      const Accountscreen(), // Replace with Account screen
    ];

    Widget activePage = pages[selectedPage];
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onSecondary,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedPage,
        onTap: selectPage,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.brown,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.house),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Quran',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.lock_clock), label: 'Qibla'),
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.personPraying),
            label: 'Prayer',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
      body: pages[selectedPage],
    );
  }
}
