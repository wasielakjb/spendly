import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/templates/form/model/validation_msg_map.dart';
import 'package:spendly/templates/form/widgets/controls/phone_number_field/cubit/phone_field_cubit.dart';
import 'package:spendly/templates/form/widgets/controls/phone_number_field/widgets/phone_number_field.dart';
import 'package:spendly/templates/form/widgets/controls/phone_number_field/widgets/phone_prefix_button.dart';
import 'package:spendly/templates/form/widgets/layout/form_wrap_with_sliver.dart';

class FormPhoneNumberField extends StatelessWidget {
  new({
    required this.formControlName,
    required this.placeholder,
    this.label,
    this.validationMessages,
    this.textCapitalization = TextCapitalization.sentences,
    this.autofillHints,
    this.wrapToSliver = true,
  }) : super(key: ValueKey(formControlName));

  final String formControlName;
  final String? label;
  final String placeholder;
  final List<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final ValidationMsgMap? validationMessages;
  final bool wrapToSliver;

  @override
  Widget build(BuildContext context) {
    return FormWrapWithSliver(
      wrapContent: wrapToSliver,
      child: Skeleton.unite(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (label != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(label!, style: context.labelMedium),
              ),
            ReactiveFormField<String, String>(
              formControlName: formControlName,
              validationMessages: validationMessages,
              builder: (field) => BlocProvider<PhoneFieldCubit>(
                create: (_) => PhoneFieldCubit(initialNumber: field.value),
                child: BlocConsumer<PhoneFieldCubit, PhoneFieldState>(
                  listenWhen: (previous, current) =>
                      previous != PhoneFieldState.initial(),
                  listener: (context, state) =>
                      field.didChange(state.phoneNumber),
                  builder: (context, state) {
                    final cubit = context.read<PhoneFieldCubit>();
                    return PhoneNumberField(
                      initialValue: state.number,
                      countryWPC: state.countryWPC,
                      onChanged: cubit.changeNumber,
                      placeholder: placeholder,
                      prefixWidget: PhonePrefixButton(
                        value: state.countryWPC,
                        onChanged: cubit.changeCountryWPC,
                      ),
                      autofillHints: autofillHints,
                      errorText: field.errorText,
                      textCapitalization: textCapitalization,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
