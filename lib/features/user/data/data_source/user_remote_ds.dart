import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/core/domain/model/json.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';
import 'package:spendly/features/user/data/network/network_user.dart';

@singleton
class UserRemoteDataSource {
  const UserRemoteDataSource({required this.firestore});

  @protected
  final FirebaseFirestore firestore;

  CollectionReference<Json> get _collection => firestore.collection('users');

  Future<NetworkUser> get(String id) {
    return _collection.doc(id).get().then((res) {
      return NetworkUser.fromJson(res.data()!);
    });
  }

  Future<void> create(String id, Json payload) {
    return _collection.doc(id).set({'id': id, ...payload});
  }

  Future<void> update(String id, Json payload) {
    return _collection.doc(id).update(payload);
  }

  Future<void> delete(String id) {
    return _collection.doc(id).delete();
  }

  Stream<NetworkUser?> watch(String id) {
    return _collection.doc(id).snapshots().map((res) {
      return res.data().let(NetworkUser.fromJson);
    });
  }
}
