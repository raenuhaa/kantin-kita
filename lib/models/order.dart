
import 'product.dart';

class Order {
  final String id;
  final String customerName;
  final List<Product> products;
  final int total;
  final String paymentMethod;
  final DateTime orderDate;
  String status;

  Order({
    required this.id,
    required this.customerName,
    required this.products,
    required this.total,
    required this.paymentMethod,
    required this.orderDate,
    this.status = 'Menunggu',
  });
}
