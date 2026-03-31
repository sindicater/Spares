import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import '../models/order.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../theme/app_theme.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: 'John Mwangi');
  final _phoneController = TextEditingController(text: '+254 700 000 000');
  final _addressController = TextEditingController();

  bool _isDelivery = true;
  bool _isMapExpanded = false;
  LatLng _selectedLocation = const LatLng(-1.2921, 36.8219); // Nairobi
  final _mapController = MapController();
  String _selectedPayment = 'mpesa';
  String _selectedDeliveryDay = 'tomorrow';
  bool _isPlacingOrder = false;

  final List<Map<String, String>> _deliveryDays = [
    {'id': 'today', 'label': 'Today', 'time': '4-6 hours', 'fee': '350'},
    {'id': 'tomorrow', 'label': 'Tomorrow', 'time': 'Before 5PM', 'fee': '200'},
    {'id': 'day2', 'label': 'In 2 Days', 'time': 'Before 5PM', 'fee': '150'},
    {'id': 'day3', 'label': 'In 3 Days', 'time': 'Before 5PM', 'fee': 'Free'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Checkout', style: TextStyle(fontWeight: FontWeight.w700)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Order summary
            _buildSection('Order Summary', _buildOrderSummary(cart)),
            const SizedBox(height: 16),

            // Fulfillment toggle
            _buildSection('How would you like to receive it?', _buildFulfillmentToggle()),
            const SizedBox(height: 16),

            // Customer info
            _buildSection('Contact Information', _buildContactForm()),
            const SizedBox(height: 16),

            // Delivery options (if delivery)
            if (_isDelivery) ...[
              _buildSection('Delivery Day', _buildDeliveryDays()),
              const SizedBox(height: 16),
              _buildSection('Delivery Location', _buildLocationPicker()),
              const SizedBox(height: 16),
            ],

            // Payment method
            _buildSection('Payment Method', _buildPaymentMethods()),
            const SizedBox(height: 24),

            // Place order button
            _buildPlaceOrderButton(context, cart),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: Text(title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textDark)),
          ),
          const Divider(color: AppColors.divider, height: 16),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(CartProvider cart) {
    return Column(
      children: [
        ...cart.items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              Expanded(
                child: Text('${item.product.name} x${item.quantity}',
                    style: const TextStyle(fontSize: 13, color: AppColors.textMedium),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
              ),
              Text('KSh ${item.subtotal.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            ],
          ),
        )),
        const Divider(color: AppColors.divider),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Total', style: TextStyle(fontWeight: FontWeight.w700)),
            Text('KSh ${cart.total.toStringAsFixed(0)}',
                style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary, fontSize: 16)),
          ],
        ),
      ],
    );
  }

  Widget _buildFulfillmentToggle() {
    return Row(
      children: [
        Expanded(child: _ToggleOption(
          icon: Icons.local_shipping_outlined,
          label: 'Delivery',
          selected: _isDelivery,
          onTap: () => setState(() => _isDelivery = true),
        )),
        const SizedBox(width: 10),
        Expanded(child: _ToggleOption(
          icon: Icons.store_outlined,
          label: 'Pickup',
          selected: !_isDelivery,
          onTap: () => setState(() => _isDelivery = false),
        )),
      ],
    );
  }

  Widget _buildContactForm() {
    return Column(
      children: [
        TextFormField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: 'Full Name',
            prefixIcon: Icon(Icons.person_outline),
          ),
          validator: (v) => v?.isEmpty == true ? 'Name is required' : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Phone Number',
            prefixIcon: Icon(Icons.phone_outlined),
          ),
          validator: (v) => v?.isEmpty == true ? 'Phone is required' : null,
        ),
        if (_isDelivery) ...[
          const SizedBox(height: 12),
          TextFormField(
            controller: _addressController,
            decoration: const InputDecoration(
              labelText: 'Address / Landmark',
              prefixIcon: Icon(Icons.home_outlined),
              hintText: 'e.g. Next to Total Petrol Station, Westlands',
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDeliveryDays() {
    return Column(
      children: _deliveryDays.map((day) {
        final isSelected = _selectedDeliveryDay == day['id'];
        return GestureDetector(
          onTap: () => setState(() => _selectedDeliveryDay = day['id']!),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withOpacity(0.06) : AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.divider,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.textLight,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, size: 12, color: Colors.white)
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(day['label']!,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? AppColors.primary : AppColors.textDark,
                          )),
                      Text(day['time']!,
                          style: const TextStyle(fontSize: 12, color: AppColors.textMedium)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: day['fee'] == 'Free'
                        ? AppColors.success.withOpacity(0.1)
                        : AppColors.background,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Text(
                    day['fee'] == 'Free' ? 'FREE' : 'KSh ${day['fee']}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: day['fee'] == 'Free' ? AppColors.success : AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLocationPicker() {
    return Column(
      children: [
        // Map
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: SizedBox(
            height: _isMapExpanded ? 300 : 200,
            child: Stack(
              children: [
                FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: _selectedLocation,
                    initialZoom: 13,
                    onTap: (_, point) => setState(() => _selectedLocation = point),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.autospark.app',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: _selectedLocation,
                          width: 50,
                          height: 50,
                          child: const Column(
                            children: [
                              Icon(Icons.location_pin, color: AppColors.primary, size: 36),
                              SizedBox(height: 14),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                // Instructions overlay
                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.touch_app, size: 16, color: AppColors.primary),
                        SizedBox(width: 6),
                        Text('Tap to pin your delivery location',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ),
                // Expand button
                Positioned(
                  bottom: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () => setState(() => _isMapExpanded = !_isMapExpanded),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6)],
                      ),
                      child: Icon(
                        _isMapExpanded ? Icons.fullscreen_exit : Icons.fullscreen,
                        size: 20,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            children: [
              const Icon(Icons.location_pin, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Lat: ${_selectedLocation.latitude.toStringAsFixed(4)}, '
                  'Lng: ${_selectedLocation.longitude.toStringAsFixed(4)}',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMedium),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethods() {
    final methods = [
      {'id': 'mpesa', 'label': 'M-Pesa', 'icon': '📱', 'desc': 'Pay via Safaricom M-Pesa'},
      {'id': 'card', 'label': 'Credit/Debit Card', 'icon': '💳', 'desc': 'Visa, Mastercard'},
      {'id': 'cash', 'label': 'Cash on Delivery', 'icon': '💵', 'desc': 'Pay when delivered'},
    ];

    return Column(
      children: methods.map((method) {
        final isSelected = _selectedPayment == method['id'];
        return GestureDetector(
          onTap: () => setState(() => _selectedPayment = method['id']!),
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withOpacity(0.06) : AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.primary : AppColors.divider,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Text(method['icon']!, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(method['label']!,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? AppColors.primary : AppColors.textDark,
                          )),
                      Text(method['desc']!,
                          style: const TextStyle(fontSize: 11, color: AppColors.textMedium)),
                    ],
                  ),
                ),
                Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? AppColors.primary : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.textLight,
                      width: 2,
                    ),
                  ),
                  child: isSelected ? const Icon(Icons.check, size: 12, color: Colors.white) : null,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildPlaceOrderButton(BuildContext context, CartProvider cart) {
    return ElevatedButton(
      onPressed: _isPlacingOrder ? null : () => _placeOrder(context, cart),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: _isPlacingOrder
          ? const SizedBox(
              width: 22, height: 22,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle_outline, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Place Order • KSh ${cart.total.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
    );
  }

  Future<void> _placeOrder(BuildContext context, CartProvider cart) async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isPlacingOrder = true);

    await Future.delayed(const Duration(seconds: 2));

    final orderProvider = context.read<OrderProvider>();
    orderProvider.placeOrder(
      items: cart.items,
      total: cart.total,
      deliveryFee: cart.deliveryFee,
      customerName: _nameController.text,
      customerPhone: _phoneController.text,
      isDelivery: _isDelivery,
      location: _isDelivery
          ? DeliveryLocation(
              latitude: _selectedLocation.latitude,
              longitude: _selectedLocation.longitude,
              address: _addressController.text.isEmpty
                  ? 'Pinned Location'
                  : _addressController.text,
            )
          : null,
    );

    cart.clear();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => OrderSuccessScreen(orderId: orderProvider.orders.first.id),
      ),
      (route) => route.isFirst,
    );
  }
}

class _ToggleOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ToggleOption({
    required this.icon, required this.label,
    required this.selected, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.08) : AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.divider,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: selected ? AppColors.primary : AppColors.textMedium, size: 28),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.primary : AppColors.textMedium,
                )),
          ],
        ),
      ),
    );
  }
}
