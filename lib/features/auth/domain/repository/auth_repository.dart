import 'package:spendly/features/auth/domain/model/auth_user.dart';
import 'package:spendly/features/auth/domain/model/login_credentials.dart';

abstract interface class AuthRepository {
  Stream<AuthUser?> get userStream;

  bool get isAuthenticated;

  Future<void> login(LoginCredentials request);

  Future<void> register(LoginCredentials request);

  Future<void> logout();

  Future<void> resetPassword(String email);

  Future<void> verifyEmail();

  Future<void> registerWithGoogle();

  Future<void> signWithGoogle();
}
