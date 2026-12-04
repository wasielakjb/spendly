// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$AuthUserRequestToJson(AuthUserRequest instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'currency': instance.currency,
      'email_verified': instance.emailVerified,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
