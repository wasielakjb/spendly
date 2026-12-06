import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/extensions/reactive_form_extension.dart';
import 'package:spendly/features/auth/domain/model/login_credentials.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/screens/auth/screens/login/form_builders/login_fg_factory.dart';
import 'package:spendly/screens/auth/screens/login/form_builders/login_form_keys.dart';

part 'login_form_state.dart';

typedef _K = LoginFormKeys;

class LoginFormCubit extends Cubit<LoginFormState> {
  LoginFormCubit({required this.repository}) : super(LoginFormState.initial()) {
    init();
  }

  final AuthRepository repository;

  FormGroup? _formGroup;
  FormGroup get formGroup => _formGroup ?? FormGroup({});

  void init() {
    _formGroup = LoginFormGroupFactory.create();
    assert(_formGroup != null, 'Form has not been initialized!');
    emit(state.copyWith(initialized: true));
  }

  LoginCredentials mapBeforeSubmit() {
    return LoginCredentials(
      email: formGroup.controlVal<String>(_K.email)!,
      password: formGroup.controlVal<String>(_K.password)!,
      authUserRequest: null,
    );
  }

  Future<void> submit() async {
    formGroup.markAllAsTouched();
    if (formGroup.invalid) return;

    emit(state.copyWith(status: PendingLoginFormStatus()));
    try {
      final request = mapBeforeSubmit();
      await repository.login(request);
      formGroup
        ..markAsPristine()
        ..markAsUntouched();
      emit(state.copyWith(status: SuccessLoginFormStatus()));
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(status: ErrorLoginFormStatus(message: e.message)));
    }
  }

  Future<void> signInWithGoogle() async {
    emit(state.copyWith(status: PendingLoginFormStatus()));
    try {
      await repository.signWithGoogle();
      emit(state.copyWith(status: SuccessLoginFormStatus()));
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        emit(state.copyWith(status: InitialLoginFormStatus()));
        return;
      }
      emit(
        state.copyWith(status: ErrorLoginFormStatus(message: e.description)),
      );
    }
  }

  Future<void> signInWithApple() async {}
}
