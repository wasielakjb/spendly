// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get authTitle => 'Take Control of Your Money Today';

  @override
  String get authSubtile =>
      'Explore all your finances in one place and take control of your spending';

  @override
  String get authRegisterPageSubmit => 'Register';

  @override
  String get authLoginPageSubmit => 'Login';
}
