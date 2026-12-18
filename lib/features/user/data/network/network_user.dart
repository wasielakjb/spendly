import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/json.dart';

part 'network_user.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NetworkUser {
  const NetworkUser({
    required this.id,
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
  });

  factory NetworkUser.fromJson(Json json) => _$NetworkUserFromJson(json);

  final String id;
  final String username;
  final String email;
  final String? phone;
  final String currency;

  Json toJson() => _$NetworkUserToJson(this);
}
