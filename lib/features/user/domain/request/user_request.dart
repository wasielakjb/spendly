import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/domain/model/json.dart';
import 'package:spendly/core/domain/request/form_request.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/utils/currency_util.dart';

part 'user_request.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createFactory: false)
class UserRequest implements FormRequest {
  const UserRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumer,
    required this.photo,
    required this.currency,
  });

  factory UserRequest.fromFirebaseUser(User user) {
    return UserRequest(
      firstName: user.displayName!,
      lastName: user.displayName!,
      email: user.email!,
      phoneNumer: user.phoneNumber,
      photo: user.photoURL,
      currency: getDeviceCurrency.code,
    );
  }

  factory UserRequest.fromUserResource(UserResource user) {
    return UserRequest(
      firstName: user.firstName,
      lastName: user.lastName,
      email: user.email,
      phoneNumer: user.phoneNumer,
      photo: user.photo,
      currency: user.currency.code,
    );
  }

  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumer;
  final String? photo;
  final String currency;

  UserRequest copyWith({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumer,
    String? photo,
    String? currency,
  }) {
    return UserRequest(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumer: phoneNumer ?? this.phoneNumer,
      photo: photo ?? this.photo,
      currency: currency ?? this.currency,
    );
  }

  @override
  Json toJson() => _$UserRequestToJson(this);
}
