import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/extensions/reactive_form_extension.dart';
import 'package:spendly/features/auth/domain/model/login_credentials.dart';
import 'package:spendly/features/auth/domain/repository/auth_repository.dart';
import 'package:spendly/features/auth/domain/request/auth_user_request.dart';
import 'package:spendly/screens/auth/screens/register/form_builders/register_fg_factory.dart';
import 'package:spendly/screens/auth/screens/register/form_builders/register_form_keys.dart';
import 'package:spendly/utils/currency_util.dart';

part 'register_form_state.dart';

typedef _K = RegisterFormKeys;

class RegisterFormCubit extends Cubit<RegisterFormState> {
  RegisterFormCubit({required this.repository})
    : super(RegisterFormState.initial()) {
    init();
  }

  final AuthRepository repository;

  FormGroup? _formGroup;
  FormGroup get formGroup => _formGroup ?? FormGroup({});

  void init() {
    _formGroup = RegisterFormGroupFactory.create();
    assert(_formGroup != null, 'Form has not been initialized!');
    emit(state.copyWith(initialized: true));
  }

  LoginCredentials mapBeforeSubmit() {
    return LoginCredentials(
      email: formGroup.controlVal<String>(_K.email)!,
      password: formGroup.controlVal<String>(_K.password)!,
      authUserRequest: AuthUserRequest(
        username: formGroup.controlVal<String>(_K.username)!,
        email: formGroup.controlVal<String>(_K.email)!,
        phone: null,
        currency: getDeviceCurrency.code,
        emailVerified: false,
        createdAt: DateTime.now(),
        updatedAt: null,
      ),
    );
  }

  Future<void> submit() async {
    formGroup.markAllAsTouched();
    if (formGroup.invalid) return;

    emit(state.copyWith(status: PendingRegisterFormStatus()));
    try {
      final request = mapBeforeSubmit();
      await repository.register(request);

      formGroup
        ..markAsPristine()
        ..markAsUntouched();
      emit(state.copyWith(status: SuccessRegisterFormStatus()));
    } on FirebaseAuthException catch (e) {
      emit(state.copyWith(status: ErrorRegisterFormStatus(message: e.message)));
    }
  }

  Future<void> registerWithGoogle() async {
    emit(state.copyWith(status: PendingRegisterFormStatus()));
    try {
      await repository.registerWithGoogle();
      emit(state.copyWith(status: SuccessRegisterFormStatus()));
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        emit(state.copyWith(status: InitialRegisterFormStatus()));
        return;
      }
      emit(
        state.copyWith(status: ErrorRegisterFormStatus(message: e.description)),
      );
    }
  }

  Future<void> registerWithApple() async {}
}
