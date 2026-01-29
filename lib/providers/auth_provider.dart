import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/database_helper.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId');
    
    if (userId != null) {
      // Fetch user details from DB ideally, but for now we just need the ID to work with cart.
      // Or store minimal info. Let's fetch basic info if possible or just assume logged in.
      // To keep it clean, we should probably fetch the user.
      // But since DatabaseHelper doesn't have getUserById, I'll skip or add it.
      // Let's just reset the state if we can't fetch.
      // For this demo, let's assume we have to login again if app restarts, OR implement persistence fully.
      // I'll implement simple persistence.
      final email = prefs.getString('email');
      final name = prefs.getString('name');
      if (email != null && name != null) {
        _user = User(id: userId, name: name, email: email, password: '', phone: prefs.getString('phone'), address: prefs.getString('address'));
        notifyListeners();
      }
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await DatabaseHelper.instance.login(email, password);
      if (user != null) {
        _user = user;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('userId', user.id!);
        await prefs.setString('email', user.email);
        await prefs.setString('name', user.name);
        if (user.phone != null) await prefs.setString('phone', user.phone!);
        if (user.address != null) await prefs.setString('address', user.address!);
        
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
      final newUser = await DatabaseHelper.instance.register(user);
      if (newUser != null) {
        // Auto login after register
        _user = newUser;
         final prefs = await SharedPreferences.getInstance();
        await prefs.setInt('userId', newUser.id!);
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
