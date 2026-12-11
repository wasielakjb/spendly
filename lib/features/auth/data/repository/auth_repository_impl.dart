import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:spendly/features/auth/data/data_source/auth_remote_ds.dart';
import 'package:spendly/features/auth/data/data_source/user_remote_ds.dart';
import 'package:spendly/features/auth/data/mapper/auth_user_mapper.dart';
import 'package:spendly/features/auth/domain/model/auth_user.dart';
import 'package:spendly/features/auth/domain/model/login_credentials.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/features/auth/domain/request/auth_user_request.dart';

@Singleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.authRemoteDS,
    required this.userRemoteDS,
  });

  final AuthRemoteDataSource authRemoteDS;
  final UserRemoteDataSource userRemoteDS;

  @override
  Stream<AuthUser?> get userStream => authRemoteDS.authStateChanges
      .switchMap((value) {
        if (value == null) return Stream.value(null);
        return userRemoteDS.watch(value.uid).map((res) => res?.asEntity());
      })
      .shareReplay(maxSize: 1);

  @override
  bool get isAuthenticated => authRemoteDS.currentUser != null;

  @override
  Future<void> login(LoginCredentials request) {
    return authRemoteDS.login(request.email, request.password);
  }

  @override
  Future<void> logout() {
    return authRemoteDS.logout();
  }

  @override
  Future<void> register(LoginCredentials request) {
    return authRemoteDS
        .register(request.email, request.password)
        .then(
          (res) => userRemoteDS.create(
            res!.uid,
            request.authUserRequest!.toJson(),
          ),
        );
  }

  @override
  Future<void> resetPassword(String email) {
    return authRemoteDS.resetPassword(email);
  }

  @override
  Future<void> verifyEmail() {
    return authRemoteDS.verifyEmail();
  }

  @override
  Future<void> registerWithGoogle() async {
    return authRemoteDS.signWithGoogle().then(
      (res) => userRemoteDS.create(
        res!.uid,
        AuthUserRequest.fromFirebaseUser(res).toJson(),
      ),
    );
  }

  @override
  Future<void> signWithGoogle() {
    return authRemoteDS.signWithGoogle();
  }
}
