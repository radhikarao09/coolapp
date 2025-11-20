import 'package:flutter/material.dart';
import '../models.dart';

class ShoppingCartPage extends StatefulWidget {
  const ShoppingCartPage({super.key});

  @override
  State<ShoppingCartPage> createState() => _ShoppingCartPageState();
}

class _ShoppingCartPageState extends State<ShoppingCartPage> {
  @override
  void initState() {
    super.initState();
    CartService.instance.addListener(_onCartChanged);
  }

  @override
  void dispose() {
    CartService.instance.removeListener(_onCartChanged);
    super.dispose();
  }

  void _onCartChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final cart = CartService.instance;
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: cart.items.length,
                    itemBuilder: (context, idx) {
                      final it = cart.items[idx];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          leading: ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.network(it.product.imageUrl, width: 56, height: 56, fit: BoxFit.cover)),
                          title: Text(it.product.name),
                          subtitle: Text('₹ ${it.product.pricePerKg.toStringAsFixed(0)} / kg'),
                          trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                            IconButton(onPressed: () => setState(() => it.qty = (it.qty > 1 ? it.qty - 1 : 1)), icon: const Icon(Icons.remove)),
                            Text('${it.qty} kg'),
                            IconButton(onPressed: () => setState(() => it.qty++), icon: const Icon(Icons.add)),
                            IconButton(onPressed: () => CartService.instance.removeProduct(it.product.id), icon: const Icon(Icons.delete, color: Colors.red)),
                          ]),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text('Total: ₹ ${cart.total.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/order'),
                        child: const Text('Proceed to Order'),
                      )
                    ],
                  ),
                )
              ],
            ),
    );
  }
}
