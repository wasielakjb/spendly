import 'package:auto_route/auto_route.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:material_ui/material_ui.dart';
import 'package:reicons/reicons.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:sealed_countries/sealed_countries.dart';
import 'package:spendly/extensions/kotlin_extensions.dart';
import 'package:spendly/templates/layout/widget/sheet_header.dart';

class PhonePrefixBottomSheet extends StatelessWidget {
  const PhonePrefixBottomSheet._(this.initalValue);

  final CountryWithPhoneCode initalValue;

  static Future<CountryWithPhoneCode?> show(
    BuildContext context, {
    required CountryWithPhoneCode value,
  }) {
    return showModalBottomSheet<CountryWithPhoneCode>(
      context: context,
      builder: (_) => PhonePrefixBottomSheet._(value),
    );
  }

  List<CountryWithPhoneCode> get prefixes => CountryManager().countries;

  int get initialScrollIndex {
    final index = prefixes.indexWhere(
      (e) => e.countryCode == initalValue.countryCode,
    );
    return index >= 0 ? index : 0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SheetHeader(title: 'Phone prefix'),
        Expanded(
          child: ScrollablePositionedList.builder(
            shrinkWrap: true,
            padding: const EdgeInsets.only(bottom: 32),
            initialScrollIndex: initialScrollIndex,
            itemCount: prefixes.length,
            itemBuilder: (context, index) {
              final item = prefixes[index];
              final emoji = WorldCountry.maybeFromCodeShort(
                prefixes[index].countryCode,
              )?.emoji;
              return ListTile(
                onTap: () => context.maybePop(item),
                selected: item.countryCode == initalValue.countryCode,
                leading: emoji.let(
                  (e) => Text(e, style: const TextStyle(fontSize: 32)),
                ),
                title: Text('${item.countryName} (+${item.phoneCode})'),
                trailing: item.countryCode == initalValue.countryCode
                    ? const Icon(ReiconIcons.check, size: 20)
                    : null,
              );
            },
          ),
        ),
      ],
    );
  }
}
