import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../services/transaction_service.dart';
import 'receipt_page.dart';

class CheckoutPage extends StatefulWidget {
  final List<Map<String, dynamic>> products;
  final Map<String, int> cart;

  const CheckoutPage({super.key, required this.products, required this.cart});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final tableController = TextEditingController();
  final cashController = TextEditingController();

  String paymentMethod = 'Tunai';

  int get total {
    int result = 0;

    for (final entry in widget.cart.entries) {
      final product = widget.products.firstWhere(
        (item) => item['id'] == entry.key,
      );

      result += (product['price'] as int) * entry.value;
    }

    return result;
  }

  String formatPrice(int price) {
    return 'Rp ${price.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  Future<void> completeTransaction() async {
    final cash = int.tryParse(cashController.text) ?? 0;

    if (paymentMethod == 'Tunai' && cash < total) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Uang pembayaran belum mencukupi')),
      );
      return;
    }

    final transactionItems = widget.cart.entries.map((entry) {
      final product = widget.products.firstWhere(
        (item) => item['id'] == entry.key,
      );

      final price = product['price'] as int;

      return {
        'name': product['name'],
        'price': price,
        'quantity': entry.value,
        'subtotal': price * entry.value,
      };
    }).toList();

    final transaction = TransactionService.addTransaction(
      total: total,
      paymentMethod: paymentMethod,
      tableNumber: tableController.text.trim(),
      items: transactionItems,
    );

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReceiptPage(transaction: transaction),
      ),
    );

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    tableController.dispose();
    cashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cash = int.tryParse(cashController.text) ?? 0;
    final change = cash - total;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout Transaksi')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.espresso,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Total Pembayaran',
                    style: TextStyle(color: AppColors.latte),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    formatPrice(total),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            const Text(
              'Nomor Meja',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: tableController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'Masukkan nomor meja',
                prefixIcon: Icon(Icons.table_restaurant_outlined),
              ),
            ),
            const SizedBox(height: 22),

            const Text(
              'Metode Pembayaran',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            RadioGroup<String>(
              groupValue: paymentMethod,
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    paymentMethod = value;
                  });
                }
              },
              child: Column(
                children: [
                  RadioListTile<String>(
                    value: 'Tunai',
                    activeColor: AppColors.mocha,
                    title: const Text('Tunai'),
                    secondary: const Icon(Icons.payments_outlined),
                  ),
                  RadioListTile<String>(
                    value: 'QRIS',
                    activeColor: AppColors.mocha,
                    title: const Text('QRIS'),
                    secondary: const Icon(Icons.qr_code_2),
                  ),
                ],
              ),
            ),

            if (paymentMethod == 'Tunai') ...[
              const SizedBox(height: 15),
              const Text(
                'Uang Diterima',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: cashController,
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'Masukkan nominal uang',
                  prefixIcon: Icon(Icons.money),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                change >= 0
                    ? 'Kembalian: ${formatPrice(change)}'
                    : 'Kurang: ${formatPrice(change.abs())}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: change >= 0 ? AppColors.success : AppColors.danger,
                ),
              ),
            ],

            if (paymentMethod == 'QRIS')
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 15),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColors.latte.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Pembayaran QRIS masih berupa simulasi. '
                  'Belum terhubung dengan payment gateway.',
                  style: TextStyle(color: AppColors.espresso),
                ),
              ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: completeTransaction,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('SELESAIKAN TRANSAKSI'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
