import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/l10n_extension.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_action.dart';
import 'package:spendly/templates/layout/response_dialog/model/response_dialog_type.dart';

class ResponseDialogActionWidget extends StatelessWidget {
  const ResponseDialogActionWidget({
    required this.action,
    required this.type,
    this.text,
    this.primary = true,
    super.key,
  });

  final ResponseDialogAction action;
  final ResponseDialogType type;
  final bool primary;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: primary
            ? type.resolveColor(context).withValues(alpha: 0.1)
            : context.surfaceContainer,
        foregroundColor: primary
            ? type.resolveColor(context)
            : context.outline,
      ),
      onPressed: () => context.maybePop(action),
      child: Text(text ?? action.resolveName(context.l10n)),
    );
  }
}
