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

  @override
  String get loginTitle => 'Welcome back! Glad to see you, Again!';

  @override
  String get loginEmailPlaceholder => 'Email';

  @override
  String get loginPasswordPlaceholder => 'Password';

  @override
  String get loginForgotPasswordLabel => 'Forgot password?';

  @override
  String get loginSubmit => 'Login';

  @override
  String get loginContinueWithLabel => 'Or continue with';

  @override
  String get loginNoAccountLabel => 'Don’t have an account?';

  @override
  String get loginRegisterNowLabel => 'Register Now';

  @override
  String get registerTitle => 'Hello! Register to get started';

  @override
  String get registerUsernamePlaceholder => 'Username';

  @override
  String get registerEmailPlaceholder => 'Email';

  @override
  String get registerPasswordPlaceholder => 'Password';

  @override
  String get registerConfirmPasswordPlaceholder => 'Confirm password';

  @override
  String get registerSubmit => 'Register';

  @override
  String get registerContinueWithLabel => 'Or continue with';

  @override
  String get registerHaveAccountLabel => 'Already have an account?';

  @override
  String get registerLoginNowLabel => 'Login Now';
}
