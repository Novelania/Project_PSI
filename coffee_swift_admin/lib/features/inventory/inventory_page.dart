import 'package:flutter/material.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({super.key});

  @override
  State<InventoryPage> createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  final List<Map<String, dynamic>> products = [
    {'id': 1, 'name': 'Kopi Susu Gula Aren', 'stock': 48, 'minimum': 10},
    {'id': 2, 'name': 'Americano', 'stock': 40, 'minimum': 10},
    {'id': 3, 'name': 'Matcha Latte', 'stock': 30, 'minimum': 10},
  ];

  final List<Map<String, dynamic>> mutations = [];

  String selectedFilter = 'Semua';

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedFilter == 'Stok Menipis') {
      return products
          .where((product) => product['stock'] <= product['minimum'])
          .toList();
    }

    return products;
  }

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year} '
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  void showMutationDialog() {
    int selectedProductId = products.first['id'];
    String selectedType = 'masuk';

    final quantityController = TextEditingController();
    final noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Tambah Mutasi Stok'),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DropdownButtonFormField<int>(
                        initialValue: selectedProductId,
                        decoration: const InputDecoration(
                          labelText: 'Pilih Produk',
                          border: OutlineInputBorder(),
                        ),
                        items: products.map((product) {
                          return DropdownMenuItem<int>(
                            value: product['id'],
                            child: Text(product['name']),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedProductId = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        initialValue: selectedType,
                        decoration: const InputDecoration(
                          labelText: 'Jenis Mutasi',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'masuk',
                            child: Text('Stok Masuk'),
                          ),
                          DropdownMenuItem(
                            value: 'keluar',
                            child: Text('Stok Keluar'),
                          ),
                          DropdownMenuItem(
                            value: 'sesuai',
                            child: Text('Penyesuaian Stok'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedType = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: quantityController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Jumlah',
                          hintText: 'Masukkan jumlah stok',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: noteController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Catatan',
                          hintText: 'Masukkan keterangan mutasi',
                          border: OutlineInputBorder(),
                        ),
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
                    final quantity = int.tryParse(
                      quantityController.text.trim(),
                    );

                    final note = noteController.text.trim();

                    if (quantity == null || quantity <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Jumlah harus lebih dari 0.'),
                        ),
                      );
                      return;
                    }

                    final productIndex = products.indexWhere(
                      (product) => product['id'] == selectedProductId,
                    );

                    if (productIndex == -1) return;

                    final currentStock = products[productIndex]['stock'];

                    int newStock;

                    if (selectedType == 'masuk') {
                      newStock = currentStock + quantity;
                    } else if (selectedType == 'keluar') {
                      if (quantity > currentStock) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Stok tidak mencukupi.'),
                          ),
                        );
                        return;
                      }
                      newStock = currentStock - quantity;
                    } else {
                      newStock = quantity;
                    }

                    setState(() {
                      products[productIndex]['stock'] = newStock;

                      mutations.insert(0, {
                        'product': products[productIndex]['name'],
                        'type': selectedType,
                        'quantity': quantity,
                        'note': note.isEmpty ? '-' : note,
                        'date': DateTime.now(),
                      });
                    });

                    Navigator.pop(dialogContext);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Mutasi stok berhasil dicatat.'),
                      ),
                    );
                  },
                  child: const Text('Simpan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Color getMutationColor(String type) {
    switch (type) {
      case 'masuk':
        return Colors.green;
      case 'keluar':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  String getMutationLabel(String type) {
    switch (type) {
      case 'masuk':
        return 'Masuk';
      case 'keluar':
        return 'Keluar';
      default:
        return 'Sesuai';
    }
  }

  @override
  Widget build(BuildContext context) {
    final lowStockCount = products
        .where((product) => product['stock'] <= product['minimum'])
        .length;

    final displayedProducts = filteredProducts;

    return Container(
      color: const Color(0xFFF7F1E8),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manajemen Stok',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pantau stok dan catat mutasi produk Coffee Swift.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: _StockSummaryCard(
                  title: 'Total Produk',
                  value: '${products.length}',
                  icon: Icons.inventory_2_outlined,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _StockSummaryCard(
                  title: 'Stok Menipis',
                  value: '$lowStockCount',
                  icon: Icons.warning_amber_outlined,
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              const Expanded(
                child: Text(
                  'Daftar Stok Produk',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF302019),
                  ),
                ),
              ),
              DropdownButton<String>(
                value: selectedFilter,
                items: const [
                  DropdownMenuItem(value: 'Semua', child: Text('Semua Produk')),
                  DropdownMenuItem(
                    value: 'Stok Menipis',
                    child: Text('Stok Menipis'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedFilter = value;
                    });
                  }
                },
              ),
              const SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: products.isEmpty ? null : showMutationDialog,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Mutasi'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF75452E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Expanded(flex: 3, child: _StockTable(products: displayedProducts)),

          const SizedBox(height: 24),

          const Text(
            'Riwayat Mutasi Stok',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: mutations.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada riwayat mutasi stok.',
                        style: TextStyle(color: Colors.black54),
                      ),
                    )
                  : SingleChildScrollView(
                      child: DataTable(
                        columns: const [
                          DataColumn(label: Text('Tanggal')),
                          DataColumn(label: Text('Produk')),
                          DataColumn(label: Text('Jenis')),
                          DataColumn(label: Text('Jumlah')),
                          DataColumn(label: Text('Catatan')),
                        ],
                        rows: mutations.map((mutation) {
                          final type = mutation['type'] as String;

                          return DataRow(
                            cells: [
                              DataCell(Text(formatDate(mutation['date']))),
                              DataCell(Text(mutation['product'])),
                              DataCell(
                                Text(
                                  getMutationLabel(type),
                                  style: TextStyle(
                                    color: getMutationColor(type),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              DataCell(Text('${mutation['quantity']}')),
                              DataCell(Text(mutation['note'])),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StockSummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StockSummaryCard({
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
          Icon(icon, size: 30, color: const Color(0xFF75452E)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF302019),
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

class _StockTable extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const _StockTable({required this.products});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: DataTable(
            headingRowColor: WidgetStateProperty.all(const Color(0xFFF7F1E8)),
            columns: const [
              DataColumn(label: Text('No.')),
              DataColumn(label: Text('Nama Produk')),
              DataColumn(label: Text('Stok Saat Ini')),
              DataColumn(label: Text('Stok Minimum')),
              DataColumn(label: Text('Status')),
            ],
            rows: products.asMap().entries.map((entry) {
              final product = entry.value;
              final stock = product['stock'] as int;
              final minimum = product['minimum'] as int;
              final isLow = stock <= minimum;

              return DataRow(
                cells: [
                  DataCell(Text('${entry.key + 1}')),
                  DataCell(Text(product['name'])),
                  DataCell(
                    Text(
                      '$stock',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  DataCell(Text('$minimum')),
                  DataCell(
                    Text(
                      isLow ? 'Stok Menipis' : 'Aman',
                      style: TextStyle(
                        color: isLow ? Colors.red : Colors.green,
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
    );
  }
}
