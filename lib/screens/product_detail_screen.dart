import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../theme/app_theme.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Product get p => widget.product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(child: _buildImage()),
          SliverToBoxAdapter(child: _buildInfo()),
          SliverToBoxAdapter(child: _buildTabs()),
          SliverToBoxAdapter(child: _buildTabContent()),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.surface,
      floating: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.share_outlined),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.favorite_border_rounded),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildImage() {
    return Container(
      height: 260,
      color: AppColors.surface,
      child: Stack(
        children: [
          Center(
            child: Icon(
              _getCategoryIcon(),
              size: 120,
              color: AppColors.primary.withOpacity(0.15),
            ),
          ),
          Center(
            child: Icon(
              _getCategoryIcon(),
              size: 110,
              color: AppColors.primary.withOpacity(0.6),
            ),
          ),
          if (p.isOnSale)
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${p.discountPercent.toInt()}% OFF',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfo() {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(p.brand,
                    style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w700)),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: p.inStock ? AppColors.success.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  p.inStock ? '✓ In Stock (${p.stockCount})' : 'Out of Stock',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: p.inStock ? AppColors.success : Colors.red,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(p.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textDark, height: 1.3)),
          const SizedBox(height: 10),
          Row(
            children: [
              RatingBarIndicator(
                rating: p.rating,
                itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: AppColors.warning),
                itemCount: 5,
                itemSize: 18,
              ),
              const SizedBox(width: 6),
              Text(
                '${p.rating} (${p.reviewCount} reviews)',
                style: const TextStyle(fontSize: 12, color: AppColors.textMedium),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'KSh ${p.price.toStringAsFixed(0)}',
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: AppColors.textDark),
              ),
              if (p.isOnSale) ...[
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    'KSh ${p.originalPrice!.toStringAsFixed(0)}',
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppColors.textLight,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          // Tags
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: p.tags.map((tag) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.divider),
              ),
              child: Text(tag, style: const TextStyle(fontSize: 11, color: AppColors.textMedium, fontWeight: FontWeight.w500)),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      color: AppColors.surface,
      margin: const EdgeInsets.only(top: 8),
      child: TabBar(
        controller: _tabController,
        indicatorColor: AppColors.primary,
        labelColor: AppColors.primary,
        unselectedLabelColor: AppColors.textMedium,
        labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        tabs: const [
          Tab(text: 'Description'),
          Tab(text: 'Specs'),
          Tab(text: 'Reviews'),
        ],
      ),
    );
  }

  Widget _buildTabContent() {
    return AnimatedBuilder(
      animation: _tabController,
      builder: (_, __) => Container(
        color: AppColors.surface,
        padding: const EdgeInsets.all(20),
        child: [
          _buildDescription(),
          _buildSpecs(),
          _buildReviews(),
        ][_tabController.index],
      ),
    );
  }

  Widget _buildDescription() {
    return Text(
      p.description,
      style: const TextStyle(
        fontSize: 14,
        color: AppColors.textMedium,
        height: 1.6,
      ),
    );
  }

  Widget _buildSpecs() {
    return Column(
      children: p.specs.entries.map((e) => Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.divider)),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(e.key,
                  style: const TextStyle(fontSize: 13, color: AppColors.textMedium)),
            ),
            Expanded(
              flex: 3,
              child: Text(e.value,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildReviews() {
    return Column(
      children: [
        Row(
          children: [
            Text(
              p.rating.toString(),
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: AppColors.textDark),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RatingBarIndicator(
                  rating: p.rating,
                  itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: AppColors.warning),
                  itemCount: 5,
                  itemSize: 22,
                ),
                const SizedBox(height: 4),
                Text('${p.reviewCount} reviews', style: const TextStyle(color: AppColors.textMedium)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        ...List.generate(3, (i) => _buildReviewItem(i)),
      ],
    );
  }

  Widget _buildReviewItem(int index) {
    final names = ['John M.', 'Sarah K.', 'David O.'];
    final texts = [
      'Excellent product! Works perfectly with my vehicle. Easy installation and the quality is top notch.',
      'Good value for money. Arrived quickly and well packaged. Will buy again.',
      'Exactly as described. My mechanic confirmed it\'s genuine. Very satisfied.',
    ];
    final ratings = [5.0, 4.0, 4.5];
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary.withOpacity(0.15),
                radius: 18,
                child: Text(names[index][0],
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(names[index], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                    RatingBarIndicator(
                      rating: ratings[index],
                      itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: AppColors.warning),
                      itemCount: 5,
                      itemSize: 14,
                    ),
                  ],
                ),
              ),
              const Text('2 days ago', style: TextStyle(fontSize: 11, color: AppColors.textLight)),
            ],
          ),
          const SizedBox(height: 8),
          Text(texts[index], style: const TextStyle(fontSize: 13, color: AppColors.textMedium, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 12, offset: const Offset(0, -4)),
            ],
          ),
          child: Row(
            children: [
              // Qty selector
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.divider),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: _quantity > 1 ? () => setState(() => _quantity--) : null,
                      icon: const Icon(Icons.remove, size: 18),
                      padding: const EdgeInsets.all(8),
                    ),
                    Text(
                      _quantity.toString(),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    IconButton(
                      onPressed: () => setState(() => _quantity++),
                      icon: const Icon(Icons.add, size: 18),
                      padding: const EdgeInsets.all(8),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: p.inStock
                      ? () {
                          for (var i = 0; i < _quantity; i++) {
                            cart.add(p);
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${p.name} added to cart'),
                              backgroundColor: AppColors.success,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                          );
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.shopping_bag_outlined, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        cart.contains(p.id) ? 'Update Cart' : 'Add to Cart',
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  IconData _getCategoryIcon() {
    switch (p.category) {
      case 'batteries': return Icons.battery_charging_full;
      case 'brakes': return Icons.radio_button_checked;
      case 'filters': return Icons.filter_alt;
      case 'lighting': return Icons.lightbulb;
      case 'suspension': return Icons.settings;
      case 'electrical': return Icons.electric_bolt;
      case 'engine': return Icons.settings_applications;
      case 'tyres': return Icons.tire_repair;
      default: return Icons.car_repair;
    }
  }
}
