import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/features/user/domain/model/user_resource.dart';
import 'package:spendly/screens/settings/screens/settings_account/form_builders/account_form_keys.dart';

typedef _K = AccountFormKeys;

abstract class AccountFormGroupFactory {
  static FormGroup create(UserResource? resource) => FormGroup({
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
      validators: [Validators.required],
    ),
  });
}
