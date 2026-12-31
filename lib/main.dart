
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const KantinKitaApp());
}

class KantinKitaApp extends StatelessWidget {
  const KantinKitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kantin Kita',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00897B),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
