import 'package:flutter/material.dart';

void main() {
  runApp(const TaksarGoldApp());
}

class TaksarGoldApp extends StatelessWidget {
  const TaksarGoldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TAKSAR GOLD',
      home: Scaffold(
        backgroundColor: const Color(0xFFFFFBF2),
        appBar: AppBar(
          title: const Text('TAKSAR GOLD'),
          backgroundColor: const Color(0xFFD4AF37),
        ),
        body: const Center(
          child: Text(
            'به تکسار گلد خوش آمدید',
            style: TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }
}
