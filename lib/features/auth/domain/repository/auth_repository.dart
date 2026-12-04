import 'package:firebase_auth/firebase_auth.dart';
import 'package:spendly/features/auth/domain/model/login_credentials.dart';

abstract interface class AuthRepository {
  Stream<User?> get authStateChanges;

  bool get isAuthenticated;

  Future<void> login(LoginCredentials request);

  Future<void> register(LoginCredentials request);

  Future<void> logout();

  Future<void> resetPassword(String email);

  Future<void> verifyEmail();

  Future<void> registerWithGoogle();

  Future<void> signWithGoogle();
}
