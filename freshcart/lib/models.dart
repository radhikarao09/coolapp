import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String imageUrl;
  double pricePerKg;
  int stock;
  bool available;

  Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.pricePerKg,
    required this.stock,
    this.available = true,
  });
}

class Vendor {
  final String id;
  final String name;
  final String location;
  final double rating;
  final double distanceKm;
  final String imageUrl;
  final List<Product> products;

  Vendor({
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.distanceKm,
    required this.imageUrl,
    required this.products,
  });
}

class CartItem {
  final Product product;
  int qty; // in kg units for demo

  CartItem({required this.product, this.qty = 1});
}

class CartService extends ChangeNotifier {
  static final CartService instance = CartService._internal();
  CartService._internal();

  final List<CartItem> items = [];

  void addProduct(Product p, {int qty = 1}) {
    final idx = items.indexWhere((c) => c.product.id == p.id);
    if (idx == -1) {
      items.add(CartItem(product: p, qty: qty));
    } else {
      items[idx].qty += qty;
    }
    notifyListeners();
  }

  void removeProduct(String productId) {
    items.removeWhere((c) => c.product.id == productId);
    notifyListeners();
  }

  void updateQty(String productId, int qty) {
    final idx = items.indexWhere((c) => c.product.id == productId);
    if (idx != -1) {
      items[idx].qty = qty;
      if (items[idx].qty <= 0) {
        items.removeAt(idx);
      }
      notifyListeners();
    }
  }

  double get total {
    double sum = 0;
    for (final it in items) {
      sum += it.product.pricePerKg * it.qty;
    }
    return sum;
  }

  void clear() {
    items.clear();
    notifyListeners();
  }
}

// Dummy data used across the app
List<Product> sampleProducts = [
  Product(
    id: 'p_onion',
    name: 'Onion',
    imageUrl:
        'https://images.unsplash.com/photo-1587560699334-5a5a085f9d64?w=800&q=80&auto=format&fit=crop',
    pricePerKg: 20,
    stock: 50,
  ),
  Product(
    id: 'p_tomato',
    name: 'Tomato',
    imageUrl:
        'https://images.unsplash.com/photo-1582515073490-3998131af6b6?w=800&q=80&auto=format&fit=crop',
    pricePerKg: 30,
    stock: 40,
  ),
  Product(
    id: 'p_apple',
    name: 'Apple',
    imageUrl:
        'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=800&q=80&auto=format&fit=crop',
    pricePerKg: 120,
    stock: 20,
  ),
  Product(
    id: 'p_banana',
    name: 'Banana',
    imageUrl:
        'https://images.unsplash.com/photo-1574226516831-e1dff420e43e?w=800&q=80&auto=format&fit=crop',
    pricePerKg: 40,
    stock: 60,
  ),
  Product(
    id: 'p_potato',
    name: 'Potato',
    imageUrl:
        'https://images.unsplash.com/photo-1550258987-190a2d41a8ba?w=800&q=80&auto=format&fit=crop',
    pricePerKg: 25,
    stock: 100,
  ),
];

List<Vendor> sampleVendors = [
  Vendor(
    id: 'v_1',
    name: 'Green Valley Farm',
    location: 'Market Street',
    rating: 4.8,
    distanceKm: 1.2,
    imageUrl:
        'https://images.unsplash.com/photo-1601004890684-d8cbf643f5f2?w=800&q=80&auto=format&fit=crop',
    products: [sampleProducts[0], sampleProducts[1], sampleProducts[4]],
  ),
  Vendor(
    id: 'v_2',
    name: 'Fresh Farms',
    location: 'Lake Road',
    rating: 4.7,
    distanceKm: 2.5,
    imageUrl:
        'https://images.unsplash.com/photo-1447175008436-054170c2e979?w=800&q=80&auto=format&fit=crop',
    products: [sampleProducts[2], sampleProducts[3]],
  ),
  Vendor(
    id: 'v_3',
    name: 'Organic Hub',
    location: 'North Market',
    rating: 4.9,
    distanceKm: 0.8,
    imageUrl:
        'https://images.unsplash.com/photo-1506806732259-39c2d0268443?w=800&q=80&auto=format&fit=crop',
    products: [sampleProducts[1], sampleProducts[3], sampleProducts[4]],
  ),
];
