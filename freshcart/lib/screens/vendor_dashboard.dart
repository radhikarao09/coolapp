import 'package:flutter/material.dart';
import '../models.dart';

class VendorDashboardPage extends StatefulWidget {
  const VendorDashboardPage({super.key});

  @override
  State<VendorDashboardPage> createState() => _VendorDashboardPageState();
}

class _VendorDashboardPageState extends State<VendorDashboardPage> {
  // For demo, use first vendor
  Vendor vendor = sampleVendors[0];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vendor Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(vendor.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('Today\'s Earnings: ₹ 2,350', style: const TextStyle(color: Colors.green))
          ]),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: vendor.products.length,
              itemBuilder: (context, idx) {
                final p = vendor.products[idx];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: ClipRRect(borderRadius: BorderRadius.circular(6), child: Image.network(p.imageUrl, width: 56, height: 56, fit: BoxFit.cover)),
                    title: Text(p.name),
                    subtitle: Text('₹ ${p.pricePerKg.toStringAsFixed(0)} / kg'),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      Switch(value: p.available, onChanged: (v) => setState(() => p.available = v)),
                      IconButton(onPressed: () => _editItem(p), icon: const Icon(Icons.edit)),
                    ]),
                  ),
                );
              },
            ),
          ),
          ElevatedButton.icon(onPressed: _addItem, icon: const Icon(Icons.add), label: const Text('Add New Item'))
        ]),
      ),
    );
  }

  void _addItem() {
    showDialog(
      context: context,
      builder: (_) {
        final nameCtrl = TextEditingController();
        final priceCtrl = TextEditingController();
        final imageCtrl = TextEditingController();
        return AlertDialog(
          title: const Text('Add Item'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: priceCtrl, decoration: const InputDecoration(labelText: 'Price per kg')),
            TextField(controller: imageCtrl, decoration: const InputDecoration(labelText: 'Image URL (optional)')),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final newP = Product(
                  id: 'p_${DateTime.now().millisecondsSinceEpoch}',
                  name: nameCtrl.text.isEmpty ? 'New Item' : nameCtrl.text,
                  imageUrl: imageCtrl.text.isEmpty ? 'https://images.unsplash.com/photo-1506806732259-39c2d0268443?w=800&q=80&auto=format&fit=crop' : imageCtrl.text,
                  pricePerKg: double.tryParse(priceCtrl.text) ?? 50,
                  stock: 100,
                );
                setState(() => vendor.products.add(newP));
                Navigator.pop(context);
              },
              child: const Text('Add'),
            )
          ],
        );
      },
    );
  }

  void _editItem(Product p) {
    final priceCtrl = TextEditingController(text: p.pricePerKg.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Price'),
        content: TextField(controller: priceCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price per kg')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () { setState(() {p.pricePerKg = double.tryParse(priceCtrl.text) ?? p.pricePerKg;}); Navigator.pop(context); }, child: const Text('Save'))
        ],
      ),
    );
  }
}
