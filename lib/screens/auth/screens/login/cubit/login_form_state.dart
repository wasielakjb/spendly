part of 'login_form_cubit.dart';

class LoginFormState extends Equatable {
  const LoginFormState._({
    required this.initialized,
    required this.status,
  });

  factory LoginFormState.initial() {
    return LoginFormState._(
      initialized: false,
      status: InitialLoginFormStatus(),
    );
  }

  final bool initialized;
  final LoginFormStatus status;

  bool get isPending => status is PendingLoginFormStatus;

  bool get isError => status is ErrorLoginFormStatus;

  LoginFormState copyWith({
    bool? initialized,
    LoginFormStatus? status,
  }) {
    return LoginFormState._(
      status: status ?? this.status,
      initialized: initialized ?? this.initialized,
    );
  }

  @override
  List<Object?> get props => [initialized, status];
}

sealed class LoginFormStatus extends Equatable {
  const LoginFormStatus();

  @override
  List<Object?> get props => [];
}

class InitialLoginFormStatus extends LoginFormStatus {}

class PendingLoginFormStatus extends LoginFormStatus {}

class SuccessLoginFormStatus extends LoginFormStatus {}

class ErrorLoginFormStatus extends LoginFormStatus {
  const ErrorLoginFormStatus({required this.message});

  final String? message;

  @override
  List<Object?> get props => [message];
}
