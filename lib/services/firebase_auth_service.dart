import 'package:chatapp/models/user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  final _auth = FirebaseAuth.instance;
  final _googleSignIn = GoogleSignIn();

  Future<AppUser?> signIn(String email, String password) async {
    final cred = await _auth.signInWithEmailAndPassword(email: email, password: password);
    return AppUser(uid: cred.user!.uid, email: cred.user!.email ?? "");
  }

  Future<AppUser?> signUp(String email, String password) async {
    final cred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    return AppUser(uid: cred.user!.uid, email: cred.user!.email ?? "");
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }

  Stream<AppUser?> get userStream => _auth.authStateChanges().map(
        (user) => user != null ? AppUser(uid: user.uid, email: user.email ?? "") : null,
  );

  Future<AppUser?> signInWithGoogle() async {
    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null; // cancel হলে

    final googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCred = await _auth.signInWithCredential(credential);
    return AppUser(uid: userCred.user!.uid, email: userCred.user!.email ?? "", name: userCred.user!.displayName);
  }
}