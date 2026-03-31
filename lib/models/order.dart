import 'cart_item.dart';

enum OrderStatus { pending, confirmed, processing, outForDelivery, delivered, cancelled }

class DeliveryLocation {
  final double latitude;
  final double longitude;
  final String address;

  const DeliveryLocation({
    required this.latitude,
    required this.longitude,
    required this.address,
  });
}

class Order {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final double deliveryFee;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime estimatedDelivery;
  final DeliveryLocation? deliveryLocation;
  final String customerName;
  final String customerPhone;
  final bool isDelivery;

  Order({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.deliveryFee,
    required this.status,
    required this.createdAt,
    required this.estimatedDelivery,
    this.deliveryLocation,
    required this.customerName,
    required this.customerPhone,
    required this.isDelivery,
  });

  String get statusLabel {
    switch (status) {
      case OrderStatus.pending: return 'Pending';
      case OrderStatus.confirmed: return 'Confirmed';
      case OrderStatus.processing: return 'Processing';
      case OrderStatus.outForDelivery: return 'Out for Delivery';
      case OrderStatus.delivered: return 'Delivered';
      case OrderStatus.cancelled: return 'Cancelled';
    }
  }

  int get totalItems => items.fold(0, (sum, i) => sum + i.quantity);
}
