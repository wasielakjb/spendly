part of 'register_form_cubit.dart';

class RegisterFormState extends Equatable {
  const RegisterFormState._({
    required this.initialized,
    required this.status,
  });

  factory RegisterFormState.initial() {
    return RegisterFormState._(
      initialized: false,
      status: InitialRegisterFormStatus(),
    );
  }

  final bool initialized;
  final RegisterFormStatus status;

  bool get isPending => status is PendingRegisterFormStatus;

  bool get isError => status is ErrorRegisterFormStatus;

  RegisterFormState copyWith({
    bool? initialized,
    RegisterFormStatus? status,
  }) {
    return RegisterFormState._(
      status: status ?? this.status,
      initialized: initialized ?? this.initialized,
    );
  }

  @override
  List<Object?> get props => [initialized, status];
}

sealed class RegisterFormStatus extends Equatable {
  const RegisterFormStatus();

  @override
  List<Object?> get props => [];
}

class InitialRegisterFormStatus extends RegisterFormStatus {}

class PendingRegisterFormStatus extends RegisterFormStatus {}

class SuccessRegisterFormStatus extends RegisterFormStatus {}

class ErrorRegisterFormStatus extends RegisterFormStatus {
  const ErrorRegisterFormStatus({required this.message});

  final String? message;

  @override
  List<Object?> get props => [message];
}
