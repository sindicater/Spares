import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../models/order.dart';
import '../providers/order_provider.dart';
import '../theme/app_theme.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('My Orders', style: TextStyle(fontWeight: FontWeight.w700)),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orders, _) {
          if (orders.orders.isEmpty) return _buildEmpty();
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) => _OrderCard(order: orders.orders[i]),
          );
        },
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.receipt_long_outlined, size: 44, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          const Text('No orders yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textDark)),
          const SizedBox(height: 6),
          const Text('Your order history will appear here',
              style: TextStyle(color: AppColors.textMedium)),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => _OrderDetailScreen(order: order)),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Order #${order.id}',
                          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                      const SizedBox(height: 2),
                      Text(
                        '${order.createdAt.day}/${order.createdAt.month}/${order.createdAt.year} '
                        '· ${order.totalItems} item${order.totalItems > 1 ? 's' : ''}',
                        style: const TextStyle(fontSize: 12, color: AppColors.textMedium),
                      ),
                    ],
                  ),
                ),
                _StatusBadge(status: order.status),
              ],
            ),
            const Divider(color: AppColors.divider, height: 20),
            // Items preview
            Text(
              order.items.map((i) => '${i.product.name} x${i.quantity}').join(', '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: AppColors.textMedium),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  order.isDelivery ? Icons.local_shipping_outlined : Icons.store_outlined,
                  size: 14,
                  color: AppColors.textLight,
                ),
                const SizedBox(width: 4),
                Text(
                  order.isDelivery ? 'Delivery' : 'Pickup',
                  style: const TextStyle(fontSize: 12, color: AppColors.textLight),
                ),
                const Spacer(),
                Text(
                  'KSh ${order.totalAmount.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textDark),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final OrderStatus status;
  const _StatusBadge({required this.status});

  Color get _color {
    switch (status) {
      case OrderStatus.pending: return AppColors.warning;
      case OrderStatus.confirmed: return AppColors.primary;
      case OrderStatus.processing: return AppColors.accent;
      case OrderStatus.outForDelivery: return Colors.blue;
      case OrderStatus.delivered: return AppColors.success;
      case OrderStatus.cancelled: return Colors.red;
    }
  }

  String get _label {
    switch (status) {
      case OrderStatus.pending: return 'Pending';
      case OrderStatus.confirmed: return 'Confirmed';
      case OrderStatus.processing: return 'Processing';
      case OrderStatus.outForDelivery: return 'On the Way';
      case OrderStatus.delivered: return 'Delivered';
      case OrderStatus.cancelled: return 'Cancelled';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: _color),
      ),
    );
  }
}

class _OrderDetailScreen extends StatelessWidget {
  final Order order;
  const _OrderDetailScreen({required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: Text('Order #${order.id}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Status timeline
          _buildStatusTimeline(),
          const SizedBox(height: 16),
          // Items
          _buildCard('Items Ordered', _buildItems()),
          const SizedBox(height: 12),
          // Delivery info
          if (order.isDelivery) ...[
            _buildCard('Delivery Details', _buildDeliveryInfo()),
            const SizedBox(height: 12),
            if (order.deliveryLocation != null)
              _buildCard('Delivery Location', _buildMap()),
            const SizedBox(height: 12),
          ],
          // Payment summary
          _buildCard('Payment Summary', _buildPaymentSummary()),
        ],
      ),
    );
  }

  Widget _buildStatusTimeline() {
    final statuses = [
      OrderStatus.confirmed,
      OrderStatus.processing,
      OrderStatus.outForDelivery,
      OrderStatus.delivered,
    ];
    final currentIdx = statuses.indexOf(order.status);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Status', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          ...statuses.asMap().entries.map((e) {
            final isDone = e.key <= currentIdx;
            final isCurrent = e.key == currentIdx;
            final isLast = e.key == statuses.length - 1;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone ? AppColors.primary : AppColors.divider,
                      ),
                      child: Icon(
                        isDone ? Icons.check : Icons.circle,
                        size: isDone ? 16 : 8,
                        color: isDone ? Colors.white : AppColors.textLight,
                      ),
                    ),
                    if (!isLast)
                      Container(width: 2, height: 30, color: isDone ? AppColors.primary : AppColors.divider),
                  ],
                ),
                const SizedBox(width: 12),
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _statusLabel(e.value),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                          color: isDone ? AppColors.textDark : AppColors.textLight,
                        ),
                      ),
                      if (isCurrent)
                        const Text('Current status',
                            style: TextStyle(fontSize: 11, color: AppColors.primary)),
                    ],
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  String _statusLabel(OrderStatus s) {
    switch (s) {
      case OrderStatus.confirmed: return 'Order Confirmed';
      case OrderStatus.processing: return 'Processing';
      case OrderStatus.outForDelivery: return 'Out for Delivery';
      case OrderStatus.delivered: return 'Delivered';
      default: return '';
    }
  }

  Widget _buildCard(String title, Widget content) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          content,
        ],
      ),
    );
  }

  Widget _buildItems() {
    return Column(
      children: order.items.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.car_repair, color: AppColors.divider, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.name,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text('x${item.quantity}',
                      style: const TextStyle(fontSize: 12, color: AppColors.textMedium)),
                ],
              ),
            ),
            Text('KSh ${item.subtotal.toStringAsFixed(0)}',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildDeliveryInfo() {
    return Column(
      children: [
        _InfoRow('Customer', order.customerName),
        _InfoRow('Phone', order.customerPhone),
        _InfoRow('Type', order.isDelivery ? 'Delivery' : 'Pickup'),
        _InfoRow('Est. Delivery',
            '${order.estimatedDelivery.day}/${order.estimatedDelivery.month}/${order.estimatedDelivery.year}'),
        if (order.deliveryLocation != null)
          _InfoRow('Address', order.deliveryLocation!.address),
      ],
    );
  }

  Widget _buildMap() {
    final loc = order.deliveryLocation!;
    final point = LatLng(loc.latitude, loc.longitude);
    return SizedBox(
      height: 180,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: FlutterMap(
          options: MapOptions(initialCenter: point, initialZoom: 14),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.autospark.app',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: point,
                  width: 40,
                  height: 40,
                  child: const Icon(Icons.location_pin, color: AppColors.primary, size: 36),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSummary() {
    return Column(
      children: [
        _InfoRow('Subtotal', 'KSh ${(order.totalAmount - order.deliveryFee).toStringAsFixed(0)}'),
        _InfoRow('Delivery Fee', order.deliveryFee == 0 ? 'Free' : 'KSh ${order.deliveryFee.toStringAsFixed(0)}'),
        const Divider(color: AppColors.divider, height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Total', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
            Text('KSh ${order.totalAmount.toStringAsFixed(0)}',
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: AppColors.primary)),
          ],
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textMedium)),
          ),
          Expanded(
            flex: 3,
            child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
          ),
        ],
      ),
    );
  }
}
