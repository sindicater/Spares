import '../models/product.dart';

class MockData {
  static const List<Map<String, dynamic>> categories = [
    {'id': 'batteries', 'name': 'Batteries', 'icon': '🔋', 'color': 0xFFFFD60A, 'count': 24},
    {'id': 'brakes', 'name': 'Brakes', 'icon': '⚙️', 'color': 0xFFE63946, 'count': 18},
    {'id': 'filters', 'name': 'Filters', 'icon': '🔩', 'color': 0xFF10B981, 'count': 32},
    {'id': 'lighting', 'name': 'Lighting', 'icon': '💡', 'color': 0xFFF59E0B, 'count': 15},
    {'id': 'suspension', 'name': 'Suspension', 'icon': '🛠️', 'color': 0xFF6366F1, 'count': 21},
    {'id': 'electrical', 'name': 'Electrical', 'icon': '⚡', 'color': 0xFFFF6B35, 'count': 29},
    {'id': 'engine', 'name': 'Engine', 'icon': '🔧', 'color': 0xFF1D3557, 'count': 40},
    {'id': 'tyres', 'name': 'Tyres', 'icon': '🛞', 'color': 0xFF374151, 'count': 16},
  ];

  static const List<Map<String, dynamic>> banners = [
    {
      'title': 'Power Up Your Ride',
      'subtitle': 'Premium batteries from top brands',
      'discount': '20% OFF',
      'gradientStart': 0xFFE63946,
      'gradientEnd': 0xFFFF6B35,
      'category': 'batteries',
    },
    {
      'title': 'Safety First',
      'subtitle': 'High performance brake systems',
      'discount': '15% OFF',
      'gradientStart': 0xFF1D3557,
      'gradientEnd': 0xFF457B9D,
      'category': 'brakes',
    },
    {
      'title': 'Engine Care',
      'subtitle': 'Genuine filters & engine parts',
      'discount': 'Up to 30% OFF',
      'gradientStart': 0xFF10B981,
      'gradientEnd': 0xFF059669,
      'category': 'engine',
    },
  ];

