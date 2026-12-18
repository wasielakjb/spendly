import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/json.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/utils/currency_util.dart';

part 'user_request.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createFactory: false)
class UserRequest {
  const UserRequest({
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
  });

  factory UserRequest.fromFirebaseUser(User user) {
    return UserRequest(
      username: user.displayName!,
      email: user.email!,
      phone: user.phoneNumber,
      currency: getDeviceCurrency.code,
    );
  }

  factory UserRequest.fromUserResource(UserResource user) {
    return UserRequest(
      username: user.username,
      email: user.email,
      phone: user.phone,
      currency: user.currency.code,
    );
  }

  final String username;
  final String email;
  final String? phone;
  final String currency;

  UserRequest copyWith({
    String? username,
    String? email,
    String? phone,
    String? currency,
  }) {
    return UserRequest(
      username: username ?? this.username,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      currency: currency ?? this.currency,
    );
  }

  Json toJson() => _$UserRequestToJson(this);
}
