import 'package:flutter/widgets.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:spendly/extensions/l10n_extension.dart';

class FormValidationMessages extends StatelessWidget {
  const FormValidationMessages({
    required this.child,
    super.key,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ReactiveFormConfig(
      validationMessages: {
        ValidationMessage.required: (_) => l10n.formRequiredErr,
      },
      child: child,
    );
  }
}
