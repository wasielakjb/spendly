part of 'forgot_password_form_cubit.dart';

class ForgotPasswordFormState extends Equatable {
  const ForgotPasswordFormState._({
    required this.initialized,
    required this.status,
  });

  factory ForgotPasswordFormState.initial() {
    return ForgotPasswordFormState._(
      initialized: false,
      status: InitialForgotPasswordFormStatus(),
    );
  }

  final bool initialized;
  final ForgotPasswordFormStatus status;

  bool get isPending => status is PendingForgotPasswordFormStatus;

  bool get isError => status is ErrorForgotPasswordFormStatus;

  bool get isSuccess => status is SuccessForgotPasswordFormStatus;

  ForgotPasswordFormState copyWith({
    bool? initialized,
    ForgotPasswordFormStatus? status,
  }) {
    return ForgotPasswordFormState._(
      status: status ?? this.status,
      initialized: initialized ?? this.initialized,
    );
  }

  @override
  List<Object?> get props => [initialized, status];
}

sealed class ForgotPasswordFormStatus extends Equatable {
  const ForgotPasswordFormStatus();

  @override
  List<Object?> get props => [];
}

class InitialForgotPasswordFormStatus extends ForgotPasswordFormStatus {}

class PendingForgotPasswordFormStatus extends ForgotPasswordFormStatus {}

class SuccessForgotPasswordFormStatus extends ForgotPasswordFormStatus {}

class ErrorForgotPasswordFormStatus extends ForgotPasswordFormStatus {
  const ErrorForgotPasswordFormStatus({required this.message});

  final String? message;

  @override
  List<Object?> get props => [message];
}
