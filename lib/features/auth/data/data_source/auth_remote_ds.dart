import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@singleton
class AuthRemoteDataSource {
  FirebaseAuth get _firebaseAuth => FirebaseAuth.instance;
  GoogleSignIn get _googleSignIn => GoogleSignIn.instance;

  Stream<User?> get stream => _firebaseAuth.authStateChanges();
  User? get user => _firebaseAuth.currentUser;

  Future<User?> login(String email, String password) {
    return _firebaseAuth
        .signInWithEmailAndPassword(email: email, password: password)
        .then((res) => res.user);
  }

  Future<User?> signWithGoogle() {
    return _googleSignIn
        .authenticate()
        .then((res) => res.authentication.idToken)
        .then((token) => GoogleAuthProvider.credential(idToken: token))
        .then(_firebaseAuth.signInWithCredential)
        .then((res) => res.user);
  }

  Future<User?> register(String email, String password) {
    return _firebaseAuth
        .createUserWithEmailAndPassword(email: email, password: password)
        .then((res) => res.user);
  }

  Future<void> logout() {
    return _firebaseAuth.signOut();
  }

  Future<void> resetPassword(String email) {
    return _firebaseAuth.sendPasswordResetEmail(email: email);
  }
}
