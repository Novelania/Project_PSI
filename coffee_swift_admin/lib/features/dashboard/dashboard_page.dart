import 'package:coffee_swift_admin/features/reports/reports_page.dart';
import 'package:coffee_swift_admin/features/users/users_page.dart';
import 'package:flutter/material.dart';
import 'package:coffee_swift_admin/features/products/products_page.dart';
import 'package:coffee_swift_admin/features/categories/categories_page.dart';
import 'package:coffee_swift_admin/features/suppliers/suppliers_page.dart';
import 'package:coffee_swift_admin/features/inventory/inventory_page.dart';
import 'package:coffee_swift_admin/features/transactions/transactions_page.dart';

import 'widgets/sidebar.dart';
import 'widgets/summary_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final List<Map<String, String>> transactions = [
    {
      'invoice': 'INV-001',
      'customer': 'Pelanggan Umum',
      'date': '29 Des 2026',
      'total': 'Rp 36.000',
      'status': 'Selesai',
    },
    {
      'invoice': 'INV-002',
      'customer': 'Pelanggan Umum',
      'date': '29 Des 2026',
      'total': 'Rp 22.000',
      'status': 'Selesai',
    },
    {
      'invoice': 'INV-003',
      'customer': 'Pelanggan Umum',
      'date': '29 Des 2026',
      'total': 'Rp 18.000',
      'status': 'Proses',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            selectedIndex: selectedIndex,
            onItemSelected: (index) {
              setState(() => selectedIndex = index);
            },
          ),
          Expanded(
            child: selectedIndex == 1
                ? const ProductsPage()
                : selectedIndex == 2
                ? const CategoriesPage()
                : selectedIndex == 3
                ? const SuppliersPage()
                : selectedIndex == 4
                ? const InventoryPage()
                : selectedIndex == 5
                ? const TransactionsPage()
                : selectedIndex == 6
                ? const ReportsPage()
                : selectedIndex == 7
                ? const UsersPage()
                : Container(
                    color: const Color(0xFFF7F1E8),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Dashboard',
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF302019),
                                    ),
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'Selamat datang di Coffee Swift Admin.',
                                    style: TextStyle(color: Colors.black54),
                                  ),
                                ],
                              ),
                              CircleAvatar(
                                backgroundColor: Color(0xFF75452E),
                                child: Icon(Icons.person, color: Colors.white),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),

                          LayoutBuilder(
                            builder: (context, constraints) {
                              final columns = constraints.maxWidth > 1000
                                  ? 4
                                  : 2;
                              return GridView.count(
                                crossAxisCount: columns,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 1.7,
                                children: const [
                                  SummaryCard(
                                    title: 'Total Penjualan',
                                    value: 'Rp 2.450.000',
                                    icon: Icons.payments_outlined,
                                    subtitle: 'Penjualan hari ini',
                                  ),
                                  SummaryCard(
                                    title: 'Total Transaksi',
                                    value: '128',
                                    icon: Icons.receipt_long_outlined,
                                    subtitle: 'Transaksi hari ini',
                                  ),
                                  SummaryCard(
                                    title: 'Total Produk',
                                    value: '24',
                                    icon: Icons.inventory_2_outlined,
                                    subtitle: 'Produk terdaftar',
                                  ),
                                  SummaryCard(
                                    title: 'Stok Menipis',
                                    value: '3',
                                    icon: Icons.warning_amber_outlined,
                                    subtitle: 'Produk perlu diperiksa',
                                  ),
                                ],
                              );
                            },
                          ),

                          const SizedBox(height: 30),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Ringkasan Penjualan',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF302019),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                SizedBox(
                                  height: 200,
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: const [
                                      _BarItem(day: 'Sen', height: 65),
                                      _BarItem(day: 'Sel', height: 100),
                                      _BarItem(day: 'Rab', height: 80),
                                      _BarItem(day: 'Kam', height: 135),
                                      _BarItem(day: 'Jum', height: 110),
                                      _BarItem(day: 'Sab', height: 140),
                                      _BarItem(day: 'Min', height: 125),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 30),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Transaksi Terbaru',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF302019),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: DataTable(
                                    columns: const [
                                      DataColumn(label: Text('No. Faktur')),
                                      DataColumn(label: Text('Pelanggan')),
                                      DataColumn(label: Text('Tanggal')),
                                      DataColumn(label: Text('Total')),
                                      DataColumn(label: Text('Status')),
                                    ],
                                    rows: transactions.map((item) {
                                      return DataRow(
                                        cells: [
                                          DataCell(Text(item['invoice']!)),
                                          DataCell(Text(item['customer']!)),
                                          DataCell(Text(item['date']!)),
                                          DataCell(Text(item['total']!)),
                                          DataCell(Text(item['status']!)),
                                        ],
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _BarItem extends StatelessWidget {
  final String day;
  final double height;

  const _BarItem({required this.day, required this.height});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 28,
          height: height,
          decoration: BoxDecoration(
            color: const Color(0xFF75452E),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        const SizedBox(height: 8),
        Text(day, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }
}
