import 'package:flutter/material.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Kopi Susu Gula Aren',
      'category': 'Kopi',
      'cost': 10000,
      'price': 18000,
      'stock': 48,
    },
    {
      'name': 'Americano',
      'category': 'Kopi',
      'cost': 8000,
      'price': 15000,
      'stock': 40,
    },
    {
      'name': 'Matcha Latte',
      'category': 'Non-Kopi',
      'cost': 13000,
      'price': 22000,
      'stock': 30,
    },
  ];

  String formatRupiah(int value) {
    return 'Rp ${value.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  List<Map<String, dynamic>> get filteredProducts {
    final keyword = searchController.text.toLowerCase();

    return products.where((product) {
      return product['name'].toString().toLowerCase().contains(keyword);
    }).toList();
  }

  void showProductDialog({int? index}) {
    final isEdit = index != null;
    final product = isEdit ? products[index] : null;

    final nameController = TextEditingController(text: product?['name'] ?? '');
    final costController = TextEditingController(
      text: product?['cost'].toString() ?? '',
    );
    final priceController = TextEditingController(
      text: product?['price'].toString() ?? '',
    );
    final stockController = TextEditingController(
      text: product?['stock'].toString() ?? '',
    );

    String selectedCategory = product?['category'] ?? 'Kopi';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(isEdit ? 'Edit Produk' : 'Tambah Produk'),
              content: SizedBox(
                width: 400,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Produk',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      DropdownButtonFormField<String>(
                        initialValue: selectedCategory,
                        decoration: const InputDecoration(
                          labelText: 'Kategori',
                          border: OutlineInputBorder(),
                        ),
                        items: ['Kopi', 'Non-Kopi', 'Makanan Ringan'].map((
                          category,
                        ) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedCategory = value;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: costController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Harga Pokok',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: priceController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Harga Jual',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: stockController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Stok',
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
                    final name = nameController.text.trim();
                    final cost = int.tryParse(costController.text);
                    final price = int.tryParse(priceController.text);
                    final stock = int.tryParse(stockController.text);

                    if (name.isEmpty ||
                        cost == null ||
                        price == null ||
                        stock == null ||
                        cost < 0 ||
                        price < 0 ||
                        stock < 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Periksa kembali data produk.'),
                        ),
                      );
                      return;
                    }

                    final newProduct = {
                      'name': name,
                      'category': selectedCategory,
                      'cost': cost,
                      'price': price,
                      'stock': stock,
                    };

                    setState(() {
                      if (isEdit) {
                        products[index] = newProduct;
                      } else {
                        products.add(newProduct);
                      }
                    });

                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isEdit
                              ? 'Produk berhasil diperbarui.'
                              : 'Produk berhasil ditambahkan.',
                        ),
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

  void deleteProduct(int index) {
    final productName = products[index]['name'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Produk'),
          content: Text('Yakin ingin menghapus $productName?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  products.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedProducts = filteredProducts;

    return Container(
      color: const Color(0xFFF7F1E8),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manajemen Produk',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Kelola data produk Coffee Swift.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 28),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Cari nama produk...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton.icon(
                onPressed: () => showProductDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Tambah Produk'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF75452E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(
                      const Color(0xFFF7F1E8),
                    ),
                    columns: const [
                      DataColumn(label: Text('No.')),
                      DataColumn(label: Text('Nama Produk')),
                      DataColumn(label: Text('Kategori')),
                      DataColumn(label: Text('Harga Pokok')),
                      DataColumn(label: Text('Harga Jual')),
                      DataColumn(label: Text('Stok')),
                      DataColumn(label: Text('Aksi')),
                    ],
                    rows: displayedProducts.map((product) {
                      final index = products.indexOf(product);

                      return DataRow(
                        cells: [
                          DataCell(Text('${index + 1}')),
                          DataCell(Text(product['name'])),
                          DataCell(Text(product['category'])),
                          DataCell(Text(formatRupiah(product['cost']))),
                          DataCell(Text(formatRupiah(product['price']))),
                          DataCell(
                            Text(
                              '${product['stock']}',
                              style: TextStyle(
                                color: product['stock'] <= 10
                                    ? Colors.red
                                    : Colors.black87,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  tooltip: 'Edit',
                                  icon: const Icon(
                                    Icons.edit_outlined,
                                    color: Color(0xFF75452E),
                                  ),
                                  onPressed: () {
                                    showProductDialog(index: index);
                                  },
                                ),
                                IconButton(
                                  tooltip: 'Hapus',
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => deleteProduct(index),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Menampilkan ${displayedProducts.length} dari ${products.length} produk',
            style: const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
