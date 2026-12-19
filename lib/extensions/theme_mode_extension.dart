import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/localization/app_localizations.dart';

extension ThemeModeLocalization on ThemeMode {
  String label(AppLocalizations l10n) => switch (this) {
    ThemeMode.system => l10n.settingsThemeSystem,
    ThemeMode.light => l10n.settingsthemeLight,
    ThemeMode.dark => l10n.settingsthemeDark,
  };
}
