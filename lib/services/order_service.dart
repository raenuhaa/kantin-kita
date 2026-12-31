
import '../models/order.dart';

class OrderService {
  static final List<Order> orders = [];

  static void addOrder(Order order) {
    orders.insert(0, order);
  }

  static List<Order> getOrders() {
    return orders;
  }
}
