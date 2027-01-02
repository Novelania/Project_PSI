import 'package:flutter/material.dart';
import 'package:coffee_swift_admin/features/auth/login_page.dart';

class Sidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const Sidebar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final List<Map<String, dynamic>> menuItems = const [
    {'title': 'Dashboard', 'icon': Icons.dashboard_outlined},
    {'title': 'Produk', 'icon': Icons.inventory_2_outlined},
    {'title': 'Kategori', 'icon': Icons.category_outlined},
    {'title': 'Pemasok', 'icon': Icons.local_shipping_outlined},
    {'title': 'Stok', 'icon': Icons.warehouse_outlined},
    {'title': 'Transaksi', 'icon': Icons.receipt_long_outlined},
    {'title': 'Laporan', 'icon': Icons.bar_chart_outlined},
    {'title': 'Pengguna', 'icon': Icons.people_outline},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: const Color(0xFF302019),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.coffee, color: Color(0xFFD8BFA3), size: 38),
                    SizedBox(height: 12),
                    Text(
                      'COFFEE SWIFT',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Admin Panel',
                      style: TextStyle(color: Color(0xFFD8BFA3)),
                    ),
                  ],
                ),
              ),
              const Divider(color: Colors.white24),
              const SizedBox(height: 12),

              ...List.generate(menuItems.length, (index) {
                final selected = selectedIndex == index;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  child: ListTile(
                    selected: selected,
                    selectedTileColor: const Color(0xFF75452E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    leading: Icon(
                      menuItems[index]['icon'],
                      color: selected ? Colors.white : const Color(0xFFD8BFA3),
                    ),
                    title: Text(
                      menuItems[index]['title'],
                      style: TextStyle(
                        color: selected ? Colors.white : Colors.white70,
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    onTap: () => onItemSelected(index),
                  ),
                );
              }),

              const Divider(color: Colors.white24),

              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white70),
                title: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.white70),
                ),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (dialogContext) {
                      return AlertDialog(
                        title: const Text('Konfirmasi Logout'),
                        content: const Text(
                          'Apakah kamu yakin ingin keluar dari akun?',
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
                              Navigator.pop(dialogContext);

                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const LoginPage(),
                                ),
                                (route) => false,
                              );
                            },
                            child: const Text('Logout'),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
