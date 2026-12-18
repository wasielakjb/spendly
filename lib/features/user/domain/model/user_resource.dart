import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:sealed_currencies/sealed_currencies.dart';

@immutable
class UserResource with Equatable {
  const UserResource({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
  });

  final String id;
  final String username;
  final String email;
  final String? phone;
  final FiatCurrency currency;

  @override
  List<Object?> get props => [
    id,
    username,
    email,
    phone,
    currency,
  ];
}
