import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gem_museum_app/core/utils/firebase_error_mapper.dart';
import 'package:gem_museum_app/services/auth_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService;

  AuthController(this._authService) {
    _listenToAuthChanges();
  }

  User? _user;
  bool _loading = false;
  String? _error;

  /// ADMIN EMAIL
  static const String adminEmail = "agouda795@gmail.com";

  User? get user => _user;

  bool get isLoggedIn => _user != null;

  bool get loading => _loading;

  String? get error => _error;

  /// NEW
  bool get isAdmin => _user?.email == adminEmail;

  /// Listen to firebase auth state
  void _listenToAuthChanges() {
    _authService.authStateChanges.listen((user) {
      _user = user;
      notifyListeners();
    });
  }

  /// LOGIN
  Future<void> login({required String email, required String password}) async {
    _loading = true;
    _error = null;

    notifyListeners();

    try {
      await _authService.login(email: email, password: password);
    } on FirebaseAuthException catch (e) {
      _error = FirebaseErrorMapper.map(e.code);
    } catch (_) {
      _error = "Something went wrong.";
    }

    _loading = false;
    notifyListeners();
  }

  Future<void> register({
    required String email,
    required String password,
    required String name,
  }) async {
    _loading = true;
    _error = null;

    notifyListeners();

    try {
      await _authService.register(email: email, password: password, name: name);
    } on FirebaseAuthException catch (e) {
      _error = FirebaseErrorMapper.map(e.code);
    } catch (_) {
      _error = "Something went wrong.";
    }

    _loading = false;
    notifyListeners();
  }

  /// LOGOUT
  Future<void> logout() async {
    await _authService.logout();
  }

  Future<void> updateUserName(String newName) async {
    if (_user == null) return;

    try {
      await _user!.updateDisplayName(newName);

      _user = FirebaseAuth.instance.currentUser;

      notifyListeners();
    } catch (_) {
      _error = "Failed to update name";
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
