
import '../models/product.dart';

class ProductService {
  static List<Product> getProducts() {
    return [
      Product(
        id: 1,
        name: 'Nasi Goreng',
        category: 'Makanan',
        price: 15000,
        image: '🍛',
        description: 'Nasi goreng spesial dengan telur.',
      ),
      Product(
        id: 2,
        name: 'Mie Ayam',
        category: 'Makanan',
        price: 12000,
        image: '🍜',
        description: 'Mie ayam dengan topping ayam.',
      ),
      Product(
        id: 3,
        name: 'Ayam Geprek',
        category: 'Makanan',
        price: 18000,
        image: '🍗',
        description: 'Ayam crispy dengan sambal geprek.',
      ),
      Product(
        id: 4,
        name: 'Bakso',
        category: 'Makanan',
        price: 13000,
        image: '🍲',
        description: 'Bakso kuah hangat dan lezat.',
      ),
      Product(
        id: 5,
        name: 'Es Teh',
        category: 'Minuman',
        price: 5000,
        image: '🧋',
        description: 'Es teh manis segar.',
      ),
      Product(
        id: 6,
        name: 'Jus Jeruk',
        category: 'Minuman',
        price: 8000,
        image: '🍊',
        description: 'Jus jeruk segar.',
      ),
      Product(
        id: 7,
        name: 'Kopi Susu',
        category: 'Minuman',
        price: 10000,
        image: '☕',
        description: 'Kopi susu nikmat.',
      ),
      Product(
        id: 8,
        name: 'Air Mineral',
        category: 'Minuman',
        price: 4000,
        image: '💧',
        description: 'Air mineral kemasan.',
      ),
    ];
  }
}
