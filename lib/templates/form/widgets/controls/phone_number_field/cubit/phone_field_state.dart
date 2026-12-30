part of 'phone_field_cubit.dart';

class PhoneFieldState extends Equatable {
  const PhoneFieldState._({
    required this.countryWPC,
    required this.number,
  });

  factory PhoneFieldState.initial() {
    return PhoneFieldState._(
      countryWPC: getDevicePhonePrefix,
      number: null,
    );
  }

  final CountryWithPhoneCode countryWPC;
  final String? number;

  String? get phoneNumber =>
      number.let((value) => '+${countryWPC.phoneCode}$number'.trimSpaces());

  PhoneFieldState copyWith({
    CountryWithPhoneCode? countryWPC,
    NullableCopy<String>? number,
  }) {
    return PhoneFieldState._(
      countryWPC: countryWPC ?? this.countryWPC,
      number: number.apply(this.number),
    );
  }

  @override
  List<Object?> get props => [
    countryWPC,
    number,
  ];
}
