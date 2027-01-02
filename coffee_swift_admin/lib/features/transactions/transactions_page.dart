import 'package:flutter/material.dart';

class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  final List<Map<String, dynamic>> products = [
    {'id': 1, 'name': 'Kopi Susu Gula Aren', 'price': 18000, 'stock': 48},
    {'id': 2, 'name': 'Americano', 'price': 15000, 'stock': 40},
    {'id': 3, 'name': 'Matcha Latte', 'price': 22000, 'stock': 30},
  ];

  final List<Map<String, dynamic>> cart = [];
  final List<Map<String, dynamic>> transactions = [];

  int? selectedProductId = 1;
  final quantityController = TextEditingController(text: '1');
  final tableController = TextEditingController();

  String formatRupiah(int value) {
    return 'Rp ${value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  int get subtotal {
    return cart.fold(0, (total, item) => total + item['subtotal'] as int);
  }

  void addToCart() {
    final quantity = int.tryParse(quantityController.text.trim());

    if (quantity == null || quantity <= 0) {
      showMessage('Jumlah pembelian tidak valid.');
      return;
    }

    final productIndex = products.indexWhere(
      (product) => product['id'] == selectedProductId,
    );

    if (productIndex == -1) return;

    final product = products[productIndex];

    final cartIndex = cart.indexWhere(
      (item) => item['id'] == selectedProductId,
    );

    final existingQuantity = cartIndex == -1
        ? 0
        : cart[cartIndex]['quantity'] as int;

    if (existingQuantity + quantity > product['stock']) {
      showMessage('Jumlah melebihi stok yang tersedia.');
      return;
    }

    setState(() {
      if (cartIndex != -1) {
        cart[cartIndex]['quantity'] += quantity;
        cart[cartIndex]['subtotal'] =
            cart[cartIndex]['quantity'] * product['price'];
      } else {
        cart.add({
          'id': product['id'],
          'name': product['name'],
          'price': product['price'],
          'quantity': quantity,
          'subtotal': product['price'] * quantity,
        });
      }
    });

    quantityController.text = '1';
  }

  void updateQuantity(int index, int change) {
    final newQuantity = cart[index]['quantity'] + change;

    final product = products.firstWhere(
      (item) => item['id'] == cart[index]['id'],
    );

    if (newQuantity <= 0) {
      setState(() => cart.removeAt(index));
      return;
    }

    if (newQuantity > product['stock']) {
      showMessage('Stok tidak mencukupi.');
      return;
    }

    setState(() {
      cart[index]['quantity'] = newQuantity;
      cart[index]['subtotal'] = newQuantity * cart[index]['price'];
    });
  }

  void removeFromCart(int index) {
    setState(() => cart.removeAt(index));
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void checkout() {
    if (cart.isEmpty) {
      showMessage('Keranjang masih kosong.');
      return;
    }

    String paymentMethod = 'tunai';
    String orderStatus = 'tunggu';

    final paymentController = TextEditingController(text: subtotal.toString());

    final tableNumberController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final paid = int.tryParse(paymentController.text) ?? 0;
            final change = paid - subtotal;

            return AlertDialog(
              title: const Text('Pembayaran Transaksi'),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Pembayaran',
                        style: TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        formatRupiah(subtotal),
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF302019),
                        ),
                      ),
                      const SizedBox(height: 20),

                      TextField(
                        controller: tableNumberController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Nomor Meja (opsional)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),

                      DropdownButtonFormField<String>(
                        initialValue: paymentMethod,
                        decoration: const InputDecoration(
                          labelText: 'Metode Pembayaran',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'tunai',
                            child: Text('Tunai'),
                          ),
                          DropdownMenuItem(value: 'qris', child: Text('QRIS')),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              paymentMethod = value;
                            });
                          }
                        },
                      ),

                      if (paymentMethod == 'tunai') ...[
                        const SizedBox(height: 16),
                        TextField(
                          controller: paymentController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Bayar',
                            border: OutlineInputBorder(),
                          ),
                          onChanged: (_) => setDialogState(() {}),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Kembalian: ${formatRupiah(change < 0 ? 0 : change)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ] else ...[
                        const SizedBox(height: 14),
                        const Text(
                          'Pembayaran QRIS dipilih. '
                          'Konfirmasi pembayaran masih simulasi.',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],

                      const SizedBox(height: 16),

                      DropdownButtonFormField<String>(
                        initialValue: orderStatus,
                        decoration: const InputDecoration(
                          labelText: 'Status Pesanan',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'tunggu',
                            child: Text('Tunggu'),
                          ),
                          DropdownMenuItem(
                            value: 'proses',
                            child: Text('Proses'),
                          ),
                          DropdownMenuItem(
                            value: 'selesai',
                            child: Text('Selesai'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              orderStatus = value;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF75452E),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    final paid = paymentMethod == 'qris'
                        ? subtotal
                        : int.tryParse(paymentController.text) ?? 0;

                    if (paymentMethod == 'tunai' && paid < subtotal) {
                      showMessage('Jumlah pembayaran masih kurang.');
                      return;
                    }

                    final invoice =
                        'INV-${(transactions.length + 1).toString().padLeft(3, '0')}';

                    setState(() {
                      transactions.insert(0, {
                        'invoice': invoice,
                        'date': DateTime.now(),
                        'table': tableNumberController.text.trim().isEmpty
                            ? '-'
                            : tableNumberController.text.trim(),
                        'total': subtotal,
                        'payment': paymentMethod,
                        'paid': paid,
                        'change': paid - subtotal,
                        'status': orderStatus,
                        'items': cart.map((item) {
                          return Map<String, dynamic>.from(item);
                        }).toList(),
                      });

                      cart.clear();
                    });

                    Navigator.pop(dialogContext);

                    showMessage('Transaksi $invoice berhasil disimpan.');
                  },
                  child: const Text('Simpan Transaksi'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  String statusLabel(String status) {
    switch (status) {
      case 'tunggu':
        return 'Tunggu';
      case 'proses':
        return 'Proses';
      default:
        return 'Selesai';
    }
  }

  Color statusColor(String status) {
    switch (status) {
      case 'tunggu':
        return Colors.orange;
      case 'proses':
        return Colors.blue;
      default:
        return Colors.green;
    }
  }

  @override
  void dispose() {
    quantityController.dispose();
    tableController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F1E8),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manajemen Transaksi',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Kelola transaksi penjualan Coffee Swift.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 24),

          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                          'Pilih Produk',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 18),

                        DropdownButtonFormField<int>(
                          initialValue: selectedProductId,
                          decoration: const InputDecoration(
                            labelText: 'Produk',
                            border: OutlineInputBorder(),
                          ),
                          items: products.map((product) {
                            return DropdownMenuItem<int>(
                              value: product['id'],
                              child: Text(product['name']),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedProductId = value;
                            });
                          },
                        ),
                        const SizedBox(height: 14),

                        TextField(
                          controller: quantityController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 16),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: addToCart,
                            icon: const Icon(Icons.add_shopping_cart),
                            label: const Text('Tambah ke Keranjang'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF75452E),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.all(16),
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),
                        const Divider(),
                        const SizedBox(height: 12),

                        const Text(
                          'Keranjang Belanja',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Expanded(
                          child: cart.isEmpty
                              ? const Center(
                                  child: Text(
                                    'Keranjang masih kosong.',
                                    style: TextStyle(color: Colors.black54),
                                  ),
                                )
                              : ListView.builder(
                                  itemCount: cart.length,
                                  itemBuilder: (context, index) {
                                    final item = cart[index];

                                    return ListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(item['name']),
                                      subtitle: Text(
                                        '${formatRupiah(item['price'])} x ${item['quantity']}',
                                      ),
                                      trailing: SizedBox(
                                        width: 145,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            IconButton(
                                              icon: const Icon(
                                                Icons.remove_circle_outline,
                                                size: 19,
                                              ),
                                              onPressed: () {
                                                updateQuantity(index, -1);
                                              },
                                            ),
                                            Text('${item['quantity']}'),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.add_circle_outline,
                                                size: 19,
                                              ),
                                              onPressed: () {
                                                updateQuantity(index, 1);
                                              },
                                            ),
                                            IconButton(
                                              icon: const Icon(
                                                Icons.delete_outline,
                                                color: Colors.red,
                                                size: 19,
                                              ),
                                              onPressed: () {
                                                removeFromCart(index);
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),

                        const Divider(),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              formatRupiah(subtotal),
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF75452E),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: cart.isEmpty ? null : checkout,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF75452E),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.all(16),
                            ),
                            child: const Text('Proses Pembayaran'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 20),

                Expanded(
                  flex: 4,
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
                          'Riwayat Transaksi',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Expanded(
                          child: transactions.isEmpty
                              ? const Center(
                                  child: Text(
                                    'Belum ada transaksi.',
                                    style: TextStyle(color: Colors.black54),
                                  ),
                                )
                              : SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: SingleChildScrollView(
                                    child: DataTable(
                                      columns: const [
                                        DataColumn(label: Text('No. Faktur')),
                                        DataColumn(label: Text('Meja')),
                                        DataColumn(label: Text('Total')),
                                        DataColumn(label: Text('Pembayaran')),
                                        DataColumn(label: Text('Status')),
                                      ],
                                      rows: transactions.map((transaction) {
                                        final status =
                                            transaction['status'] as String;

                                        return DataRow(
                                          cells: [
                                            DataCell(
                                              Text(transaction['invoice']),
                                            ),
                                            DataCell(
                                              Text(transaction['table']),
                                            ),
                                            DataCell(
                                              Text(
                                                formatRupiah(
                                                  transaction['total'],
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                transaction['payment']
                                                    .toString()
                                                    .toUpperCase(),
                                              ),
                                            ),
                                            DataCell(
                                              Text(
                                                statusLabel(status),
                                                style: TextStyle(
                                                  color: statusColor(status),
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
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
          ),
        ],
      ),
    );
  }
}
