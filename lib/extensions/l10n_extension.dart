import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/localization/app_localizations.dart';

extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
