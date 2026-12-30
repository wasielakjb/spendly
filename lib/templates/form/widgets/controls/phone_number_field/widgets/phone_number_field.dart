import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';

class PhoneNumberField extends StatelessWidget {
  const new({
    required this.initialValue,
    required this.countryWPC,
    required this.onChanged,
    required this.placeholder,
    required this.prefixWidget,
    required this.textCapitalization,
    this.autofillHints,
    this.errorText,
    super.key,
  });

  final String? initialValue;
  final CountryWithPhoneCode countryWPC;
  final void Function(String) onChanged;
  final String placeholder;
  final List<String>? autofillHints;
  final String? errorText;
  final Widget prefixWidget;
  final TextCapitalization textCapitalization;

  TextEditingController? get controller {
    if (initialValue == null) return null;

    final formatted = formatNumberSync(
      initialValue!,
      country: countryWPC,
      inputContainsCountryCode: false,
    );
    return TextEditingController()
      ..value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      inputFormatters: [LibPhonenumberTextFormatter(country: countryWPC)],
      autofillHints: autofillHints,
      decoration: InputDecoration(
        hintText: placeholder,
        errorText: errorText,
        prefixIcon: prefixWidget,
      ),
      style: context.bodyLarge.copyWith(fontSize: 16),
      keyboardType: TextInputType.phone,
      textCapitalization: textCapitalization,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
    );
  }
}
