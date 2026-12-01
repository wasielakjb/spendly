import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/screens/auth/screens/register/form_builders/register_form_keys.dart';

typedef _K = RegisterFormKeys;

abstract class RegisterFormGroupFactory {
  static FormGroup create() => FormGroup({
    _K.username: FormControl<String>(),
    _K.email: FormControl<String>(),
    _K.password: FormControl<String>(),
    _K.confirmPassword: FormControl<String>(),
  });
}
