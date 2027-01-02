import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

import 'package:coffee_swift_cashier/features/transactions/checkout_page.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> products;
  final Map<String, int> cart;
  final VoidCallback onChanged;

  const CartPage({
    super.key,
    required this.products,
    required this.cart,
    required this.onChanged,
  });

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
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

  int get totalItems {
    return widget.cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  String formatPrice(int price) {
    return 'Rp ${price.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  void updateQuantity(String id, int quantity) {
    setState(() {
      if (quantity <= 0) {
        widget.cart.remove(id);
      } else {
        widget.cart[id] = quantity;
      }
    });

    widget.onChanged();
  }

  Future<void> checkout() async {
    if (widget.cart.isEmpty) return;

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CheckoutPage(products: widget.products, cart: widget.cart),
      ),
    );

    if (result == true && mounted) {
      setState(() {
        widget.cart.clear();
      });

      widget.onChanged();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaksi berhasil disimpan')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Belanja')),
      body: widget.cart.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 70,
                    color: AppColors.grey,
                  ),
                  SizedBox(height: 12),
                  Text('Keranjang masih kosong'),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: widget.cart.entries.map((entry) {
                      final product = widget.products.firstWhere(
                        (item) => item['id'] == entry.key,
                      );

                      final quantity = entry.value;
                      final price = product['price'] as int;

                      return Card(
                        color: Colors.white,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.coffee,
                                size: 35,
                                color: AppColors.mocha,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product['name'].toString(),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(formatPrice(price)),
                                    Text(
                                      'Subtotal: ${formatPrice(price * quantity)}',
                                      style: const TextStyle(
                                        color: AppColors.mocha,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () =>
                                        updateQuantity(entry.key, quantity - 1),
                                    icon: const Icon(
                                      Icons.remove_circle_outline,
                                    ),
                                  ),
                                  Text('$quantity'),
                                  IconButton(
                                    onPressed: () =>
                                        updateQuantity(entry.key, quantity + 1),
                                    icon: const Icon(Icons.add_circle_outline),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Total Produk: $totalItems'),
                          const Text('Total Pembayaran'),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        formatPrice(total),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.espresso,
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: checkout,
                          icon: const Icon(Icons.payment),
                          label: const Text('PROSES PEMBAYARAN'),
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
