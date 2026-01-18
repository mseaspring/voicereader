import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:myapp/services/auth_service.dart';

class AuthNotifier with ChangeNotifier {
  final AuthService _authService = AuthService();
  User? _user;
  late StreamSubscription<User?> _authStateSubscription;

  User? get user => _user;

  AuthNotifier() {
    // Subscribe to the auth state stream
    _authStateSubscription = _authService.authStateChanges.listen(_onAuthStateChanged);
    _user = _authService.currentUser; // Set initial user
  }

  void _onAuthStateChanged(User? user) {
    if (user != _user) {
      _user = user;
      notifyListeners(); // Notify listeners of the change
    }
  }

  // It's good practice to cancel the subscription when the notifier is disposed
  @override
  void dispose() {
    _authStateSubscription.cancel();
    super.dispose();
  }
}
