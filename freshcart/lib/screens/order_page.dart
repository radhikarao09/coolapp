import 'package:flutter/material.dart';
import '../models.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final _addressCtrl = TextEditingController(text: '221B Baker Street, City');
  String _paymentMode = 'Cash on Delivery';

  @override
  Widget build(BuildContext context) {
    final cart = CartService.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Place Order')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Delivery Address', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(controller: _addressCtrl, maxLines: 2, decoration: const InputDecoration(border: OutlineInputBorder())),
          const SizedBox(height: 12),
          const Text('Payment Mode', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _paymentMode,
            items: ['Cash on Delivery', 'UPI', 'Card'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (v) => setState(() => _paymentMode = v ?? _paymentMode),
          ),
          const SizedBox(height: 12),
          const Text('Order Review', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, idx) {
                final it = cart.items[idx];
                return ListTile(
                  leading: ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.network(it.product.imageUrl, width: 48, height: 48, fit: BoxFit.cover)),
                  title: Text(it.product.name),
                  subtitle: Text('${it.qty} kg x ₹ ${it.product.pricePerKg.toStringAsFixed(0)}'),
                  trailing: Text('₹ ${(it.qty * it.product.pricePerKg).toStringAsFixed(0)}'),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Text('Total: ₹ ${cart.total.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              // Place order (dummy)
              showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Order Placed'), content: const Text('Your order has been placed successfully!'), actions: [TextButton(onPressed: () {CartService.instance.clear(); Navigator.popUntil(context, ModalRoute.withName('/home'));}, child: const Text('OK'))]));
            },
            child: const Text('Place Order'),
            style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          )
        ]),
      ),
    );
  }
}
