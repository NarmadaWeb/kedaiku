import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class LocalStorageService {
  static final LocalStorageService instance = LocalStorageService._init();
  LocalStorageService._init();

  // --- User Management ---

  Future<List<User>> _getUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final content = prefs.getString('users_data');
      if (content == null) return [];
      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => User.fromJson(e)).toList();
    } catch (e) {
      print('Error reading users: $e');
      return [];
    }
  }

  Future<void> _saveUsers(List<User> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('users_data', jsonEncode(users.map((e) => e.toJson()).toList()));
  }

  Future<User?> login(String email, String password) async {
    final users = await _getUsers();
    try {
      return users.firstWhere((u) => u.email == email && u.password == password);
    } catch (e) {
      return null;
    }
  }

  Future<User?> register(User user) async {
    final users = await _getUsers();
    if (users.any((u) => u.email == user.email)) {
      throw Exception('Email already exists');
    }

    // Generate ID
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    final newUser = user.copy(id: newId);

    users.add(newUser);
    await _saveUsers(users);
    return newUser;
  }

  // --- Cart Management ---

  Future<List<CartItem>> getCart(String userId) async {
     try {
      final prefs = await SharedPreferences.getInstance();
      final content = prefs.getString('cart_$userId');
      if (content == null) return [];
      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => CartItem.fromJson(e)).toList();
    } catch (e) {
      print('Error reading cart: $e');
      return [];
    }
  }

  Future<void> saveCart(String userId, List<CartItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('cart_$userId', jsonEncode(items.map((e) => e.toJson()).toList()));
  }

  Future<void> addToCart(String userId, Product product) async {
    final items = await getCart(userId);
    final index = items.indexWhere((i) => i.product.id == product.id);

    if (index >= 0) {
       final existing = items[index];
       items[index] = CartItem(
         id: existing.id,
         quantity: existing.quantity + 1,
         product: existing.product
       );
    } else {
      items.add(CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        quantity: 1,
        product: product
      ));
    }
    await saveCart(userId, items);
  }

  Future<void> updateCartItemQuantity(String userId, String cartId, int quantity) async {
    final items = await getCart(userId);
    if (quantity <= 0) {
      items.removeWhere((item) => item.id == cartId);
    } else {
      final index = items.indexWhere((item) => item.id == cartId);
      if (index >= 0) {
        final existing = items[index];
        items[index] = CartItem(
          id: existing.id,
          quantity: quantity,
          product: existing.product
        );
      }
    }
    await saveCart(userId, items);
  }

  Future<void> clearCart(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart_$userId');
  }
}
