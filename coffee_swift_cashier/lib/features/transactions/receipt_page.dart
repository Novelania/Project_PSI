import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class ReceiptPage extends StatelessWidget {
  final Map<String, dynamic> transaction;

  const ReceiptPage({super.key, required this.transaction});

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
    final items = transaction['items'] as List;

    final date = transaction['date'] as DateTime;

    return Scaffold(
      appBar: AppBar(title: const Text('Struk Pembayaran'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(Icons.check_circle, size: 65, color: AppColors.success),
            const SizedBox(height: 10),
            const Text(
              'Transaksi Berhasil!',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColors.espresso,
              ),
            ),
            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Column(
                      children: [
                        Text(
                          'COFFEE SWIFT',
                          style: TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: AppColors.espresso,
                          ),
                        ),
                        Text(
                          'Fast Service. Better Coffee.',
                          style: TextStyle(color: AppColors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(),

                  Text('No. Faktur: ${transaction['invoice']}'),
                  Text('Tanggal: ${formatDate(date)}'),
                  Text(
                    'Meja: ${transaction['tableNumber'].toString().isEmpty ? '-' : transaction['tableNumber']}',
                  ),
                  Text('Pembayaran: ${transaction['paymentMethod']}'),

                  const Divider(height: 30),

                  const Text(
                    'Detail Pesanan',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 12),

                  ...items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'].toString(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '${item['quantity']} x ${formatPrice(item['price'] as int)}',
                                  style: const TextStyle(
                                    color: AppColors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            formatPrice(item['subtotal'] as int),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    );
                  }),

                  const Divider(height: 25),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'TOTAL',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      Text(
                        formatPrice(transaction['total'] as int),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.mocha,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  const Center(
                    child: Text(
                      'Terima kasih telah berbelanja!',
                      style: TextStyle(color: AppColors.grey),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.check),
                label: const Text('SELESAI'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
