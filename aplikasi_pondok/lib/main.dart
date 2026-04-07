import 'package:aplikasi_pondok/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:aplikasi_pondok/pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pondokku App',
      theme: ThemeData(
        primaryColor: const Color(0xFF5DBB63),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}
