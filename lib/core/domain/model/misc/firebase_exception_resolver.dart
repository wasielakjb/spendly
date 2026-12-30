import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:spendly/core/domain/model/error/data_error.dart';

@immutable
class FirebaseExceptionResolver {
  const FirebaseExceptionResolver(this.err);

  @protected
  final FirebaseException err;

  DataError resolve() {
    switch (err.code) {
      case 'permission-denied':
      case 'unauthorized':
        return DataErrorNoPermission();
      case 'not-found':
      case 'object-not-found':
        return DataErrorResourceNotFound();
      case 'network-request-failed':
      case 'network-error':
        return DataErrorNoConnection();
      case 'unavailable':
      case 'retry-limit-exceeded':
        return DataErrorServiceUnavailable();
      case 'internal':
      case 'unknown':
        return DataErrorServerError();
      default:
        return DataErrorBadRequest(err.message);
    }
  }
}
