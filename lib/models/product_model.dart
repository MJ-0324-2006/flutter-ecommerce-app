class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  final String emoji;
  final String category;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.emoji,
    required this.category,
  });
}

List<ProductModel> mockProducts = [
  ProductModel(
    id: '1',
    name: 'Wireless Headphones',
    description: 'Premium sound quality with noise cancellation.',
    price: 2999,
    emoji: '🎧',
    category: 'Electronics',
  ),
  ProductModel(
    id: '2',
    name: 'Running Shoes',
    description: 'Lightweight and comfortable for daily use.',
    price: 1499,
    emoji: '👟',
    category: 'Fashion',
  ),
  ProductModel(
    id: '3',
    name: 'Smart Watch',
    description: 'Track fitness and notifications on the go.',
    price: 4999,
    emoji: '⌚',
    category: 'Electronics',
  ),
  ProductModel(
    id: '4',
    name: 'Backpack',
    description: 'Spacious and waterproof travel backpack.',
    price: 999,
    emoji: '🎒',
    category: 'Fashion',
  ),
  ProductModel(
    id: '5',
    name: 'Coffee Maker',
    description: 'Brew perfect coffee every morning.',
    price: 2499,
    emoji: '☕',
    category: 'Home',
  ),
  ProductModel(
    id: '6',
    name: 'Sunglasses',
    description: 'UV protection with stylish design.',
    price: 799,
    emoji: '🕶️',
    category: 'Fashion',
  ),
  ProductModel(
    id: '7',
    name: 'Bluetooth Speaker',
    description: '360 degree surround sound speaker.',
    price: 1999,
    emoji: '🔊',
    category: 'Electronics',
  ),
  ProductModel(
    id: '8',
    name: 'Yoga Mat',
    description: 'Non-slip surface for comfortable workouts.',
    price: 599,
    emoji: '🧘',
    category: 'Sports',
  ),
  ProductModel(
    id: '9',
    name: 'Floral Summer Dress',
    description: 'Light and breezy floral print dress for summer.',
    price: 1299,
    emoji: '👗',
    category: 'Dresses',
  ),
  ProductModel(
    id: '10',
    name: 'Evening Gown',
    description: 'Elegant full-length gown for special occasions.',
    price: 3499,
    emoji: '👘',
    category: 'Dresses',
  ),
  ProductModel(
    id: '11',
    name: 'Casual Kurti',
    description: 'Comfortable daily wear kurti with embroidery.',
    price: 799,
    emoji: '👚',
    category: 'Dresses',
  ),
  ProductModel(
    id: '12',
    name: 'Denim Jacket',
    description: 'Stylish denim jacket for casual outings.',
    price: 1899,
    emoji: '🧥',
    category: 'Dresses',
  ),
  ProductModel(
    id: '13',
    name: 'Saree',
    description: 'Beautiful silk saree for festive occasions.',
    price: 2999,
    emoji: '🥻',
    category: 'Dresses',
  ),
  ProductModel(
    id: '14',
    name: 'Party Dress',
    description: 'Trendy short dress perfect for parties.',
    price: 1599,
    emoji: '💃',
    category: 'Dresses',
  ),
];