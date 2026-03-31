import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  final _searchController = TextEditingController();
  String _selectedCategory = 'all';
  String _sortBy = 'popular';
  List<Product> _displayedProducts = [];
  bool _isGridView = true;

  @override
  void initState() {
    super.initState();
    _displayedProducts = MockData.products;
  }

  void _filterProducts() {
    List<Product> result = MockData.products;
    if (_selectedCategory != 'all') {
      result = result.where((p) => p.category == _selectedCategory).toList();
    }
    if (_searchController.text.isNotEmpty) {
      result = MockData.search(_searchController.text)
          .where((p) => _selectedCategory == 'all' || p.category == _selectedCategory)
          .toList();
    }
    switch (_sortBy) {
      case 'price_low': result.sort((a, b) => a.price.compareTo(b.price)); break;
      case 'price_high': result.sort((a, b) => b.price.compareTo(a.price)); break;
      case 'rating': result.sort((a, b) => b.rating.compareTo(a.rating)); break;
      case 'popular': result.sort((a, b) => b.reviewCount.compareTo(a.reviewCount)); break;
    }
    setState(() => _displayedProducts = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        title: const Text('Shop', style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: Icon(_isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded),
            onPressed: () => setState(() => _isGridView = !_isGridView),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => _filterProducts(),
              decoration: InputDecoration(
                hintText: 'Search parts, brands...',
                prefixIcon: const Icon(Icons.search, color: AppColors.textLight),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          _filterProducts();
                        },
                      )
                    : null,
              ),
            ),
          ),
          // Category chips
          Container(
            color: AppColors.surface,
            child: Column(
              children: [
                SizedBox(
                  height: 44,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _CategoryChip(
                        label: 'All',
                        isSelected: _selectedCategory == 'all',
                        onTap: () { setState(() => _selectedCategory = 'all'); _filterProducts(); },
                      ),
                      ...MockData.categories.map((c) => _CategoryChip(
                        label: c['name'],
                        emoji: c['icon'],
                        isSelected: _selectedCategory == c['id'],
                        onTap: () {
                          setState(() => _selectedCategory = c['id']);
                          _filterProducts();
                        },
                      )),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.divider),
              ],
            ),
          ),
          // Sort + count bar
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Text(
                  '${_displayedProducts.length} products',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textMedium,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: _showSortSheet,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.divider),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.sort, size: 16, color: AppColors.textMedium),
                        const SizedBox(width: 4),
                        Text(
                          _sortLabel(),
                          style: const TextStyle(fontSize: 12, color: AppColors.textMedium),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Products
          Expanded(
            child: _displayedProducts.isEmpty
                ? _buildEmpty()
                : _isGridView ? _buildGrid() : _buildList(),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.62,
      ),
      itemCount: _displayedProducts.length,
      itemBuilder: (context, index) => ProductCard(
        product: _displayedProducts[index],
        onTap: () => _openProduct(context, _displayedProducts[index]),
      ),
    );
  }

  Widget _buildList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _displayedProducts.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final p = _displayedProducts[index];
        return GestureDetector(
          onTap: () => _openProduct(context, p),
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.horizontal(left: Radius.circular(16)),
                  ),
                  child: const Icon(Icons.car_repair, size: 40, color: AppColors.divider),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.brand,
                            style: const TextStyle(fontSize: 10, color: AppColors.primary, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 2),
                        Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textDark)),
                        const SizedBox(height: 4),
                        Row(children: [
                          const Icon(Icons.star_rounded, size: 13, color: AppColors.warning),
                          Text(' ${p.rating}', style: const TextStyle(fontSize: 11)),
                        ]),
                        const SizedBox(height: 4),
                        Text('KSh ${p.price.toStringAsFixed(0)}',
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textDark)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.search_off, size: 64, color: AppColors.divider),
          const SizedBox(height: 12),
          const Text('No products found', style: TextStyle(color: AppColors.textMedium, fontSize: 16)),
          const SizedBox(height: 4),
          Text('Try a different search or category', style: TextStyle(color: AppColors.textLight, fontSize: 13)),
        ],
      ),
    );
  }

  void _showSortSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text('Sort By', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
            ...['popular', 'rating', 'price_low', 'price_high'].map((v) => ListTile(
              title: Text(_sortLabelFor(v)),
              trailing: _sortBy == v ? const Icon(Icons.check, color: AppColors.primary) : null,
              onTap: () {
                setState(() => _sortBy = v);
                _filterProducts();
                Navigator.pop(context);
              },
            )),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  String _sortLabel() => _sortLabelFor(_sortBy);
  String _sortLabelFor(String v) {
    switch (v) {
      case 'popular': return 'Most Popular';
      case 'rating': return 'Top Rated';
      case 'price_low': return 'Price: Low to High';
      case 'price_high': return 'Price: High to Low';
      default: return 'Sort';
    }
  }

  void _openProduct(BuildContext context, Product p) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: p)));
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final String? emoji;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({required this.label, this.emoji, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 8, bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.divider,
          ),
        ),
        child: Text(
          emoji != null ? '$emoji $label' : label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.textMedium,
          ),
        ),
      ),
    );
  }
}
