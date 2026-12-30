import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:spendly/extensions/color_scheme_getters_extension.dart';
import 'package:spendly/extensions/text_style_getters_extension.dart';
import 'package:spendly/templates/form/widgets/controls/phone_number_field/widgets/phone_prefix_bottom_sheet.dart';

class PhonePrefixButton extends StatelessWidget {
  const new({
    required this.value,
    required this.onChanged,
    super.key,
  });

  final CountryWithPhoneCode value;
  final void Function(CountryWithPhoneCode) onChanged;

  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.antiAlias,
      color: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(12),
        ),
      ),
      child: InkWell(
        onTap: () async {
          final res = await PhonePrefixBottomSheet.show(context, value: value);
          if (res == null) return;
          onChanged.call(res);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            spacing: 6,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '+${value.phoneCode}',
                style: context.bodyLarge.copyWith(fontSize: 16),
              ),
              Icon(ReiconIcons.arrowDown2, size: 16, color: context.outline),
            ],
          ),
        ),
      ),
    );
  }
}
