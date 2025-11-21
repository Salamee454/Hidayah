import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:muslim_pro_replica/screens/chosen_surah.dart';

class QuranRecitaionScreen extends StatefulWidget {
  const QuranRecitaionScreen({super.key});

  @override
  State<QuranRecitaionScreen> createState() => _QuranRecitaionScreenState();
}

class _QuranRecitaionScreenState extends State<QuranRecitaionScreen> {
  List<dynamic> surahs = [];
  Future<List<dynamic>> getSurah() async {
    final response = await http.get(
      Uri.parse("https://api.alquran.cloud/v1/surah"),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body)['data'];
      return data;
    } else {
      throw Exception('failed to load data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Quran',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium!.copyWith(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.secondary,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        child: FutureBuilder(
          future: getSurah(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Text('error ${snapshot.error}');
            } else if (!snapshot.hasData || snapshot.data == null) {
              return Center(child: Text('no data found'));
            }
            final surahs = snapshot.data!;

            return ListView.builder(
              itemCount: surahs.length,
              itemBuilder: (context, index) {
                final surah = surahs[index];
                return ListTile(
                  leading: Icon(FontAwesomeIcons.bookOpen),
                  title: Text(
                    surah['name'],
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    surah['englishName'],
                    style: Theme.of(context).textTheme.titleMedium,
                  ),

                  onTap: () {
                    print('tapped');
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder:
                            (context) => ChosenSurah(
                              surahName: surah['name'],
                              surahNumber: surah['number'],
                              engSurahName: surah['englishNameTranslation'],
                            ),
                      ),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
