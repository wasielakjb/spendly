import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/features/user/data/data_source/user_remote_ds.dart';
import 'package:spendly/features/user/data/mapper/user_mapper.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/features/user/domain/repository/user_repository.dart';
import 'package:spendly/features/user/domain/request/user_request.dart';

@Singleton(as: UserRepository)
class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl({required this.remoteDS});

  @protected
  final UserRemoteDataSource remoteDS;

  @override
  Future<UserResource> get(String id) {
    return remoteDS.get(id).then((res) => res.asEntity());
  }

  @override
  Future<void> create(String id, UserRequest request) {
    return remoteDS.create(id, request.toJson());
  }

  @override
  Future<void> update(String id, UserRequest request) {
    return remoteDS.update(id, request.toJson());
  }

  @override
  Future<void> delete(String id) {
    return remoteDS.delete(id);
  }

  @override
  Stream<UserResource?> watch(String id) {
    return remoteDS.watch(id).map((res) => res?.asEntity());
  }
}
