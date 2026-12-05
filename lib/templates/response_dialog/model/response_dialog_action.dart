import 'package:spendly/app/localization/app_localizations.dart';

enum ResponseDialogAction {
  RedirectToAnotherScreen,
  PopToPreviousScreen,
  BackToCurrentScreen,
  TryAgain;

  String resolveName(AppLocalizations l10n) => switch (this) {
    RedirectToAnotherScreen => l10n.responseDialogActionRedirectToAnotherScreen,
    PopToPreviousScreen => l10n.responseDialogActionPopToPreviousScreen,
    BackToCurrentScreen => l10n.responseDialogActionBackToCurrentScreen,
    TryAgain => l10n.responseDialogActionTryAgain,
  };
}
