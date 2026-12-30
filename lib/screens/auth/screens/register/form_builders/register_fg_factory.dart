import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/screens/auth/screens/register/form_builders/register_form_keys.dart';
import 'package:spendly/templates/form/model/validators_x.dart';

typedef _K = RegisterFormKeys;

abstract class RegisterFormGroupFactory {
  static FormGroup create() => FormGroup(
    {
      _K.firstName: FormControl<String>(
        validators: [Validators.required],
      ),
      _K.lastName: FormControl<String>(
        validators: [Validators.required],
      ),
      _K.email: FormControl<String>(
        validators: [Validators.required, Validators.email],
      ),
      _K.password: FormControl<String>(
        validators: [Validators.required, ValidatorsX.password],
      ),
      _K.confirmPassword: FormControl<String>(
        validators: [Validators.required],
      ),
    },
    validators: [Validators.mustMatch(_K.password, _K.confirmPassword)],
  );
}
