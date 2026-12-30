import 'package:spendly/core/domain/model/error/base_error.dart';

sealed class DataError extends BaseError {
  String? get maybeMessage => switch (this) {
    DataErrorBadRequest(:final message) => message,
    _ => null,
  };
}

class DataErrorNoConnection extends DataError {}

class DataErrorServiceUnavailable extends DataError {}

class DataErrorServerError extends DataError {}

class DataErrorResourceNotFound extends DataError {}

class DataErrorNoPermission extends DataError {}

class DataErrorBadRequest extends DataError {
  DataErrorBadRequest([this.message]);

  final String? message;
}

class DataErrorModelParsingFailed extends DataError {}
