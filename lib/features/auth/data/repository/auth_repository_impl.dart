import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/features/auth/data/data_source/auth_remote_ds.dart';
import 'package:spendly/features/auth/domain/model/login_credentials.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/features/user/data/data_source/user_remote_ds.dart';
import 'package:spendly/features/user/domain/request/user_request.dart';

@Singleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.authRemoteDS,
    required this.userRemoteDS,
  });

  final AuthRemoteDataSource authRemoteDS;
  final UserRemoteDataSource userRemoteDS;

  @override
  Stream<User?> get stream => authRemoteDS.stream;
  
  @override
  User? get user => authRemoteDS.user;

  @override
  bool get isAuthenticated => authRemoteDS.user != null;

  @override
  Future<void> login(LoginCredentials request) {
    return authRemoteDS.login(request.email, request.password);
  }

  @override
  Future<void> signWithGoogle() {
    return authRemoteDS.signWithGoogle();
  }

  @override
  Future<void> register(LoginCredentials request) async {
    return authRemoteDS.register(request.email, request.password).then(
      (res) {
        return userRemoteDS.create(res!.uid, request.userRequest!.toJson());
      },
    );
  }

  @override
  Future<void> registerWithGoogle() async {
    return authRemoteDS.signWithGoogle().then(
      (res) => userRemoteDS.create(
        res!.uid,
        UserRequest.fromFirebaseUser(res).toJson(),
      ),
    );
  }

  @override
  Future<void> logout() {
    return authRemoteDS.logout();
  }

  @override
  Future<void> resetPassword(String email) {
    return authRemoteDS.resetPassword(email);
  }
}
