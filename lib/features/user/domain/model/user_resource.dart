import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:sealed_currencies/sealed_currencies.dart';

@immutable
class UserResource with Equatable {
  const UserResource({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumer,
    required this.photo,
    required this.currency,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumer;
  final String? photo;
  final FiatCurrency currency;

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    email,
    phoneNumer,
    photo,
    currency,
  ];
}
