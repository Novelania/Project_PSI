import 'package:flutter/material.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  DateTimeRange? selectedRange;

  final List<Map<String, dynamic>> sales = [
    {
      'invoice': 'INV-001',
      'date': DateTime(2026, 12, 29),
      'product': 'Kopi Susu Gula Aren',
      'quantity': 1,
      'total': 18000,
      'payment': 'Tunai',
    },
    {
      'invoice': 'INV-002',
      'date': DateTime(2026, 12, 29),
      'product': 'Matcha Latte',
      'quantity': 1,
      'total': 22000,
      'payment': 'Tunai',
    },
    {
      'invoice': 'INV-003',
      'date': DateTime(2026, 12, 28),
      'product': 'Americano',
      'quantity': 2,
      'total': 30000,
      'payment': 'QRIS',
    },
    {
      'invoice': 'INV-004',
      'date': DateTime(2026, 12, 27),
      'product': 'Kopi Susu Gula Aren',
      'quantity': 3,
      'total': 54000,
      'payment': 'Tunai',
    },
    {
      'invoice': 'INV-005',
      'date': DateTime(2026, 12, 26),
      'product': 'Matcha Latte',
      'quantity': 2,
      'total': 44000,
      'payment': 'QRIS',
    },
  ];

  String formatRupiah(int value) {
    return 'Rp ${value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  List<Map<String, dynamic>> get filteredSales {
    if (selectedRange == null) return sales;

    return sales.where((sale) {
      final date = sale['date'] as DateTime;

      final start = DateTime(
        selectedRange!.start.year,
        selectedRange!.start.month,
        selectedRange!.start.day,
      );

      final end = DateTime(
        selectedRange!.end.year,
        selectedRange!.end.month,
        selectedRange!.end.day,
        23,
        59,
        59,
      );

      return !date.isBefore(start) && !date.isAfter(end);
    }).toList();
  }

  int get totalRevenue {
    return filteredSales.fold(
      0,
      (total, sale) => total + (sale['total'] as int),
    );
  }

  int get totalTransactions => filteredSales.length;

  int get totalItems {
    return filteredSales.fold(
      0,
      (total, sale) => total + (sale['quantity'] as int),
    );
  }

  Map<String, int> get bestSellingProducts {
    final result = <String, int>{};

    for (final sale in filteredSales) {
      final name = sale['product'] as String;
      final quantity = sale['quantity'] as int;

      result[name] = (result[name] ?? 0) + quantity;
    }

    return result;
  }

  Future<void> chooseDateRange() async {
    final now = DateTime.now();

    final result = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(now.year + 2),
      initialDateRange: selectedRange,
    );

    if (result != null) {
      setState(() {
        selectedRange = result;
      });
    }
  }

  void resetFilter() {
    setState(() {
      selectedRange = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bestProducts = bestSellingProducts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final dailySales = <String, int>{};

    for (final sale in filteredSales) {
      final date = sale['date'] as DateTime;
      final key = formatDate(date);

      dailySales[key] = (dailySales[key] ?? 0) + (sale['total'] as int);
    }

    final chartEntries = dailySales.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    final maxRevenue = chartEntries.isEmpty
        ? 1
        : chartEntries
              .map((item) => item.value)
              .reduce((a, b) => a > b ? a : b);

    return Container(
      color: const Color(0xFFF7F1E8),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Laporan Penjualan',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pantau pendapatan dan performa penjualan Coffee Swift.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 22),

          Wrap(
            spacing: 12,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              OutlinedButton.icon(
                onPressed: chooseDateRange,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  selectedRange == null
                      ? 'Pilih Periode'
                      : '${formatDate(selectedRange!.start)} - '
                            '${formatDate(selectedRange!.end)}',
                ),
              ),
              if (selectedRange != null)
                TextButton.icon(
                  onPressed: resetFilter,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _ReportCard(
                  title: 'Total Pendapatan',
                  value: formatRupiah(totalRevenue),
                  icon: Icons.payments_outlined,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _ReportCard(
                  title: 'Total Transaksi',
                  value: '$totalTransactions',
                  icon: Icons.receipt_long_outlined,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _ReportCard(
                  title: 'Produk Terjual',
                  value: '$totalItems',
                  icon: Icons.shopping_bag_outlined,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          Expanded(
            flex: 3,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Grafik Penjualan Harian',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: chartEntries.isEmpty
                              ? const Center(
                                  child: Text('Belum ada data penjualan.'),
                                )
                              : Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: chartEntries.map((entry) {
                                    final height =
                                        (entry.value / maxRevenue) * 30;

                                    return Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 5,
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Text(
                                              formatRupiah(entry.value),
                                              style: const TextStyle(
                                                fontSize: 10,
                                              ),
                                            ),
                                            const SizedBox(height: 6),
                                            Container(
                                              height: height.clamp(8, 30),
                                              width: 35,
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF75452E),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              entry.key.substring(0, 5),
                                              style: const TextStyle(
                                                fontSize: 10,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  flex: 2,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Produk Terlaris',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Expanded(
                          child: bestProducts.isEmpty
                              ? const Center(
                                  child: Text('Belum ada data produk.'),
                                )
                              : ListView(
                                  children: bestProducts.map((product) {
                                    return ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      leading: const CircleAvatar(
                                        backgroundColor: Color(0xFFF7F1E8),
                                        child: Icon(
                                          Icons.coffee,
                                          color: Color(0xFF75452E),
                                        ),
                                      ),
                                      title: Text(
                                        product.key,
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                      subtitle: Text(
                                        '${product.value} terjual',
                                      ),
                                    );
                                  }).toList(),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Detail Penjualan',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: filteredSales.isEmpty
                        ? const Center(
                            child: Text(
                              'Tidak ada transaksi pada periode ini.',
                            ),
                          )
                        : SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: SingleChildScrollView(
                              child: DataTable(
                                columns: const [
                                  DataColumn(label: Text('No. Faktur')),
                                  DataColumn(label: Text('Tanggal')),
                                  DataColumn(label: Text('Produk')),
                                  DataColumn(label: Text('Jumlah')),
                                  DataColumn(label: Text('Total')),
                                  DataColumn(label: Text('Pembayaran')),
                                ],
                                rows: filteredSales.map((sale) {
                                  return DataRow(
                                    cells: [
                                      DataCell(Text(sale['invoice'])),
                                      DataCell(Text(formatDate(sale['date']))),
                                      DataCell(Text(sale['product'])),
                                      DataCell(Text('${sale['quantity']}')),
                                      DataCell(
                                        Text(formatRupiah(sale['total'])),
                                      ),
                                      DataCell(Text(sale['payment'])),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _ReportCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF75452E), size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
                const SizedBox(height: 7),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF302019),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
