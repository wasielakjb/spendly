import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';
import 'package:spendly/extensions/string_extensions.dart';
import 'package:spendly/templates/form/widgets/phone_number_field/widgets/phone_prefix_field.dart';
import 'package:spendly/templates/form/widgets/phone_number_field/widgets/phone_text_field.dart';
import 'package:spendly/templates/layout/widget/error_text.dart';
import 'package:spendly/utils/phone_prefix_util.dart';

class PhoneNumberField extends StatefulWidget {
  const PhoneNumberField({
    required this.value,
    required this.errorText,
    required this.onChanged,
    required this.placeholder,
    super.key,
  });

  final String? value;
  final String? errorText;
  final void Function(String?) onChanged;
  final String placeholder;

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  final _focusNode = FocusNode();

  late CountryWithPhoneCode countryWPC;
  String? number;

  bool get hasError => widget.errorText != null;

  @override
  void initState() {
    super.initState();
    countryWPC = getDevicePhonePrefix;
    _focusNode.addListener(() => setState(() {}));
    updateFromValue(widget.value);
  }

  @override
  void didUpdateWidget(covariant PhoneNumberField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.value != widget.value) {
      updateFromValue(widget.value);
    }
  }

  void updateFromValue(String? value) {
    countryWPC =
        value.let(CountryWithPhoneCode.getCountryDataByPhone) ??
        getDevicePhonePrefix;

    number = value.let(
      (value) => value.substring(1 + countryWPC.phoneCode.length),
    );
  }

  String? get formatNumber => number?.isNotEmpty ?? false
      ? '+${countryWPC.phoneCode}$number'.trimSpaces()
      : null;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              width: _focusNode.hasFocus ? 2 : 1,
              color: _focusNode.hasFocus
                  ? context.primary
                  : hasError
                  ? context.error
                  : context.outlineVariant,
            ),
          ),
          child: Row(
            children: [
              PhonePrefixField(
                value: countryWPC,
                onChanged: (value) => setState(
                  () => countryWPC = value,
                ),
              ),
              Expanded(
                child: PhoneTextField(
                  phoneNumber: number,
                  countryWithPhoneCode: countryWPC,
                  placeholder: widget.placeholder,
                  focusNode: _focusNode,
                  onChanged: (value) {
                    setState(
                      () => number = value?.isEmpty ?? true ? null : value,
                    );
                    widget.onChanged.call(formatNumber);
                  },
                ),
              ),
            ],
          ),
        ),
        if (hasError) ErrorText.form(text: widget.errorText!),
      ],
    );
  }
}
