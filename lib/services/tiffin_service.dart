import 'package:flutter/foundation.dart';
import '../domain/pricing_policy.dart';

class OrderRecord {
  final String id;
  final String userId;
  final String date;
  final Shift shift;
  final String status;
  final int quantity;
  final int priceSnapshot;

  OrderRecord({
    required this.id,
    required this.userId,
    required this.date,
    required this.shift,
    required this.status,
    required this.quantity,
    required this.priceSnapshot,
  });
}

class TiffinService extends ChangeNotifier {
  static final TiffinService _instance = TiffinService._internal();
  factory TiffinService() => _instance;
  TiffinService._internal();

  final List<OrderRecord> _orders = [];
  int _customerBalance = 0; // Balance in Rupees

  List<OrderRecord> get orders => List.unmodifiable(_orders);
  int get customerBalance => _customerBalance;

  void toggleShiftOrder(String userId, String date, Shift shift, int quantity, int price) {
    final index = _orders.indexWhere((o) => o.userId == userId && o.date == date && o.shift == shift);
    if (index >= 0) {
      final current = _orders[index];
      final newStatus = current.status == 'on' ? 'off' : 'on';
      _orders[index] = OrderRecord(
        id: current.id,
        userId: userId,
        date: date,
        shift: shift,
        status: newStatus,
        quantity: quantity,
        priceSnapshot: price,
      );
    } else {
      _orders.add(OrderRecord(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: userId,
        date: date,
        shift: shift,
        status: 'on',
        quantity: quantity,
        priceSnapshot: price,
      ));
    }
    _recalculateBalance();
    notifyListeners();
  }

  void _recalculateBalance() {
    int totalSpent = 0;
    for (var o in _orders) {
      if (o.status == 'on') {
        totalSpent += o.priceSnapshot * o.quantity;
      }
    }
    // Assuming balance starts at 0 or an advance payment
    _customerBalance = 500 - totalSpent; // Sample calculation
  }
}
