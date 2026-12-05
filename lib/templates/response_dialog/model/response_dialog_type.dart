import 'package:material_ui/material_ui.dart';
import 'package:spendly/app/localization/app_localizations.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';

enum ResponseDialogType {
  Success,
  Warning,
  Error,
  Info;

  IconData get resolveIcon => switch (this) {
    Success => Icons.verified_outlined,
    Warning => Icons.warning_amber_outlined,
    Error => Icons.error_outline,
    Info => Icons.info_outline,
  };

  Color resolveColor(BuildContext context) => switch (this) {
    Success => context.success,
    Warning => context.warning,
    Error => context.error,
    Info => context.info,
  };

  String resolveName(AppLocalizations l10n) => switch (this) {
    Success => l10n.responseDialogSuccessLabel,
    Warning => l10n.responseDialogWarningLabel,
    Error => l10n.responseDialogErrorLabel,
    Info => l10n.responseDialogInfoLabel,
  };
}
