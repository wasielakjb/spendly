import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';

CountryWithPhoneCode get getDevicePhonePrefix {
  final locale = PlatformDispatcher.instance.locale;
  final prefix = CountryManager().countries.firstWhereOrNull(
    (e) => e.countryCode == locale.countryCode,
  );
  return prefix ?? const CountryWithPhoneCode.us();
}
