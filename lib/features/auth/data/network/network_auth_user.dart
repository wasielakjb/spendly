import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/json.dart';

part 'network_auth_user.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NetworkAuthUser {
  const NetworkAuthUser({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
    required this.emailVerified,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NetworkAuthUser.fromJson(Json json) =>
      _$NetworkAuthUserFromJson(json);

  final String id;
  final String username;
  final String email;
  final String? phone;
  final String currency;
  final bool emailVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Json toJson() => _$NetworkAuthUserToJson(this);
}
