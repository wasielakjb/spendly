import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/screens/auth/screens/login/form_builders/login_form_keys.dart';

typedef _K = LoginFormKeys;

abstract class LoginFormGroupFactory {
  static FormGroup create() => FormGroup({
    _K.email: FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
    _K.password: FormControl<String>(
      validators: [Validators.required],
    ),
  });
}
