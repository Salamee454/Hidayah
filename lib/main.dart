import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:muslim_pro_replica/firebase_options.dart';
import 'package:muslim_pro_replica/provider/authentication_provider.dart';
import 'package:muslim_pro_replica/provider/calender_provider.dart';
import 'package:muslim_pro_replica/provider/hijri_calender_provider.dart';

import 'package:muslim_pro_replica/provider/prayer_times_provider.dart';
import 'package:muslim_pro_replica/provider/qibla_direction.dart';
import 'package:muslim_pro_replica/screens/login_screen.dart';
import 'package:muslim_pro_replica/screens/splashscreen.dart';

import 'package:muslim_pro_replica/screens/tabsscreen.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:muslim_pro_replica/screens/welcome_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PrayerTimesProvider()),
        ChangeNotifierProvider(create: (_) => HijriCalenderProvider()),
        ChangeNotifierProvider(create: (_) => CalenderProvider()),
        ChangeNotifierProvider(create: (_) => QiblaDirection()),
        ChangeNotifierProvider(create: (_) => AuthenticationProvider()),
      ],
      child: App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Replica',
      theme: ThemeData().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 242, 153, 10),
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (ctx, snapshot) {
          print("StreamBuilder snapshot: ${snapshot.hasData}");
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SplashScreen();
          }
          if (snapshot.hasData) {
            return Tabsscreen();
          }

          return LoginScreen();
        },
      ),
    );
  }
}
