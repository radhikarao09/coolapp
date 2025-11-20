import 'package:flutter/material.dart';
import '../models.dart';

class VendorCartItemsPage extends StatefulWidget {
  const VendorCartItemsPage({super.key});

  @override
  State<VendorCartItemsPage> createState() => _VendorCartItemsPageState();
}

class _VendorCartItemsPageState extends State<VendorCartItemsPage> {
  late Vendor vendor;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments;
    vendor = (arg is Vendor) ? arg : sampleVendors[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${vendor.name} - Cart')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: vendor.products.length,
        itemBuilder: (context, idx) {
          final p = vendor.products[idx];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(children: [
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(p.imageUrl, width: 84, height: 84, fit: BoxFit.cover)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text('₹ ${p.pricePerKg.toStringAsFixed(0)} / kg', style: const TextStyle(color: Colors.green)),
                    const SizedBox(height: 6),
                    Text('Stock: ${p.stock} kg', style: const TextStyle(color: Colors.grey)),
                  ]),
                ),
                _QtyAdder(product: p)
              ]),
            ),
          );
        },
      ),
    );
  }
}

class _QtyAdder extends StatefulWidget {
  final Product product;
  const _QtyAdder({required this.product});

  @override
  State<_QtyAdder> createState() => _QtyAdderState();
}

class _QtyAdderState extends State<_QtyAdder> {
  int qty = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            IconButton(onPressed: () => setState(() => qty = (qty > 1 ? qty - 1 : 1)), icon: const Icon(Icons.remove_circle_outline)),
            Text('$qty kg'),
            IconButton(onPressed: () => setState(() => qty++), icon: const Icon(Icons.add_circle_outline)),
          ],
        ),
        ElevatedButton(
          onPressed: () {
            CartService.instance.addProduct(widget.product, qty: qty);
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Added to cart')));
          },
          child: const Text('Add to Cart'),
        )
      ],
    );
  }
}
