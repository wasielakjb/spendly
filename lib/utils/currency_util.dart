import 'dart:ui';

import 'package:sealed_countries/sealed_countries.dart';

FiatCurrency get getDeviceCurrency {
  final locale = PlatformDispatcher.instance.locale;
  final country = WorldCountry.maybeFromCodeShort(locale.countryCode);
  return country?.currencies?.firstOrNull ?? const FiatCurrency.usd();
}
