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

  @override
  String get loginTitle => 'Witaj ponownie! Miło znów Cię widzieć!';

  @override
  String get loginEmailPlaceholder => 'Adres e-mail';

  @override
  String get loginPasswordPlaceholder => 'Hasło';

  @override
  String get loginForgotPasswordLabel => 'Nie pamiętasz hasła?';

  @override
  String get loginSubmit => 'Zaloguj się';

  @override
  String get loginContinueWithLabel => 'Lub kontynuuj przez';

  @override
  String get loginNoAccountLabel => 'Nie masz jeszcze konta?';

  @override
  String get loginRegisterNowLabel => 'Zarejestruj się';

  @override
  String get registerTitle => 'Cześć! Zarejestruj się, aby rozpocząć';

  @override
  String get registerUsernamePlaceholder => 'Nazwa użytkownika';

  @override
  String get registerEmailPlaceholder => 'Adres e-mail';

  @override
  String get registerPasswordPlaceholder => 'Hasło';

  @override
  String get registerConfirmPasswordPlaceholder => 'Potwierdź hasło';

  @override
  String get registerSubmit => 'Zarejestruj się';

  @override
  String get registerContinueWithLabel => 'Lub kontynuuj przez';

  @override
  String get registerHaveAccountLabel => 'Masz już konto?';

  @override
  String get registerLoginNowLabel => 'Zaloguj się';
}
