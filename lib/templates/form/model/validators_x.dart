import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/templates/form/validators/password_validator.dart';

abstract class ValidatorsX {
  static Validator<String> get password => const PasswordValidator();
}