  static final List<Product> products = [
    // Batteries
    const Product(
      id: 'bat001',
      name: 'Varta Silver Dynamic Battery',
      description: 'Premium AGM battery with 3x longer life. Ideal for vehicles with start-stop systems. Provides reliable power in extreme temperatures.',
      price: 4500,
      originalPrice: 5500,
      category: 'batteries',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      rating: 4.8,
      reviewCount: 124,
      inStock: true,
      stockCount: 15,
      tags: ['AGM', 'Start-Stop', 'Premium'],
      brand: 'Varta',
      specs: {
        'Voltage': '12V',
        'Capacity': '70Ah',
        'Cold Cranking Amps': '760A',
        'Type': 'AGM',
        'Warranty': '3 Years',
      },
    ),
    const Product(
      id: 'bat002',
      name: 'Bosch S5 EFB Battery',
      description: 'Enhanced Flooded Battery technology for modern vehicles. Exceptional cycling stability and charge acceptance.',
      price: 3200,
      originalPrice: 3800,
      category: 'batteries',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      rating: 4.6,
      reviewCount: 89,
      inStock: true,
      stockCount: 8,
      tags: ['EFB', 'Start-Stop'],
      brand: 'Bosch',
      specs: {
        'Voltage': '12V',
        'Capacity': '60Ah',
        'Cold Cranking Amps': '640A',
        'Type': 'EFB',
        'Warranty': '2 Years',
      },
    ),
    const Product(
      id: 'bat003',
      name: 'Exide Extreme Battery',
      description: 'Heavy duty battery designed for trucks and large vehicles. Robust construction for demanding conditions.',
      price: 2800,
      category: 'batteries',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      rating: 4.4,
      reviewCount: 56,
      inStock: true,
      stockCount: 20,
      tags: ['Heavy Duty', 'Truck'],
      brand: 'Exide',
      specs: {
        'Voltage': '12V',
        'Capacity': '100Ah',
        'Cold Cranking Amps': '850A',
        'Type': 'Flooded',
        'Warranty': '18 Months',
      },
    ),
    const Product(
      id: 'bat004',
      name: 'Optima RedTop Battery',
      description: 'Spiral cell design for maximum power delivery. Perfect for high-performance vehicles and off-road use.',
      price: 6800,
      category: 'batteries',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      rating: 4.9,
      reviewCount: 203,
      inStock: true,
      stockCount: 5,
      tags: ['High Performance', 'AGM', 'Spiral Cell'],
      brand: 'Optima',
      specs: {
        'Voltage': '12V',
        'Capacity': '50Ah',
        'Cold Cranking Amps': '800A',
        'Type': 'AGM Spiral',
        'Warranty': '3 Years',
      },
    ),
    // Brakes
    const Product(
      id: 'brk001',
      name: 'Brembo Sport Brake Pads (Front)',
      description: 'High-performance ceramic brake pads for exceptional stopping power. Low dust formula keeps wheels clean.',
      price: 1850,
      originalPrice: 2200,
      category: 'brakes',
      imageUrl: 'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=400',
      rating: 4.7,
      reviewCount: 78,
      inStock: true,
      stockCount: 12,
      tags: ['Ceramic', 'Front', 'Low Dust'],
      brand: 'Brembo',
      specs: {
        'Type': 'Ceramic',
        'Position': 'Front Axle',
        'Dust Level': 'Low',
        'Noise Level': 'Quiet',
        'Warranty': '1 Year',
      },
    ),
    const Product(
      id: 'brk002',
      name: 'EBC Greenstuff Brake Pads',
      description: 'Street performance pads with very low dust and noise. Ideal for daily driving with improved bite.',
      price: 1200,
      category: 'brakes',
      imageUrl: 'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=400',
      rating: 4.5,
      reviewCount: 45,
      inStock: true,
      stockCount: 18,
      tags: ['Street', 'Low Noise'],
      brand: 'EBC',
      specs: {
        'Type': 'Organic',
        'Position': 'Front/Rear',
        'Dust Level': 'Very Low',
        'Noise Level': 'Silent',
        'Warranty': '1 Year',
      },
    ),
    // Filters
    const Product(
      id: 'flt001',
      name: 'Mann-Filter Oil Filter',
      description: 'OEM quality oil filter with anti-drain back valve. Premium filtration media for longer engine life.',
      price: 380,
      category: 'filters',
      imageUrl: 'https://images.unsplash.com/photo-1558618047-f4e5e1c26d3b?w=400',
      rating: 4.6,
      reviewCount: 167,
      inStock: true,
      stockCount: 50,
      tags: ['OEM', 'Oil Filter'],
      brand: 'Mann-Filter',
      specs: {
        'Type': 'Spin-On',
        'Thread Size': '3/4-16 UNF',
        'Height': '90mm',
        'Diameter': '76mm',
        'Bypass Valve': '1.8 bar',
      },
    ),
    const Product(
      id: 'flt002',
      name: 'K&N Performance Air Filter',
      description: 'Washable and reusable high-flow air filter. Up to 50% more airflow for improved performance.',
      price: 1650,
      originalPrice: 1900,
      category: 'filters',
      imageUrl: 'https://images.unsplash.com/photo-1558618047-f4e5e1c26d3b?w=400',
      rating: 4.8,
      reviewCount: 234,
      inStock: true,
      stockCount: 22,
      tags: ['Performance', 'Washable', 'Reusable'],
      brand: 'K&N',
      specs: {
        'Type': 'Panel',
        'Media': 'Cotton Gauze',
        'Flow Rate': '+50%',
        'Service Life': '50,000 miles',
        'Warranty': 'Million Mile',
      },
    ),
    // Lighting
    const Product(
      id: 'lit001',
      name: 'Philips X-tremeVision H4 Bulbs',
      description: 'Up to 130% more light on the road. High performance halogen for maximum visibility and safety.',
      price: 650,
      category: 'lighting',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      rating: 4.5,
      reviewCount: 98,
      inStock: true,
      stockCount: 35,
      tags: ['H4', 'Halogen', 'High Performance'],
      brand: 'Philips',
      specs: {
        'Type': 'H4',
        'Wattage': '60/55W',
        'Color Temp': '3200K',
        'Lumens': '1650/1000lm',
        'Life': '450 hrs',
      },
    ),
    // Engine
    const Product(
      id: 'eng001',
      name: 'NGK Iridium IX Spark Plugs (Set of 4)',
      description: 'Iridium alloy center electrode for superior ignitability. Longer life and improved fuel efficiency.',
      price: 1200,
      originalPrice: 1400,
      category: 'engine',
      imageUrl: 'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=400',
      rating: 4.7,
      reviewCount: 145,
      inStock: true,
      stockCount: 30,
      tags: ['Iridium', 'Set of 4', 'Long Life'],
      brand: 'NGK',
      specs: {
        'Type': 'Iridium IX',
        'Thread': '14mm x 1.25',
        'Heat Range': '6',
        'Gap': '0.8mm',
        'Electrode': 'Iridium Alloy',
      },
    ),
    const Product(
      id: 'eng002',
      name: 'Castrol EDGE 5W-30 Engine Oil (5L)',
      description: 'Full synthetic motor oil with Fluid Titanium Technology. Maximum engine performance under pressure.',
      price: 2400,
      originalPrice: 2800,
      category: 'engine',
      imageUrl: 'https://images.unsplash.com/photo-1558618047-f4e5e1c26d3b?w=400',
      rating: 4.9,
      reviewCount: 312,
      inStock: true,
      stockCount: 45,
      tags: ['Full Synthetic', '5W-30', '5L'],
      brand: 'Castrol',
      specs: {
        'Grade': '5W-30',
        'Type': 'Full Synthetic',
        'Volume': '5 Litres',
        'Spec': 'ACEA C3',
        'API': 'SN Plus',
      },
    ),
    // Electrical
    const Product(
      id: 'elc001',
      name: 'Bosch Alternator 90A',
      description: 'OEM quality alternator with high output for modern vehicles with multiple electrical accessories.',
      price: 8500,
      category: 'electrical',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      rating: 4.6,
      reviewCount: 34,
      inStock: true,
      stockCount: 7,
      tags: ['OEM', 'High Output'],
      brand: 'Bosch',
      specs: {
        'Output': '90A',
        'Voltage': '12V',
        'Rotation': 'Clockwise',
        'Pulley': 'Multigroove',
        'Warranty': '2 Years',
      },
    ),
    // Suspension
    const Product(
      id: 'sus001',
      name: 'Monroe OESpectrum Shock Absorbers',
      description: 'OE-quality shock absorbers engineered to restore original handling and ride comfort.',
      price: 3200,
      category: 'suspension',
      imageUrl: 'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?w=400',
      rating: 4.5,
      reviewCount: 67,
      inStock: true,
      stockCount: 10,
      tags: ['OEM Quality', 'Comfort'],
      brand: 'Monroe',
      specs: {
        'Type': 'Gas Pressure',
        'Position': 'Front',
        'Travel': '152mm',
        'Fitment': 'Direct Replacement',
        'Warranty': '2 Years',
      },
    ),
  ];

  static List<Product> getByCategory(String categoryId) {
    return products.where((p) => p.category == categoryId).toList();
  }

  static List<Product> getFeatured() {
    return products.where((p) => p.rating >= 4.7).toList();
  }

  static List<Product> getOnSale() {
    return products.where((p) => p.isOnSale).toList();
  }

  static List<Product> search(String query) {
    final q = query.toLowerCase();
    return products.where((p) =>
      p.name.toLowerCase().contains(q) ||
      p.brand.toLowerCase().contains(q) ||
      p.category.toLowerCase().contains(q) ||
      p.tags.any((t) => t.toLowerCase().contains(q))
    ).toList();
  }
}
