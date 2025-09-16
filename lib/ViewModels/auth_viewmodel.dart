import 'package:flutter/material.dart';
import '../repositories/user_repository.dart';
import '../models/user.dart';

class AuthViewModel extends ChangeNotifier {
  final UserRepository _repo = UserRepository();
  AppUser? user;
  bool loading = false;

  Future<void> login(String email, String password) async {
    loading = true;
    notifyListeners();
    user = await _repo.signIn(email, password);
    loading = false;
    notifyListeners();
  }

  Future<void> signup(String email, String password) async {
    loading = true;
    notifyListeners();
    user = await _repo.signUp(email, password);
    loading = false;
    notifyListeners();
  }

  Future<void> loginWithGoogle() async {
    loading = true;
    notifyListeners();
    user = await _repo.signInWithGoogle();
    loading = false;
    notifyListeners();
  }

  Future<void> logout() async {
    await _repo.signOut();
    user = null;
    notifyListeners();
  }
}