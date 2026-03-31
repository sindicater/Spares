import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders.reversed.toList());

  void placeOrder({
    required List<CartItem> items,
    required double total,
    required double deliveryFee,
    required String customerName,
    required String customerPhone,
    required bool isDelivery,
    DeliveryLocation? location,
  }) {
    final order = Order(
      id: 'AS${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      items: List.from(items),
      totalAmount: total,
      deliveryFee: deliveryFee,
      status: OrderStatus.confirmed,
      createdAt: DateTime.now(),
      estimatedDelivery: DateTime.now().add(const Duration(days: 2)),
      deliveryLocation: location,
      customerName: customerName,
      customerPhone: customerPhone,
      isDelivery: isDelivery,
    );
    _orders.add(order);
    notifyListeners();
  }
}
