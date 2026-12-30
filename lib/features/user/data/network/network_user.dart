import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/domain/model/json.dart';

part 'network_user.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class NetworkUser {
  const NetworkUser({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumer,
    required this.photo,
    required this.currency,
  });

  factory NetworkUser.fromJson(Json json) => _$NetworkUserFromJson(json);

  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumer;
  final String? photo;
  final String currency;

  Json toJson() => _$NetworkUserToJson(this);
}
