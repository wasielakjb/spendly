import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:sealed_currencies/sealed_currencies.dart';

@immutable
class AuthUser extends Equatable {
  const AuthUser({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
    required this.emailVerified,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String username;
  final String email;
  final String? phone;
  final FiatCurrency currency;
  final bool emailVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;

  @override
  List<Object?> get props => [
    id,
    username,
    email,
    phone,
    currency,
    emailVerified,
    createdAt,
    updatedAt,
  ];
}
