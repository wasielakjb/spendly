import 'package:flutter/widgets.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/templates/form/model/validation_msg_map.dart';
import 'package:spendly/templates/form/widgets/phone_number_field/widgets/phone_number_field.dart';
import 'package:spendly/variables.dart';

class FormPhoneNumberField extends StatelessWidget {
  FormPhoneNumberField({
    required this.formControlName,
    required this.placeholder,
    this.label,
    this.validationMessages,
    this.wrapToSliver = true,
  }) : super(key: ValueKey(formControlName));

  final String formControlName;
  final String? label;
  final String placeholder;
  final ValidationMsgMap? validationMessages;
  final bool wrapToSliver;

  Widget _sliverToBoxAdapterIfNeeded({required Widget child}) {
    if (!wrapToSliver) return child;
    return SliverToBoxAdapter(
      child: Padding(
        padding: pHorizontal,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _sliverToBoxAdapterIfNeeded(
      child: Skeleton.unite(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (label != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(label!, style: context.bodyLarge),
              ),
            ReactiveFormField<String, String>(
              formControlName: formControlName,
              validationMessages: validationMessages,
              builder: (field) => PhoneNumberField(
                value: field.value,
                errorText: field.errorText,
                onChanged: (value) => field.didChange(value),
                placeholder: placeholder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
