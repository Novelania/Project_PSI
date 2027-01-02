import 'package:flutter/material.dart';

import '../../features/dashboard/dashboard_page.dart';
import '../../features/products/products_page.dart';
import '../../features/history/history_page.dart';
import '../../features/cart/cart_page.dart';

class CashierNavigation extends StatefulWidget {
  const CashierNavigation({super.key});

  @override
  State<CashierNavigation> createState() => _CashierNavigationState();
}

class _CashierNavigationState extends State<CashierNavigation> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    DashboardPage(),
    ProductsPage(),
    CartPage(products: [], cart: {}, onChanged: _emptyCallback),
    HistoryPage(),
  ];

  static void _emptyCallback() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF75452E),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.coffee_outlined),
            label: 'Produk',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Riwayat',
          ),
        ],
      ),
    );
  }
}
