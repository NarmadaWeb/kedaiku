import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/database_helper.dart';

class ProductProvider with ChangeNotifier {
  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await DatabaseHelper.instance.getAllProducts();
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchProductsByCategory(String category) async {
      _isLoading = true;
      notifyListeners();
      try {
          if (category == 'Semua') {
              _products = await DatabaseHelper.instance.getAllProducts();
          } else {
              _products = await DatabaseHelper.instance.getProductsByCategory(category);
          }
      } catch (e) {
          print(e);
      } finally {
          _isLoading = false;
          notifyListeners();
      }
  }
}
