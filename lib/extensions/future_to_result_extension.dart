import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:spendly/core/domain/model/error/data_error.dart';
import 'package:spendly/core/domain/model/misc/firebase_exception_resolver.dart';
import 'package:spendly/core/domain/model/result/result_short.dart';

extension FutureToResult<T> on Future<T> {
  Future<Result<T>> asResult() {
    return then<Result<T>>(ResultSuccess.new).catchError((Object err) {
      if (err is FirebaseException) {
        return ResultError<T>(FirebaseExceptionResolver(err).resolve());
      } else if (err is TypeError) {
        if (kDebugMode) throw err;
        return ResultError<T>(DataErrorModelParsingFailed());
      } else {
        throw err as Exception;
      }
    });
  }
}
