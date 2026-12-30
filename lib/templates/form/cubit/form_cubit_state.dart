part of 'form_cubit.dart';

/// "FormState" name conflicts with flutter's [FormState]
class FormCubitState<T> extends Equatable {
  factory FormCubitState(T? resource) => FormCubitState._(
    initialized: false,
    pending: false,
    resource: resource,
    result: null,
  );

  const FormCubitState._({
    required this.initialized,
    required this.pending,
    required this.resource,
    required this.result,
  });

  final bool initialized;
  final bool pending;
  final T? resource;
  final Result<dynamic>? result;

  FormCubitState<T> copyWith({
    bool? initialized,
    bool? pending,
    T? resource,
    NullableCopy<Result<dynamic>>? result,
  }) {
    return FormCubitState._(
      initialized: initialized ?? this.initialized,
      pending: pending ?? this.pending,
      resource: resource ?? this.resource,
      result: result.apply(this.result),
    );
  }

  @override
  List<Object?> get props => [
    initialized,
    pending,
    resource,
    result,
  ];
}
