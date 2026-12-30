import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:spendly/core/domain/model/nullable_copy.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';
import 'package:spendly/extensions/string_extensions.dart';
import 'package:spendly/utils/phone_prefix_util.dart';

part 'phone_field_state.dart';

class PhoneFieldCubit extends Cubit<PhoneFieldState> {
  PhoneFieldCubit({
    required String? initialNumber,
  }) : super(PhoneFieldState.initial()) {
    if (initialNumber?.isEmpty ?? true) return;
    final number = removePrefix(initialNumber!);
    final country = CountryWithPhoneCode.getCountryDataByPhone(initialNumber)!;
    emit(state.copyWith(countryWPC: country, number: () => number));
  }

  String removePrefix(String number) {
    final country = CountryWithPhoneCode.getCountryDataByPhone(number)!;
    final lastPrefixIndex = 1 + country.phoneCode.length;
    return number.substring(lastPrefixIndex);
  }

  void changeCountryWPC(CountryWithPhoneCode value) {
    emit(state.copyWith(countryWPC: value));
  }

  void changeNumber(String value) {
    emit(state.copyWith(number: () => value.isNotEmpty ? value : null));
  }
}
