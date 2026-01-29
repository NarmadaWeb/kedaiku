import 'package:flutter/material.dart';
import '../services/database_helper.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = false;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;

  double get subtotal => _items.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  double get shippingCost => subtotal > 100000 ? 0 : 10000; // Free shipping logic from HTML
  double get total => subtotal + shippingCost;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  Future<void> fetchCart(int userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _items = await DatabaseHelper.instance.getCartItems(userId);
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToCart(int userId, int productId) async {
    await DatabaseHelper.instance.addToCart(userId, productId);
    await fetchCart(userId);
  }

  Future<void> updateQuantity(int cartId, int quantity, int userId) async {
    await DatabaseHelper.instance.updateCartItemQuantity(cartId, quantity);
    await fetchCart(userId);
  }

  Future<void> clearCart(int userId) async {
    await DatabaseHelper.instance.clearCart(userId);
    _items = [];
    notifyListeners();
  }
}
