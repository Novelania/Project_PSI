import 'package:flutter/material.dart';

import 'features/dashboard/dashboard_page.dart';

void main() {
  runApp(const CoffeeSwiftApp());
}

class CoffeeSwiftApp extends StatelessWidget {
  const CoffeeSwiftApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Swift Admin',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF7F1E8),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF75452E)),
      ),
      home: const DashboardPage(),
    );
  }
}
