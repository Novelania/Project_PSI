import 'package:flutter/material.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, String>> users = [
    {'nama': 'Eko', 'username': 'eko123', 'peran': 'Admin'},
    {'nama': 'Sugeng', 'username': 'sugeng123', 'peran': 'Kasir'},
    {'nama': 'Bambang', 'username': 'bambang123', 'peran': 'Kasir'},
    {'nama': 'Elsa', 'username': 'elsa123', 'peran': 'Barista'},
    {'nama': 'Restu', 'username': 'restu123', 'peran': 'Barista'},
  ];

  List<Map<String, String>> get filteredUsers {
    final keyword = searchController.text.toLowerCase();

    return users.where((user) {
      return user['nama']!.toLowerCase().contains(keyword) ||
          user['username']!.toLowerCase().contains(keyword) ||
          user['peran']!.toLowerCase().contains(keyword);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void showUserForm({int? index}) {
    final isEdit = index != null;
    final user = isEdit ? users[index] : null;

    final namaController = TextEditingController(text: user?['nama'] ?? '');
    final usernameController = TextEditingController(
      text: user?['username'] ?? '',
    );
    final passwordController = TextEditingController();

    String selectedRole = user?['peran'] ?? 'Kasir';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(isEdit ? 'Edit Pengguna' : 'Tambah Pengguna'),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: namaController,
                        decoration: const InputDecoration(
                          labelText: 'Nama Lengkap',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                      ),
                      const SizedBox(height: 14),
                      TextField(
                        controller: usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.account_circle_outlined),
                        ),
                      ),
                      const SizedBox(height: 14),
                      if (!isEdit) ...[
                        TextField(
                          controller: passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Password',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.lock_outline),
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                      DropdownButtonFormField<String>(
                        initialValue: selectedRole,
                        decoration: const InputDecoration(
                          labelText: 'Peran Pengguna',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.badge_outlined),
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'Admin',
                            child: Text('Admin'),
                          ),
                          DropdownMenuItem(
                            value: 'Kasir',
                            child: Text('Kasir'),
                          ),
                          DropdownMenuItem(
                            value: 'Barista',
                            child: Text('Barista'),
                          ),
                        ],
                        onChanged: (value) {
                          if (value != null) {
                            setDialogState(() {
                              selectedRole = value;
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
                    final nama = namaController.text.trim();
                    final username = usernameController.text.trim();

                    if (nama.isEmpty || username.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Nama dan username wajib diisi.'),
                        ),
                      );
                      return;
                    }

                    if (!isEdit && passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Password wajib diisi.')),
                      );
                      return;
                    }

                    final duplicate = users.any((item) {
                      return item['username']!.toLowerCase() ==
                              username.toLowerCase() &&
                          (index == null || users.indexOf(item) != index);
                    });

                    if (duplicate) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Username sudah digunakan.'),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      final newUser = {
                        'nama': nama,
                        'username': username,
                        'peran': selectedRole,
                      };

                      if (isEdit) {
                        users[index] = newUser;
                      } else {
                        users.add(newUser);
                      }
                    });

                    Navigator.pop(dialogContext);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isEdit
                              ? 'Pengguna berhasil diperbarui.'
                              : 'Pengguna berhasil ditambahkan.',
                        ),
                      ),
                    );
                  },
                  child: Text(isEdit ? 'Simpan' : 'Tambah'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void deleteUser(int index) {
    final user = users[index];

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Pengguna'),
          content: Text('Yakin ingin menghapus pengguna ${user['nama']}?'),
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
                  users.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pengguna berhasil dihapus.')),
                );
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  Color roleColor(String role) {
    switch (role) {
      case 'Admin':
        return Colors.purple;
      case 'Kasir':
        return Colors.blue;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayedUsers = filteredUsers;

    return Container(
      color: const Color(0xFFF7F1E8),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Manajemen Pengguna',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302019),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Kelola akun Admin, Kasir, dan Barista Coffee Swift.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Cari nama atau username...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              ElevatedButton.icon(
                onPressed: () => showUserForm(),
                icon: const Icon(Icons.add),
                label: const Text('Tambah Pengguna'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF75452E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: displayedUsers.isEmpty
                  ? const Center(child: Text('Pengguna tidak ditemukan.'))
                  : SingleChildScrollView(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columnSpacing: 55,
                          headingRowColor: WidgetStateProperty.all(
                            const Color(0xFFF7F1E8),
                          ),
                          columns: const [
                            DataColumn(label: Text('No.')),
                            DataColumn(label: Text('Nama Lengkap')),
                            DataColumn(label: Text('Username')),
                            DataColumn(label: Text('Peran')),
                            DataColumn(label: Text('Aksi')),
                          ],
                          rows: displayedUsers.map((user) {
                            final index = users.indexOf(user);
                            final role = user['peran']!;

                            return DataRow(
                              cells: [
                                DataCell(Text('${index + 1}')),
                                DataCell(Text(user['nama']!)),
                                DataCell(Text(user['username']!)),
                                DataCell(
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: roleColor(role)
                                          .withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      role,
                                      style: TextStyle(
                                        color: roleColor(role),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                DataCell(
                                  Row(
                                    children: [
                                      IconButton(
                                        tooltip: 'Edit',
                                        onPressed: () =>
                                            showUserForm(index: index),
                                        icon: const Icon(
                                          Icons.edit,
                                          color: Color(0xFF75452E),
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Hapus',
                                        onPressed: () => deleteUser(index),
                                        icon: const Icon(
                                          Icons.delete_outline,
                                          color: Colors.red,
                                        ),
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
            'Menampilkan ${displayedUsers.length} dari ${users.length} pengguna',
            style: const TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
