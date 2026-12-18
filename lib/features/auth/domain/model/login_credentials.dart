import 'package:equatable/equatable.dart';
import 'package:spendly/features/user/domain/request/user_request.dart';

class LoginCredentials extends Equatable {
  const LoginCredentials({
    required this.email,
    required this.password,
    required this.userRequest,
  });

  final String email;
  final String password;
  final UserRequest? userRequest;

  @override
  List<Object?> get props => [
    email,
    password,
    userRequest,
  ];
}
