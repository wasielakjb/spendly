import 'package:flutter/widgets.dart';
import 'package:spendly/app/localization/app_localizations.dart';

extension LocaleLocalization on Locale {
  String label(AppLocalizations l10n) => switch (languageCode) {
    'pl' => l10n.settingsLanguagePolish,
    'en' => l10n.settingsLanguageEnglish,
    _ => languageCode,
  };
}
