import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/features/user/domain/request/user_request.dart';

abstract interface class UserRepository {
  Future<UserResource> get(String id);

  Future<void> create(String id, UserRequest request);

  Future<void> update(String id, UserRequest request);

  Future<void> delete(String id);

  Stream<UserResource?> watch(String id);
}
