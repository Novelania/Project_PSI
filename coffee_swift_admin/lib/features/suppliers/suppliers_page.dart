import 'package:flutter/material.dart';

class SuppliersPage extends StatefulWidget {
  const SuppliersPage({super.key});

  @override
  State<SuppliersPage> createState() => _SuppliersPageState();
}

class _SuppliersPageState extends State<SuppliersPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> suppliers = [
    {
      'id': 1,
      'name': 'PT Kopi Nusantara',
      'phone': '081234567890',
      'address': 'Jl. Kopi Nusantara No. 10',
    },
  ];

  List<Map<String, dynamic>> get filteredSuppliers {
    final keyword = searchController.text.toLowerCase();

    return suppliers.where((supplier) {
      return supplier['name'].toString().toLowerCase().contains(keyword) ||
          supplier['phone'].toString().toLowerCase().contains(keyword);
    }).toList();
  }

  void showSupplierDialog({int? index}) {
    final isEdit = index != null;
    final supplier = isEdit ? suppliers[index] : null;

    final nameController = TextEditingController(text: supplier?['name'] ?? '');
    final phoneController = TextEditingController(
      text: supplier?['phone'] ?? '',
    );
    final addressController = TextEditingController(
      text: supplier?['address'] ?? '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(isEdit ? 'Edit Pemasok' : 'Tambah Pemasok'),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Pemasok',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Nomor Telepon',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: addressController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Alamat',
                      alignLabelWithHint: true,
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
                final phone = phoneController.text.trim();
                final address = addressController.text.trim();

                if (name.isEmpty || phone.isEmpty || address.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Semua kolom wajib diisi.')),
                  );
                  return;
                }

                final duplicate = suppliers.any((item) {
                  final sameName =
                      item['name'].toString().toLowerCase() ==
                      name.toLowerCase();

                  return sameName && (!isEdit || item['id'] != supplier?['id']);
                });

                if (duplicate) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama pemasok sudah terdaftar.'),
                    ),
                  );
                  return;
                }

                setState(() {
                  if (isEdit) {
                    suppliers[index] = {
                      'id': supplier!['id'],
                      'name': name,
                      'phone': phone,
                      'address': address,
                    };
                  } else {
                    final newId = suppliers.isEmpty
                        ? 1
                        : suppliers
                                  .map((item) => item['id'] as int)
                                  .reduce((a, b) => a > b ? a : b) +
                              1;

                    suppliers.add({
                      'id': newId,
                      'name': name,
                      'phone': phone,
                      'address': address,
                    });
                  }
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isEdit
                          ? 'Pemasok berhasil diperbarui.'
                          : 'Pemasok berhasil ditambahkan.',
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
  }

  void deleteSupplier(int index) {
    final supplierName = suppliers[index]['name'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Pemasok'),
          content: Text('Yakin ingin menghapus pemasok "$supplierName"?'),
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
                  suppliers.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pemasok berhasil dihapus.')),
                );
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
    final displayedSuppliers = filteredSuppliers;

    return Container(
      color: const Color(0xFFF7F1E8),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manajemen Pemasok',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Kelola data pemasok Coffee Swift.',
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
                    hintText: 'Cari nama atau nomor telepon...',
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
                onPressed: () => showSupplierDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Tambah Pemasok'),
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
                      DataColumn(label: Text('Nama Pemasok')),
                      DataColumn(label: Text('Nomor Telepon')),
                      DataColumn(label: Text('Alamat')),
                      DataColumn(label: Text('Aksi')),
                    ],
                    rows: displayedSuppliers.map((supplier) {
                      final index = suppliers.indexOf(supplier);

                      return DataRow(
                        cells: [
                          DataCell(Text('${index + 1}')),
                          DataCell(Text(supplier['name'])),
                          DataCell(Text(supplier['phone'])),
                          DataCell(
                            SizedBox(
                              width: 220,
                              child: Text(
                                supplier['address'],
                                overflow: TextOverflow.ellipsis,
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
                                    showSupplierDialog(index: index);
                                  },
                                ),
                                IconButton(
                                  tooltip: 'Hapus',
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  onPressed: () => deleteSupplier(index),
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
            'Menampilkan ${displayedSuppliers.length} dari ${suppliers.length} pemasok',
            style: const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
