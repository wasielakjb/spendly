import 'package:equatable/equatable.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:spendly/core/nullable_copy.dart';

class PhoneNumber extends Equatable {
  const PhoneNumber({
    required this.countryWPC,
    this.number,
  });

  final String? number;
  final CountryWithPhoneCode countryWPC;

  PhoneNumber copyWith({
    NullableCopy<String?>? number,
    CountryWithPhoneCode? countryWPC,
  }) {
    return PhoneNumber(
      number: number.apply(this.number),
      countryWPC: countryWPC ?? this.countryWPC,
    );
  }

  @override
  List<Object?> get props => [number, countryWPC];
}
