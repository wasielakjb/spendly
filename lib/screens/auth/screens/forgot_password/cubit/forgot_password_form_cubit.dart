import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/extensions/reactive_form_extension.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/screens/auth/screens/forgot_password/form_builders/forgot_password_fg_factory.dart';
import 'package:spendly/screens/auth/screens/forgot_password/form_builders/forgot_password_form_keys.dart';

part 'forgot_password_form_state.dart';

typedef _K = ForgotPasswordFormKeys;

class ForgotPasswordFormCubit extends Cubit<ForgotPasswordFormState> {
  ForgotPasswordFormCubit({required this.repository})
    : super(ForgotPasswordFormState.initial()) {
    init();
  }

  final AuthRepository repository;

  FormGroup? _formGroup;
  FormGroup get formGroup => _formGroup ?? FormGroup({});

  void init() {
    _formGroup = ForgotPasswordFormGroupFactory.create();
    assert(_formGroup != null, 'Form has not been initialized!');
    emit(state.copyWith(initialized: true));
  }

  Future<void> submit() async {
    formGroup.markAllAsTouched();
    if (formGroup.invalid) return;

    emit(state.copyWith(status: PendingForgotPasswordFormStatus()));
    try {
      final email = formGroup.controlVal<String>(_K.email)!;
      await repository.resetPassword(email);
      formGroup
        ..markAsPristine()
        ..markAsUntouched();
      emit(state.copyWith(status: SuccessForgotPasswordFormStatus()));
    } on FirebaseAuthException catch (e) {
      emit(
        state.copyWith(
          status: ErrorForgotPasswordFormStatus(message: e.message),
        ),
      );
    }
  }
}
