import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/local_storage_service.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    
    if (userId != null) {
      final email = prefs.getString('email');
      final name = prefs.getString('name');
      if (email != null && name != null) {
        _user = User(
            id: userId,
            name: name,
            email: email,
            password: '',
            phone: prefs.getString('phone'),
            address: prefs.getString('address'));
        notifyListeners();
      }
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await LocalStorageService.instance.login(email, password);
      if (user != null) {
        _user = user;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('userId', user.id!);
        await prefs.setString('email', user.email);
        await prefs.setString('name', user.name);
        if (user.phone != null) await prefs.setString('phone', user.phone!);
        if (user.address != null) {
          await prefs.setString('address', user.address!);
        }

        notifyListeners();
        return true;
      }
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }

  Future<bool> register(User user) async {
    _isLoading = true;
    notifyListeners();

    try {
      final newUser = await LocalStorageService.instance.register(user);
      if (newUser != null) {
        // Auto login after register
        _user = newUser;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('userId', newUser.id!);
        await prefs.setString('email', newUser.email);
        await prefs.setString('name', newUser.name);
        notifyListeners();
        return true;
      }
    } catch (e) {
      print(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
    return false;
  }

  Future<void> logout() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    notifyListeners();
  }
}
