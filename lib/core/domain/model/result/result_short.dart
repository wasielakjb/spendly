import 'package:spendly/core/domain/model/error/base_error.dart';
import 'package:spendly/core/domain/model/result/result.dart' as r;

typedef Result<T> = r.Result<T, BaseError>;

typedef ResultSuccess<T> = r.ResultSuccess<T, BaseError>;

typedef ResultError<T> = r.ResultError<T, BaseError>;
