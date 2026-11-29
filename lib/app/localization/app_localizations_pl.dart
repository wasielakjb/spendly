// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get authTitle => 'Przejmij kontrolę nad swoimi pieniędzmi już dziś';

  @override
  String get authSubtile =>
      'Zarządzaj wszystkimi swoimi finansami w jednym miejscu i przejmij kontrolę nad swoimi wydatkami';

  @override
  String get authRegisterPageSubmit => 'Zarejestruj się';

  @override
  String get authLoginPageSubmit => 'Zaloguj się';
}
