import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart';

class Prayertimes {
  final String fajr;
  final String zhuhur;
  final String Asr;
  final String Magrib;
  final String Isha;

  Prayertimes({
    required this.fajr,
    required this.zhuhur,
    required this.Asr,
    required this.Magrib,
    required this.Isha,
  });
  
}
