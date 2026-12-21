import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:material_ui/material_ui.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';

class PhoneTextField extends StatelessWidget {
  const PhoneTextField({
    required this.phoneNumber,
    required this.countryWithPhoneCode,
    required this.onChanged,
    required this.placeholder,
    required this.focusNode,
    this.autofillHints,
    this.textCapitalization = TextCapitalization.sentences,
    super.key,
  });

  final String? phoneNumber;
  final CountryWithPhoneCode countryWithPhoneCode;
  final void Function(String?) onChanged;
  final String placeholder;
  final List<String>? autofillHints;
  final TextCapitalization textCapitalization;
  final FocusNode focusNode;

  TextEditingController? get controller {
    if (phoneNumber == null) return null;
    final formatted = formatNumber(phoneNumber!);

    return TextEditingController()
      ..value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
  }

  String formatNumber(String value) => formatNumberSync(
    value,
    country: countryWithPhoneCode,
    inputContainsCountryCode: false,
  );

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged.call,
      inputFormatters: [
        LibPhonenumberTextFormatter(country: countryWithPhoneCode),
      ],
      autofillHints: autofillHints,
      focusNode: focusNode,
      decoration: InputDecoration(
        hintText: placeholder,
        focusedBorder: InputBorder.none,
        enabledBorder: InputBorder.none,
      ),
      style: context.bodyLarge.copyWith(fontSize: 16),
      keyboardType: TextInputType.phone,
      textCapitalization: textCapitalization,
      onTapOutside: (_) => focusNode.unfocus(),
    );
  }
}
