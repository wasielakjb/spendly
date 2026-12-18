// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/foundation.dart';
// import 'package:injectable/injectable.dart';
// import 'package:spendly/core/json.dart';
// import 'package:spendly/extensions/kotlin_extensions.dart';
// import 'package:spendly/features/auth/data/network/network_auth_user.dart';

// @singleton
// class UserRemoteDataSource {
//   UserRemoteDataSource({required this.firestore});

//   final FirebaseFirestore firestore;

//   @protected
//   CollectionReference<Json> get collection => firestore.collection('users');

//   Future<void> create(String id, Json payload) {
//     return collection.doc(id).set({'id': id, ...payload});
//   }

//   Future<void> update(String id, Json payload) {
//     return collection.doc(id).update(payload);
//   }

//   Future<NetworkAuthUser?> get(String id) {
//     return collection.doc(id).get().then((res) {
//       return res.data().let(NetworkAuthUser.fromJson);
//     });
//   }

//   Stream<NetworkAuthUser?> watch(String id) {
//     return collection.doc(id).snapshots().map((res) {
//       return res.data().let(NetworkAuthUser.fromJson);
//     });
//   }
// }
