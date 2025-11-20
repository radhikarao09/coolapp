import 'package:flutter/material.dart';
import '../models.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final primary = const Color(0xFF4CAF50);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fresh Cart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          )
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      onChanged: (v) => setState(() => _search = v),
                      decoration: InputDecoration(
                        hintText: 'Search fresh fruits & vegetables',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ),

            // Map placeholder
            SizedBox(
              height: 220,
              child: Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: Colors.grey[200]),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=1200&q=80&auto=format&fit=crop',
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // Vendor pins
                  Positioned(
                    left: 40,
                    top: 40,
                    child: _MapPin(vendor: sampleVendors[2]),
                  ),
                  Positioned(
                    right: 30,
                    top: 80,
                    child: _MapPin(vendor: sampleVendors[0]),
                  ),
                  Positioned(
                    left: 120,
                    bottom: 30,
                    child: _MapPin(vendor: sampleVendors[1]),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),
            // Vendor cart list
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Nearby Vendor Carts', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: sampleVendors.length,
                itemBuilder: (context, idx) {
                  final v = sampleVendors[idx];
                  return VendorCard(vendor: v);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: primary,
        onTap: (i) {
          setState(() => _selectedIndex = i);
          if (i == 2) Navigator.pushNamed(context, '/cart');
          if (i == 3) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profile screen placeholder')));
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  final Vendor vendor;
  const _MapPin({required this.vendor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showModalBottomSheet(context: context, builder: (_) => _VendorBottom(vendor: vendor)),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(blurRadius: 6, color: Colors.black26)]),
            child: const Icon(Icons.store, color: Colors.green),
          ),
        ],
      ),
    );
  }
}

class _VendorBottom extends StatelessWidget {
  final Vendor vendor;
  const _VendorBottom({required this.vendor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          CircleAvatar(backgroundImage: NetworkImage(vendor.imageUrl), radius: 28),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(vendor.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)), Text(vendor.location)])),
          Text('⭐ ${vendor.rating}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/vendor_items', arguments: vendor), child: const Text('View Cart Items')),
          const SizedBox(width: 8),
          OutlinedButton(onPressed: () => Navigator.pop(context), child: const Text('Close'))
        ])
      ]),
    );
  }
}

class VendorCard extends StatelessWidget {
  final Vendor vendor;
  const VendorCard({required this.vendor, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(children: [
          ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(vendor.imageUrl, width: 84, height: 84, fit: BoxFit.cover)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(vendor.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 6),
              Text(vendor.location, style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 6),
              Row(children: [Text('⭐ ${vendor.rating}'), const SizedBox(width: 12), Text('${vendor.distanceKm} km')]),
            ]),
          ),
          ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/vendor_items', arguments: vendor), child: const Text('View Cart Items'))
        ]),
      ),
    );
  }
}
