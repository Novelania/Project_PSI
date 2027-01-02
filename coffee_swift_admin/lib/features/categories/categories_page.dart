import 'package:flutter/material.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> categories = [
    {'id': 1, 'name': 'Kopi'},
    {'id': 2, 'name': 'Non-Kopi'},
    {'id': 3, 'name': 'Makanan Ringan'},
  ];

  List<Map<String, dynamic>> get filteredCategories {
    final keyword = searchController.text.toLowerCase();

    return categories.where((category) {
      return category['name'].toString().toLowerCase().contains(keyword);
    }).toList();
  }

  void showCategoryDialog({int? index}) {
    final isEdit = index != null;

    final nameController = TextEditingController(
      text: isEdit ? categories[index]['name'] : '',
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(isEdit ? 'Edit Kategori' : 'Tambah Kategori'),
          content: SizedBox(
            width: 400,
            child: TextField(
              controller: nameController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Nama Kategori',
                hintText: 'Masukkan nama kategori',
                border: OutlineInputBorder(),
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

                if (name.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Nama kategori tidak boleh kosong.'),
                    ),
                  );
                  return;
                }

                final duplicate = categories.any((category) {
                  final sameName =
                      category['name'].toString().toLowerCase() ==
                      name.toLowerCase();

                  return sameName &&
                      (!isEdit || categories[index]['id'] != category['id']);
                });

                if (duplicate) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kategori sudah tersedia.')),
                  );
                  return;
                }

                setState(() {
                  if (isEdit) {
                    categories[index]['name'] = name;
                  } else {
                    final newId = categories.isEmpty
                        ? 1
                        : categories
                                  .map((category) => category['id'] as int)
                                  .reduce((a, b) => a > b ? a : b) +
                              1;

                    categories.add({'id': newId, 'name': name});
                  }
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      isEdit
                          ? 'Kategori berhasil diperbarui.'
                          : 'Kategori berhasil ditambahkan.',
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

  void deleteCategory(int index) {
    final categoryName = categories[index]['name'];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Kategori'),
          content: Text('Yakin ingin menghapus kategori "$categoryName"?'),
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
                  categories.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Kategori berhasil dihapus.')),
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
    final displayedCategories = filteredCategories;

    return Container(
      color: const Color(0xFFF7F1E8),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manajemen Kategori',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Kelola kategori produk Coffee Swift.',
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
                    hintText: 'Cari kategori...',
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
                onPressed: () => showCategoryDialog(),
                icon: const Icon(Icons.add),
                label: const Text('Tambah Kategori'),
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
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(
                    const Color(0xFFF7F1E8),
                  ),
                  columns: const [
                    DataColumn(label: Text('No.')),
                    DataColumn(label: Text('Nama Kategori')),
                    DataColumn(label: Text('Aksi')),
                  ],
                  rows: displayedCategories.map((category) {
                    final index = categories.indexOf(category);

                    return DataRow(
                      cells: [
                        DataCell(Text('${index + 1}')),
                        DataCell(Text(category['name'])),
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
                                  showCategoryDialog(index: index);
                                },
                              ),
                              IconButton(
                                tooltip: 'Hapus',
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () => deleteCategory(index),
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

          const SizedBox(height: 12),
          Text(
            'Menampilkan ${displayedCategories.length} dari ${categories.length} kategori',
            style: const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
