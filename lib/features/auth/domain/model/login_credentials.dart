import 'package:equatable/equatable.dart';
import 'package:spendly/features/auth/domain/request/auth_user_request.dart';

class LoginCredentials extends Equatable {
  const LoginCredentials({
    required this.email,
    required this.password,
    required this.authUserRequest,
  });

  final String email;
  final String password;
  final AuthUserRequest? authUserRequest;

  @override
  List<Object?> get props => [
    email,
    password,
    authUserRequest,
  ];
}
