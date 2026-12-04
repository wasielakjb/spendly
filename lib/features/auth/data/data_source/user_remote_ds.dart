import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:spendly/core/json.dart';

@singleton
class UserRemoteDataSource {
  UserRemoteDataSource({required this.firestore});

  final FirebaseFirestore firestore;

  @protected
  CollectionReference<Json> get collection => firestore.collection('users');

  Future<void> create(String id, Json payload) {
    return collection.doc(id).set(payload);
  }

  Future<void> update(String id, Json payload) {
    return collection.doc(id).update(payload);
  }

  Future<Json?> get(String id) {
    return collection.doc(id).get().then((res) => res.data());
  }
}
