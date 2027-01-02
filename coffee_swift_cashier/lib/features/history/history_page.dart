import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../services/transaction_service.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String selectedFilter = 'Semua';

  String formatPrice(int price) {
    return 'Rp ${price.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year} '
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final allTransactions = TransactionService.transactions;

    final filteredTransactions = allTransactions.where((transaction) {
      return selectedFilter == 'Semua' ||
          transaction['paymentMethod'] == selectedFilter;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: ['Semua', 'Tunai', 'QRIS'].map((filter) {
                final selected = selectedFilter == filter;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: ChoiceChip(
                      label: SizedBox(
                        width: double.infinity,
                        child: Text(filter, textAlign: TextAlign.center),
                      ),
                      selected: selected,
                      selectedColor: AppColors.mocha,
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppColors.espresso,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedFilter = filter;
                        });
                      },
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: filteredTransactions.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 65,
                          color: AppColors.grey,
                        ),
                        SizedBox(height: 12),
                        Text('Belum ada transaksi'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final transaction = filteredTransactions[index];

                      return Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          title: Text(
                            transaction['invoice'].toString(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.espresso,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  formatDate(transaction['date'] as DateTime),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Meja: ${transaction['tableNumber'].toString().isEmpty ? '-' : transaction['tableNumber']}',
                                ),
                                Text(
                                  'Pembayaran: ${transaction['paymentMethod']}',
                                ),
                                Text('Status: ${transaction['status']}'),
                              ],
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.mocha,
                          ),
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                final items = transaction['items'] as List;

                                return AlertDialog(
                                  title: Text(
                                    transaction['invoice'].toString(),
                                  ),
                                  content: SizedBox(
                                    width: double.maxFinite,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ...items.map((item) {
                                          return ListTile(
                                            contentPadding: EdgeInsets.zero,
                                            title: Text(
                                              item['name'].toString(),
                                            ),
                                            subtitle: Text(
                                              '${item['quantity']} x ${formatPrice(item['price'] as int)}',
                                            ),
                                            trailing: Text(
                                              formatPrice(
                                                item['subtotal'] as int,
                                              ),
                                            ),
                                          );
                                        }),
                                        const Divider(),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text(
                                              'Total',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              formatPrice(
                                                transaction['total'] as int,
                                              ),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: AppColors.mocha,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text('Tutup'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
