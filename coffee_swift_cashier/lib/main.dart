import 'package:flutter/material.dart';
import 'package:coffee_swift_cashier/features/auth/login_page.dart';

import 'core/theme/app_theme.dart';

void main() {
  runApp(const CoffeeSwiftCashierApp());
}

class CoffeeSwiftCashierApp extends StatelessWidget {
  const CoffeeSwiftCashierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee Swift Cashier',
      theme: AppTheme.lightTheme,
      home: const LoginPage(),
    );
  }
}
