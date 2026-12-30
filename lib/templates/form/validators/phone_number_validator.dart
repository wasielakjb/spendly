import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/core/domain/model/json.dart';
import 'package:spendly/extensions/string_extensions.dart';

class PhoneNumberValidator extends Validator<String> {
  const PhoneNumberValidator() : super();

  static const String error = 'invalidLength';

  @override
  Json? validate(AbstractControl<String> control) {
    if (control.value?.isEmpty ?? true) {
      return null;
    }

    final targetPhoneLength = CountryWithPhoneCode.getCountryDataByPhone(
      control.value!,
    )?.exampleNumberMobileInternational.trimSpaces().length;

    if (targetPhoneLength != control.value!.length) {
      return {error: true};
    }
    return null;
  }
}
