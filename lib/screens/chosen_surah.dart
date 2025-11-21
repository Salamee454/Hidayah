import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ChosenSurah extends StatefulWidget {
  final String surahName;
  final int surahNumber;
  final String engSurahName;

  const ChosenSurah({
    super.key,
    required this.surahName,
    required this.surahNumber,
    required this.engSurahName,
  });

  @override
  State<ChosenSurah> createState() => _ChosenSurahState();
}

class _ChosenSurahState extends State<ChosenSurah> {
  // https://api.alquran.cloud/v1/surah/{number}
  Future<Map<String, dynamic>> surahdetails() async {
    final response = await http.get(
      Uri.parse('https://api.alquran.cloud/v1/surah/${widget.surahNumber}'),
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
      appBar: AppBar(title: Text(widget.engSurahName), centerTitle: true),
      body: FutureBuilder(
        future: surahdetails(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Text('error ${snapshot.error}');
          } else if (!snapshot.hasData || snapshot.data == null) {
            return Center(child: Text('no data found'));
          }
          final surahData = snapshot.data!;
          final List verses = surahData['ayahs'];

          return ListView.builder(
            itemCount: verses.length,
            itemBuilder: (context, index) {
              final ayah = verses[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${ayah['text']}',
                    textDirection: TextDirection.rtl,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${ayah['numberInSurah']}. ${ayah['text']}',
                    style: TextStyle(fontSize: 22, color: Colors.black),
                  ),
                  Divider(),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
