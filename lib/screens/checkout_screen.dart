
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/order.dart';
import '../services/order_service.dart';

class CheckoutScreen extends StatefulWidget {
  final List<Product> cartItems;

  const CheckoutScreen({
    super.key,
    required this.cartItems,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController nameController = TextEditingController();

  String paymentMethod = 'Tunai';

  int get total => widget.cartItems.fold(
        0,
        (sum, product) => sum + product.price,
      );

  void submitOrder() {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama pemesan harus diisi!'),
        ),
      );
      return;
    }

    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      customerName: nameController.text.trim(),
      products: List.from(widget.cartItems),
      total: total,
      paymentMethod: paymentMethod,
      orderDate: DateTime.now(),
    );

    OrderService.addOrder(order);

    Navigator.pop(context, true);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pesanan berhasil dibuat!'),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: const Color(0xFF00897B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Informasi Pemesan',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Nama Pemesan',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Metode Pembayaran',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          RadioListTile<String>(
            title: const Text('Tunai'),
            value: 'Tunai',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(() => paymentMethod = value!);
            },
          ),
          RadioListTile<String>(
            title: const Text('Transfer Bank'),
            value: 'Transfer Bank',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(() => paymentMethod = value!);
            },
          ),
          RadioListTile<String>(
            title: const Text('QRIS'),
            value: 'QRIS',
            groupValue: paymentMethod,
            onChanged: (value) {
              setState(() => paymentMethod = value!);
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'Ringkasan Pesanan',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          ...widget.cartItems.map(
            (product) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Text(
                product.image,
                style: const TextStyle(fontSize: 25),
              ),
              title: Text(product.name),
              trailing: Text('Rp ${product.price}'),
            ),
          ),
          const Divider(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(
              'Total Pembayaran',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: Text(
              'Rp $total',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF00897B),
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: submitOrder,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00897B),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(16),
            ),
            child: const Text('Konfirmasi Pesanan'),
          ),
        ],
      ),
    );
  }
}
