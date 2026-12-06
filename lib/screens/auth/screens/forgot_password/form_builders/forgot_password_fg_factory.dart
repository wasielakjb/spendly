import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/screens/auth/screens/forgot_password/form_builders/forgot_password_form_keys.dart';

typedef _K = ForgotPasswordFormKeys;

abstract class ForgotPasswordFormGroupFactory {
  static FormGroup create() => FormGroup({
    _K.email: FormControl<String>(
      validators: [Validators.required, Validators.email],
    ),
  });
}
