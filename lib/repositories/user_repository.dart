import 'package:chatapp/models/user.dart';
import '../services/firebase_auth_service.dart';

class UserRepository {
  final FirebaseAuthService _authService = FirebaseAuthService();

  Future<AppUser?> signIn(String email, String password) => _authService.signIn(email, password);

  Future<AppUser?> signUp(String email, String password) => _authService.signUp(email, password);

  Future<AppUser?> signInWithGoogle() => _authService.signInWithGoogle();

  Future<void> signOut() => _authService.signOut();

  Stream<AppUser?> get userStream => _authService.userStream;
}