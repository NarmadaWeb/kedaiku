import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/local_storage_service.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  static const String guestUserId = 'guest';

  User? _user = User(
      id: guestUserId,
      name: 'Guest',
      email: 'guest@kedaiku.com',
      password: '',
      phone: '-',
      address: '-');
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;

  Future<void> checkLoginStatus() async {
    // Force guest user (ensure it's set)
    if (_user == null) {
      _user = User(
          id: guestUserId,
          name: 'Guest',
          email: 'guest@kedaiku.com',
          password: '',
          phone: '-',
          address: '-');
    }
    notifyListeners();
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
    // Reset to guest instead of null
    await checkLoginStatus();
  }
}
