class CartService {
  static final List<Map<String, dynamic>> products = [
    {
      'id': 'P001',
      'name': 'Kopi Susu Gula Aren',
      'category': 'Coffee',
      'price': 18000,
      'stock': 48,
      'imageUrl': 'https://images.unsplash.com/photo-1777878176922-130222ceb11f?auto=format&fit=crop&w=700&q=85',
    },
    {
      'id': 'P002',
      'name': 'Americano',
      'category': 'Coffee',
      'price': 15000,
      'stock': 40,
      'imageUrl': 'https://images.unsplash.com/photo-1558557019-051d86ef616f?auto=format&fit=crop&w=700&q=85',
    },
    {
      'id': 'P003',
      'name': 'Cappuccino',
      'category': 'Coffee',
      'price': 20000,
      'stock': 35,
      'imageUrl': 'https://images.unsplash.com/photo-1646239280962-ff46bb1a6914?auto=format&fit=crop&w=700&q=85',
    },
    {
      'id': 'P004',
      'name': 'Matcha Latte',
      'category': 'Non Coffee',
      'price': 22000,
      'stock': 30,
      'imageUrl': 'https://images.unsplash.com/photo-1791980225878-7082caf3a23b?auto=format&fit=crop&w=700&q=85',
    },
    {
      'id': 'P005',
      'name': 'Chocolate Latte',
      'category': 'Non Coffee',
      'price': 21000,
      'stock': 25,
      'imageUrl': 'https://images.unsplash.com/photo-1550247611-e651810312fe?auto=format&fit=crop&w=700&q=85',
    },
    {
      'id': 'P006',
      'name': 'Caramel Latte',
      'category': 'Coffee',
      'price': 23000,
      'stock': 20,
      'imageUrl': 'https://images.unsplash.com/photo-1790877740709-00398163c8ca?auto=format&fit=crop&w=700&q=85',
    },
  ];

  static final Map<String, int> cart = {};

  static int get totalItems {
    return cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  static int get totalPrice {
    int total = 0;

    for (final entry in cart.entries) {
      final product = products.firstWhere((item) => item['id'] == entry.key);

      total += (product['price'] as int) * entry.value;
    }

    return total;
  }

  static void clearCart() {
    cart.clear();
  }
}
