import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/templates/form/validators/password_validator.dart';
import 'package:spendly/templates/form/validators/phone_number_validator.dart';

abstract class ValidatorsX {
  static Validator<String> get password => const PasswordValidator();

  static Validator<String> get phoneNumber => const PhoneNumberValidator();
}
