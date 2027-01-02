class TransactionService {
  static final List<Map<String, dynamic>> _transactions = [];

  static List<Map<String, dynamic>> get transactions {
    return List.unmodifiable(_transactions);
  }

  static Map<String, dynamic> addTransaction({
    required int total,
    required String paymentMethod,
    required String tableNumber,
    required List<Map<String, dynamic>> items,
  }) {
    final transaction = {
      'invoice': 'INV-${(_transactions.length + 1).toString().padLeft(3, '0')}',
      'date': DateTime.now(),
      'total': total,
      'paymentMethod': paymentMethod,
      'tableNumber': tableNumber,
      'status': 'Selesai',
      'items': items,
    };

    _transactions.insert(0, transaction);

    return transaction;
  }
}
