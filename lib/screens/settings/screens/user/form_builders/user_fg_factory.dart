import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/screens/settings/screens/user/form_builders/user_form_keys.dart';

typedef _K = UserFormKeys;

class UserFormGroupFactory {
  static FormGroup create(UserResource? resource) => FormGroup({
    _K.firstName: FormControl<String>(
      validators: [Validators.required],
    ),
    _K.lastName: FormControl<String>(
      validators: [Validators.required],
    ),
    _K.email: FormControl<String>(
      validators: [Validators.required],
    ),
    _K.phoneNumer: FormControl<String>(
    ),
    _K.photo: FormControl<String>(
    ),
  });
}
