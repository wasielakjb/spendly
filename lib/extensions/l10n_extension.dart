import 'package:flutter/material.dart';
import 'package:spendly/app/localization/app_localizations.dart';

extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
