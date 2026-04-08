import 'package:flutter/material.dart';
import '../models/cart_item_model.dart';
import '../../shop/models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;
  double get subtotal =>
      _items.fold(0, (sum, item) => sum + item.product.price * item.quantity);
  double get total => subtotal; // add shipping/tax logic if needed

  void addToCart(Product product, String selectedSize) {
    final existing = _items.indexWhere(
      (item) =>
          item.product.id == product.id && item.selectedSize == selectedSize,
    );
    if (existing != -1) {
      _items[existing].quantity++;
    } else {
      _items.add(CartItem(product: product, selectedSize: selectedSize));
    }
    notifyListeners();
  }

  void removeFromCart(String id, String selectedSize) {
    _items.removeWhere(
      (item) => item.product.id == id && item.selectedSize == selectedSize,
    );
    notifyListeners();
  }

  void updateQuantity(String id, String selectedSize, int qty) {
    final item = _items.firstWhere(
      (i) => i.product.id == id && i.selectedSize == selectedSize,
    );
    if (qty > 0) item.quantity = qty;
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
