import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  AuthProvider() {
    // Ascultă în timp real dacă utilizatorul se loghează sau se deloghează
    _authService.userStream.listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    if (firebaseUser == null) {
      _currentUser = null;
    } else {
      _isLoading = true;
      notifyListeners();

      // Extrage rolul și datele utilizatorului din Firestore
      var doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(firebaseUser.uid)
          .get();
      if (doc.exists && doc.data() != null) {
        _currentUser = UserModel.fromMap(doc.data()!, doc.id);
      }
    }
    _isLoading = false;
    notifyListeners();
  }

  // Funcția de înregistrare apelată din ecranul UI
  Future<bool> register(String email, String password, UserRole role) async {
    try {
      _isLoading = true;
      notifyListeners();
      await _authService.registerWithEmailAndPassword(email, password, role);
      return true;
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Funcția de logare apelată din ecranul UI
  Future<bool> login(String email, String password) async {
    try {
      _isLoading = true;
      notifyListeners();
      await _authService.loginWithEmailAndPassword(email, password);
      return true;
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
    _currentUser = null;
    notifyListeners();
  }
}
