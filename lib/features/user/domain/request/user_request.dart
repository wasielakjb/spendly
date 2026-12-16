import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:spendly/core/json.dart';

part 'user_request.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake, createFactory: false)
class UserRequest {
  const UserRequest({
    required this.username,
    required this.email,
    required this.phone,
    required this.currency,
    required this.createdAt,
    required this.updatedAt,
  });

  final String username;
  final String email;
  final String? phone;
  final String currency;
  final String createdAt;
  final String updatedAt;

  Json toJson() => _$UserRequestToJson(this);
}
