import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/json.dart';
import 'package:spendly/utils/currency_util.dart';

part 'auth_user_request.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createFactory: false)
class AuthUserRequest {
  const AuthUserRequest({
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
    required this.emailVerified,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AuthUserRequest.fromFirebaseUser(User user) {
    return AuthUserRequest(
      username: user.displayName!,
      email: user.email!,
      phone: user.phoneNumber,
      currency: getDeviceCurrency.code,
      emailVerified: user.emailVerified,
      createdAt: DateTime.now(),
      updatedAt: null,
    );
  }

  final String username;
  final String email;
  final String? phone;
  final String currency;
  final bool emailVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Json toJson() => _$AuthUserRequestToJson(this);
}
