import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/user.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class LocalStorageService {
  static final LocalStorageService instance = LocalStorageService._init();
  LocalStorageService._init();

  Future<String> _getFilePath(String filename) async {
    final directory = await getApplicationDocumentsDirectory();
    return '${directory.path}/$filename';
  }

  Future<File> _getFile(String filename) async {
    final path = await _getFilePath(filename);
    return File(path);
  }

  // --- User Management ---

  Future<List<User>> _getUsers() async {
    try {
      final file = await _getFile('users.json');
      if (!await file.exists()) return [];
      final content = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => User.fromJson(e)).toList();
    } catch (e) {
      print('Error reading users: $e');
      return [];
    }
  }

  Future<void> _saveUsers(List<User> users) async {
    final file = await _getFile('users.json');
    await file.writeAsString(jsonEncode(users.map((e) => e.toJson()).toList()));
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

    // Generate ID (using timestamp + random suffix if needed, but timestamp is usually enough for local)
    final newId = DateTime.now().millisecondsSinceEpoch.toString();
    final newUser = user.copy(id: newId);

    users.add(newUser);
    await _saveUsers(users);
    return newUser;
  }

  // --- Cart Management ---

  Future<List<CartItem>> getCart(String userId) async {
     try {
      final file = await _getFile('cart_$userId.json');
      if (!await file.exists()) return [];
      final content = await file.readAsString();
      final List<dynamic> jsonList = jsonDecode(content);
      return jsonList.map((e) => CartItem.fromJson(e)).toList();
    } catch (e) {
      print('Error reading cart: $e');
      return [];
    }
  }

  Future<void> saveCart(String userId, List<CartItem> items) async {
    final file = await _getFile('cart_$userId.json');
    // We assume CartItem.toJson() handles the structure correctly
    await file.writeAsString(jsonEncode(items.map((e) => e.toJson()).toList()));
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
    final file = await _getFile('cart_$userId.json');
    if (await file.exists()) {
      await file.delete();
    }
  }
}
