import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'localization/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pl'),
  ];

  /// No description provided for @formRequiredErr.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get formRequiredErr;

  /// No description provided for @authTitle.
  ///
  /// In en, this message translates to:
  /// **'See All Your Money in One Place'**
  String get authTitle;

  /// No description provided for @authSubtile.
  ///
  /// In en, this message translates to:
  /// **'Control your balance, cards, transactions, payments and more from a single screen.'**
  String get authSubtile;

  /// No description provided for @authSubmit.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get authSubmit;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Spendly'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your money and make smart financial decisions.'**
  String get loginSubtitle;

  /// No description provided for @loginEmailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get loginEmailPlaceholder;

  /// No description provided for @loginPasswordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordPlaceholder;

  /// No description provided for @loginForgotPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPasswordLabel;

  /// No description provided for @loginSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSubmit;

  /// No description provided for @loginContinueWithLabel.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get loginContinueWithLabel;

  /// No description provided for @loginNoAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get loginNoAccountLabel;

  /// No description provided for @loginRegisterNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get loginRegisterNowLabel;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an Account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign up to manage your money smarter.'**
  String get registerSubtitle;

  /// No description provided for @registerUsernamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your username'**
  String get registerUsernamePlaceholder;

  /// No description provided for @registerEmailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get registerEmailPlaceholder;

  /// No description provided for @registerPasswordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get registerPasswordPlaceholder;

  /// No description provided for @registerConfirmPasswordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get registerConfirmPasswordPlaceholder;

  /// No description provided for @registerSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get registerSubmit;

  /// No description provided for @registerContinueWithLabel.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get registerContinueWithLabel;

  /// No description provided for @registerHaveAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Have An Account?'**
  String get registerHaveAccountLabel;

  /// No description provided for @registerLoginNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get registerLoginNowLabel;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t worry! It occurs. Please enter the email address linked with your account.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @forgotPasswordEmailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get forgotPasswordEmailPlaceholder;

  /// No description provided for @forgotPasswordSubmit.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get forgotPasswordSubmit;

  /// No description provided for @forgotPasswordRememberPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Remember Password?'**
  String get forgotPasswordRememberPasswordLabel;

  /// No description provided for @forgotPasswordLoginLabel.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get forgotPasswordLoginLabel;

  /// No description provided for @forgotPasswordSuccessResponseMessage.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent an email with a password reset link to your email address. Please check your inbox.'**
  String get forgotPasswordSuccessResponseMessage;

  /// No description provided for @forgotPasswordSuccessResponseBackPreviousScreen.
  ///
  /// In en, this message translates to:
  /// **'Back to Login'**
  String get forgotPasswordSuccessResponseBackPreviousScreen;

  /// No description provided for @responseDialogSuccessLabel.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get responseDialogSuccessLabel;

  /// No description provided for @responseDialogWarningLabel.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get responseDialogWarningLabel;

  /// No description provided for @responseDialogErrorLabel.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get responseDialogErrorLabel;

  /// No description provided for @responseDialogInfoLabel.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get responseDialogInfoLabel;

  /// No description provided for @responseDialogActionRedirectToAnotherScreen.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get responseDialogActionRedirectToAnotherScreen;

  /// No description provided for @responseDialogActionPopToPreviousScreen.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get responseDialogActionPopToPreviousScreen;

  /// No description provided for @responseDialogActionBackToCurrentScreen.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get responseDialogActionBackToCurrentScreen;

  /// No description provided for @responseDialogActionTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get responseDialogActionTryAgain;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccount;

  /// No description provided for @settingsPersonalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get settingsPersonalInformation;

  /// No description provided for @settingsChangePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get settingsChangePassword;

  /// No description provided for @settingsBiometricLogin.
  ///
  /// In en, this message translates to:
  /// **'Biometric Login'**
  String get settingsBiometricLogin;

  /// No description provided for @settingsPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsPreferences;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get settingsCurrency;

  /// No description provided for @settingsTransactionCategories.
  ///
  /// In en, this message translates to:
  /// **'Transaction Categories'**
  String get settingsTransactionCategories;

  /// No description provided for @settingsSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get settingsSupport;

  /// No description provided for @settingsHelpCenter.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get settingsHelpCenter;

  /// No description provided for @settingsContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact Support'**
  String get settingsContactSupport;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @settingsLogOut.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get settingsLogOut;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get settingsVersion;

  /// No description provided for @settingsThemeSheetHeader.
  ///
  /// In en, this message translates to:
  /// **'Change theme'**
  String get settingsThemeSheetHeader;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get settingsThemeSystem;

  /// No description provided for @settingsthemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsthemeLight;

  /// No description provided for @settingsthemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsthemeDark;

  /// No description provided for @settingsLanguageSheetHeader.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get settingsLanguageSheetHeader;

  /// No description provided for @settingsLanguagePolish.
  ///
  /// In en, this message translates to:
  /// **'Polish'**
  String get settingsLanguagePolish;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
