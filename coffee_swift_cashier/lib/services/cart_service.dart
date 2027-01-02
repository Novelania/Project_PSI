class CartService {
  static final List<Map<String, dynamic>> products = [
    {
      'id': 'P001',
      'name': 'Kopi Susu Gula Aren',
      'category': 'Coffee',
      'price': 18000,
      'stock': 48,
    },
    {
      'id': 'P002',
      'name': 'Americano',
      'category': 'Coffee',
      'price': 15000,
      'stock': 40,
    },
    {
      'id': 'P003',
      'name': 'Cappuccino',
      'category': 'Coffee',
      'price': 20000,
      'stock': 35,
    },
    {
      'id': 'P004',
      'name': 'Matcha Latte',
      'category': 'Non Coffee',
      'price': 22000,
      'stock': 30,
    },
    {
      'id': 'P005',
      'name': 'Chocolate Latte',
      'category': 'Non Coffee',
      'price': 21000,
      'stock': 25,
    },
    {
      'id': 'P006',
      'name': 'Caramel Latte',
      'category': 'Coffee',
      'price': 23000,
      'stock': 20,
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
