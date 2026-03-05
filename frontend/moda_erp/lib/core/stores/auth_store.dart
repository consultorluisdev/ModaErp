import 'package:flutter/material.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
  });

  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.substring(0, 2).toUpperCase();
  }
}

class AuthStore extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  bool _isAuthenticated = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _user = User(
      id: '1',
      name: 'Administrador',
      email: email,
      phone: '(11) 99999-9999',
    );
    _isAuthenticated = true;
    _isLoading = false;
    notifyListeners();

    return true;
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    _user = User(
      id: '1',
      name: name,
      email: email,
    );
    _isAuthenticated = true;
    _isLoading = false;
    notifyListeners();

    return true;
  }

  void logout() {
    _user = null;
    _isAuthenticated = false;
    notifyListeners();
  }
}
