import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/json.dart';

part 'network_user.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NetworkUser {
  const NetworkUser({
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
  });

  factory NetworkUser.fromJson(Json json) => _$NetworkUserFromJson(json);

  final String username;
  final String email;
  final String? phone;
  final String currency;
  final String createdAt;
  final String updatedAt;

  Json toJson() => _$NetworkUserToJson(this);
}
