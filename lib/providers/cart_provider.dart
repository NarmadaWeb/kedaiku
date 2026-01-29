import 'package:flutter/material.dart';
import '../services/local_storage_service.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];
  bool _isLoading = false;

  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;

  double get subtotal => _items.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  double get shippingCost => subtotal > 100000 ? 0 : 10000;
  double get total => subtotal + shippingCost;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  Future<void> fetchCart(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _items = await LocalStorageService.instance.getCart(userId);
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addToCart(String userId, Product product) async {
    await LocalStorageService.instance.addToCart(userId, product);
    await fetchCart(userId);
  }

  Future<void> updateQuantity(String cartId, int quantity, String userId) async {
    await LocalStorageService.instance.updateCartItemQuantity(userId, cartId, quantity);
    await fetchCart(userId);
  }

  Future<void> clearCart(String userId) async {
    await LocalStorageService.instance.clearCart(userId);
    _items = [];
    notifyListeners();
  }
}
