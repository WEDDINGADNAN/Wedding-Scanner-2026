import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

const String appVersion = "v0.0.10";

void main() {
  runApp(const WeddingScannerApp());
}

class WeddingScannerApp extends StatelessWidget {
  const WeddingScannerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wedding Scanner',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}