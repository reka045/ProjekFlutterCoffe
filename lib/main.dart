import 'package:flutter/material.dart';
import 'package:flutter_application_2/halaman.dart';
import 'package:flutter_application_2/PilihMenuPage.dart';
import 'package:flutter_application_2/MenuPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CoffeePage(), // tampilkan halaman coffee
    );
  }
}