import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/screens/settings/screens/settings_user/form_builders/user_form_keys.dart';
import 'package:spendly/templates/form/model/validators_x.dart';

typedef _K = UserFormKeys;

class UserFormGroupFactory {
  static FormGroup create(UserResource? resource) => FormGroup({
    _K.firstName: FormControl<String>(
      validators: [Validators.required],
    ),
    _K.lastName: FormControl<String>(
      validators: [Validators.required],
    ),
    _K.username: FormControl<String>(
      value: resource?.username,
      validators: [Validators.required],
    ),
    _K.email: FormControl<String>(
      value: resource?.email,
      validators: [Validators.required],
    ),
    _K.phone: FormControl<String>(
      value: resource?.phone,
      validators: [ValidatorsX.phoneNumber],
    ),
  });
}
